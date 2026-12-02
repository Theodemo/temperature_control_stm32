/**
 * @file    control.c
 * @brief   Temperature control of the heating resistor: measurements, PI loop, safety.
 *
 * The heater is driven in power: the PI outputs the electrical power Pe (W) of the
 * thermal model  C dT/dt = Pe - G (T - Tamb), and the duty cycle that delivers it is
 * D = Pe * Rh / Vs^2, with Vs the measured supply voltage and Rh the heater
 * resistance estimated from the average current (I = D * Vs / Rh).
 */
#include "control.h"

#include <math.h>

static float clampf(float x, float lo, float hi)
{
    return (x < lo) ? lo : (x > hi) ? hi : x;
}

/* ---- Measurements --------------------------------------------------------------- */

float ntc_resistance_from_adc(uint16_t code)
{
    /* Vout/VDDA = G_T * (R2 / (R1 + R2 + Rntc) - R4 / (R3 + R4)), solved for Rntc */
    const float ratio = (float)code / ADC_FULL_SCALE;
    const float k = ratio / GAIN_T + BRIDGE_R4_OHM / (BRIDGE_R3_OHM + BRIDGE_R4_OHM);
    return BRIDGE_R2_OHM / k - BRIDGE_R1_OHM - BRIDGE_R2_OHM;
}

float ntc_temperature_c(float r_ohm)
{
    const float ln_r = logf(r_ohm);
    const float inv_t = NTC_SH_A + NTC_SH_B * ln_r + NTC_SH_C * ln_r * ln_r * ln_r;
    return 1.0f / inv_t - 273.15f + NTC_T_OFFSET_C;
}

float current_from_adc(uint16_t code)
{
    return (float)code / ADC_FULL_SCALE * VDDA_V / (GAIN_I * R_SHUNT_OHM);
}

float supply_from_adc(uint16_t code)
{
    return (float)code / ADC_FULL_SCALE * VDDA_V * VS_DIVIDER;
}

/* ---- PI controller -------------------------------------------------------------- */

float pi_step(float *integ, float error, float p_max)
{
    const float u = PI_KP * error + *integ;
    /* clamping anti-windup: do not integrate when it would push further into saturation */
    const bool push_high = (u >= p_max) && (error > 0.0f);
    const bool push_low = (u <= 0.0f) && (error < 0.0f);
    if (!push_high && !push_low) {
        *integ = clampf(*integ + PI_KI * error * CONTROL_PERIOD_S, 0.0f, p_max);
    }
    return clampf(PI_KP * error + *integ, 0.0f, p_max);
}

/* ---- Control step --------------------------------------------------------------- */

void ctrl_init(ctrl_t *c)
{
    *c = (ctrl_t){ .state = CTRL_NO_SUPPLY, .r_heater = HEATER_R_NOMINAL };
}

bool ctrl_is_fault(const ctrl_t *c)
{
    return c->state >= CTRL_FAULT_SENSOR;
}

static void check_safety(ctrl_t *c)
{
    if (ctrl_is_fault(c)) {
        return;                                 /* latched until reset */
    }
    if (c->temp_c < T_MIN_VALID_C) {
        c->state = CTRL_FAULT_SENSOR;
    } else if (c->temp_c > T_MAX_C) {
        c->state = CTRL_FAULT_OVERTEMP;
    } else if (c->supply_v > VS_MAX_V) {
        c->state = CTRL_FAULT_OVERVOLTAGE;
    } else if (c->duty >= HEATER_OPEN_DUTY && c->supply_v >= VS_MIN_V && c->current_a < HEATER_OPEN_A) {
        if (++c->open_steps >= HEATER_OPEN_STEPS) {
            c->state = CTRL_FAULT_HEATER_OPEN;
        }
    } else {
        c->open_steps = 0;
    }
    if (!ctrl_is_fault(c)) {
        c->state = (c->supply_v < VS_MIN_V) ? CTRL_NO_SUPPLY : CTRL_RUN;
    }
}

float ctrl_step(ctrl_t *c, const ctrl_inputs_t *in, float setpoint_c)
{
    const float r_ntc = ntc_resistance_from_adc(in->temp);
    c->temp_c = (r_ntc > 100.0f) ? ntc_temperature_c(r_ntc) : 999.0f;   /* NTC shorted */
    c->current_a = current_from_adc(in->current);
    c->supply_v = supply_from_adc(in->supply);

    /* heater resistance, from the duty cycle applied during the previous period */
    if (c->state == CTRL_RUN && c->duty >= 0.1f && c->current_a > 0.05f) {
        const float r = c->duty * c->supply_v / c->current_a;
        c->r_heater = clampf(c->r_heater + 0.2f * (r - c->r_heater), HEATER_R_MIN, HEATER_R_MAX);
    }

    check_safety(c);
    if (c->state != CTRL_RUN) {
        if (ctrl_is_fault(c)) {
            c->integ = 0.0f;
        }                                       /* no supply: integrator frozen */
        c->power_cmd_w = 0.0f;
        c->duty = 0.0f;
        return 0.0f;
    }

    const float vs2 = c->supply_v * c->supply_v;
    const float p_max = fminf(HEATER_P_MAX_W, vs2 / c->r_heater);
    c->power_cmd_w = pi_step(&c->integ, setpoint_c - c->temp_c, p_max);
    c->duty = clampf(c->power_cmd_w * c->r_heater / vs2, 0.0f, 1.0f);
    return c->duty;
}

/* ---- Telemetry ------------------------------------------------------------------ */

const char *ctrl_state_name(ctrl_state_t s)
{
    switch (s) {
    case CTRL_RUN:               return "RUN";
    case CTRL_NO_SUPPLY:         return "NO_SUPPLY";
    case CTRL_FAULT_SENSOR:      return "FAULT_SENSOR";
    case CTRL_FAULT_OVERTEMP:    return "FAULT_OVERTEMP";
    case CTRL_FAULT_HEATER_OPEN: return "FAULT_HEATER_OPEN";
    case CTRL_FAULT_OVERVOLTAGE: return "FAULT_OVERVOLTAGE";
    }
    return "?";
}

/* Fixed-point formatting: no dependency on printf float support (newlib-nano). */
typedef struct {
    char *p;
    char *end;
} out_t;

static void put_char(out_t *o, char ch)
{
    if (o->p < o->end) {
        *o->p++ = ch;
    }
}

static void put_str(out_t *o, const char *s)
{
    while (*s) {
        put_char(o, *s++);
    }
}

static void put_fixed(out_t *o, float v, unsigned decimals)
{
    uint32_t scale = 1;
    for (unsigned i = 0; i < decimals; i++) {
        scale *= 10u;
    }
    if (v < 0.0f) {
        put_char(o, '-');
        v = -v;
    }
    v = fminf(v, 9.9e5f);
    const uint32_t n = (uint32_t)(v * (float)scale + 0.5f);
    char digits[12];
    int len = 0;
    uint32_t ip = n / scale;
    do {
        digits[len++] = (char)('0' + ip % 10u);
        ip /= 10u;
    } while (ip);
    while (len) {
        put_char(o, digits[--len]);
    }
    if (decimals) {
        put_char(o, '.');
        uint32_t frac = n % scale;
        for (uint32_t d = scale / 10u; d; d /= 10u) {
            put_char(o, (char)('0' + frac / d));
            frac %= d;
        }
    }
}

size_t ctrl_format_csv(char *buf, size_t size, const ctrl_t *c, float time_s, float setpoint_c)
{
    if (size == 0) {
        return 0;
    }
    out_t o = { buf, buf + size - 1 };
    put_fixed(&o, time_s, 1);           put_char(&o, ',');
    put_fixed(&o, c->temp_c, 2);        put_char(&o, ',');
    put_fixed(&o, setpoint_c, 1);       put_char(&o, ',');
    put_fixed(&o, c->power_cmd_w, 2);   put_char(&o, ',');
    put_fixed(&o, 100.0f * c->duty, 1); put_char(&o, ',');
    put_fixed(&o, c->current_a, 3);     put_char(&o, ',');
    put_fixed(&o, c->supply_v, 2);      put_char(&o, ',');
    put_fixed(&o, c->r_heater, 1);      put_char(&o, ',');
    put_str(&o, ctrl_state_name(c->state));
    put_str(&o, "\r\n");
    *o.p = '\0';
    return (size_t)(o.p - buf);
}
