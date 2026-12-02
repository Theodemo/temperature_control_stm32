/**
 * Host test of control.c: thermistor conversion, measuring chain, PI loop on the
 * identified thermal model, safety. Build and run with `make test`.
 */
#include <math.h>
#include <stdio.h>
#include <string.h>

#include "control.h"

static int failures;
static int checks;

#define CHECK(cond, ...)                                              \
    do {                                                              \
        checks++;                                                     \
        if (!(cond)) {                                                \
            failures++;                                               \
            printf("FAIL line %d: ", __LINE__);                       \
            printf(__VA_ARGS__);                                      \
            printf("\n");                                             \
        }                                                             \
    } while (0)

/* ---- Models of the hardware ----------------------------------------------------- */

/* NTC datasheet table (EPCOS B57045K473K): R/R25 from -5 to 110 degC, every 5 degC */
static const double NTC_RATIO[] = {
    4.6331, 3.5243, 2.6995, 2.0831, 1.6189, 1.2666, 1.0, 0.78351, 0.62372, 0.49937,
    0.40218, 0.32557, 0.26402, 0.21527, 0.17693, 0.14616, 0.12097, 0.10053, 0.083761,
    0.070039, 0.058937, 0.049777, 0.042146, 0.035803,
};

/* resistance at t_c, by bisection on the firmware conversion */
static double ntc_r(double t_c)
{
    double lo = 100.0, hi = 1e7;
    for (int i = 0; i < 100; i++) {
        const double mid = sqrt(lo * hi);
        if (ntc_temperature_c((float)mid) > t_c) {
            lo = mid;
        } else {
            hi = mid;
        }
    }
    return sqrt(lo * hi);
}

static uint16_t adc_code(double volts)
{
    double c = volts / VDDA_V * ADC_FULL_SCALE;
    c = c < 0.0 ? 0.0 : (c > ADC_FULL_SCALE ? ADC_FULL_SCALE : c);
    return (uint16_t)lround(c);
}

/* AD623 output of the thermistor channel, limited to its output swing (0.01..2.8 V) */
static double bridge_volts(double r_ntc)
{
    const double vp = VDDA_V * BRIDGE_R2_OHM / (BRIDGE_R1_OHM + BRIDGE_R2_OHM + r_ntc);
    const double vm = VDDA_V * BRIDGE_R4_OHM / (BRIDGE_R3_OHM + BRIDGE_R4_OHM);
    const double v = GAIN_T * (vp - vm);
    return v < 0.01 ? 0.01 : (v > 2.8 ? 2.8 : v);
}

/* Bench: FOPDT thermal model identified on the heating test, PWM-driven heater. */
#define C_TH   27.23    /* J/K  */
#define G_TH   0.3782   /* W/K  */
#define T_AMB  21.4     /* degC */
#define LAG    63       /* 6.3 s dead time, in control periods */

typedef struct {
    double temp;
    double history[LAG + 1];
    double r_heater;     /* real heater resistance */
    double supply;       /* real supply voltage    */
    double duty;         /* applied duty cycle     */
} bench_t;

static void bench_init(bench_t *b, double r_heater, double supply)
{
    b->temp = T_AMB;
    for (int i = 0; i <= LAG; i++) {
        b->history[i] = T_AMB;
    }
    b->r_heater = r_heater;
    b->supply = supply;
    b->duty = 0.0;
}

static ctrl_inputs_t bench_measure(const bench_t *b)
{
    const double i_avg = b->duty * b->supply / b->r_heater;   /* RC-filtered current */
    return (ctrl_inputs_t){
        .temp = adc_code(bridge_volts(ntc_r(b->history[0]))),
        .current = adc_code(i_avg * R_SHUNT_OHM * GAIN_I),
        .supply = adc_code(b->supply / VS_DIVIDER),
    };
}

static void bench_advance(bench_t *b, double duty)
{
    b->duty = duty;
    const double p = duty * b->supply * b->supply / b->r_heater;
    for (int i = 0; i < 10; i++) {                             /* 10 x 10 ms */
        b->temp += 0.01 * (p - G_TH * (b->temp - T_AMB)) / C_TH;
    }
    memmove(b->history, b->history + 1, LAG * sizeof b->history[0]);
    b->history[LAG] = b->temp;
}

/* ---- Tests ---------------------------------------------------------------------- */

static void test_thermistor(void)
{
    double worst = 0.0;
    for (size_t i = 0; i < sizeof NTC_RATIO / sizeof NTC_RATIO[0]; i++) {
        const double t = -5.0 + 5.0 * (double)i;
        const double err = ntc_temperature_c((float)(NTC_RATIO[i] * 47e3)) - t;
        worst = fmax(worst, fabs(err));
    }
    CHECK(worst < 0.15, "Steinhart-Hart vs datasheet: %.3f K", worst);
    printf("  Steinhart-Hart vs datasheet table: max error %.3f K\n", worst);

    worst = 0.0;
    for (double t = 0.0; t <= 100.0; t += 0.5) {
        const uint16_t code = adc_code(bridge_volts(ntc_r(t)));
        const double err = ntc_temperature_c(ntc_resistance_from_adc(code)) - t;
        worst = fmax(worst, fabs(err));
    }
    CHECK(worst < 0.1, "measuring chain 0..100 degC: %.3f K", worst);
    printf("  bridge + AD623 + 12-bit ADC, 0..100 degC: max error %.3f K\n", worst);
}

static void test_conversions(void)
{
    const float i = current_from_adc(adc_code(1.0 * R_SHUNT_OHM * GAIN_I));
    const float v = supply_from_adc(adc_code(15.0 / VS_DIVIDER));
    CHECK(fabs(i - 1.0) < 0.002, "current 1 A read as %.4f A", i);
    CHECK(fabs(v - 15.0) < 0.01, "supply 15 V read as %.3f V", v);
}

/* The C PI, run like scripts/thermal.py simulate(), must give the same response. */
static void test_pi_matches_python(void)
{
    static const struct { double t, temp, power; } ref[] = {
        {50.0, 39.4548, 15.0000}, {100.0, 47.6230, 11.2558}, {150.0, 49.2092, 10.9705},
        {200.0, 49.7385, 10.8674}, {300.0, 49.9714, 10.8221}, {600.0, 50.0000, 10.8165},
    };
    double temp = T_AMB, history[LAG + 1];
    for (int i = 0; i <= LAG; i++) {
        history[i] = T_AMB;
    }
    float integ = 0.0f;
    size_t r = 0;
    for (int k = 0; k <= 6000 && r < sizeof ref / sizeof ref[0]; k++) {
        const double measured = history[0];
        const double p = pi_step(&integ, (float)(SETPOINT_C - measured), HEATER_P_MAX_W);
        if (fabs(k * 0.1 - ref[r].t) < 1e-6) {
            CHECK(fabs(measured - ref[r].temp) < 0.01 && fabs(p - ref[r].power) < 0.01,
                  "t = %.0f s: C gives %.4f degC %.4f W, Python %.4f degC %.4f W",
                  ref[r].t, measured, p, ref[r].temp, ref[r].power);
            r++;
        }
        temp += 0.1 * (p - 0.3782 * (temp - T_AMB)) / 27.23;
        memmove(history, history + 1, LAG * sizeof history[0]);
        history[LAG] = temp;
    }
    CHECK(r == sizeof ref / sizeof ref[0], "reference points not reached");
}

static void test_closed_loop(void)
{
    bench_t b;
    ctrl_t c;
    bench_init(&b, 12.0, 15.0);         /* heater 12 ohm: nominal guess is 15 ohm */
    ctrl_init(&c);
    double peak = 0.0, settled_at = -1.0;
    for (int k = 0; k < 9000; k++) {
        const ctrl_inputs_t in = bench_measure(&b);
        bench_advance(&b, ctrl_step(&c, &in, SETPOINT_C));
        peak = fmax(peak, b.temp);
        if (fabs(b.temp - SETPOINT_C) > 0.5) {
            settled_at = -1.0;
        } else if (settled_at < 0.0) {
            settled_at = k * 0.1;
        }
    }
    const double p_ss = G_TH * (SETPOINT_C - T_AMB);
    printf("  closed loop: overshoot %.2f K, within 0.5 K after %.0f s, final %.2f degC, "
           "%.2f W, heater estimated at %.2f ohm\n",
           peak - SETPOINT_C, settled_at, b.temp, c.power_cmd_w, c.r_heater);
    CHECK(c.state == CTRL_RUN, "state %s", ctrl_state_name(c.state));
    CHECK(fabs(b.temp - SETPOINT_C) < 0.1, "final temperature %.2f", b.temp);
    CHECK(peak - SETPOINT_C < 0.5, "overshoot %.2f K", peak - SETPOINT_C);
    CHECK(settled_at > 0.0 && settled_at < 250.0, "settling %.0f s", settled_at);
    CHECK(fabs(c.r_heater - 12.0) < 0.3, "heater resistance %.2f", c.r_heater);
    CHECK(fabs(c.power_cmd_w - p_ss) < 0.3, "power %.2f W, expected %.2f W", c.power_cmd_w, p_ss);

    /* 15 V supply switched off for 60 s: heater off, integrator frozen, then resumes */
    const float integ = c.integ;
    b.supply = 0.0;
    for (int k = 0; k < 600; k++) {
        const ctrl_inputs_t in = bench_measure(&b);
        bench_advance(&b, ctrl_step(&c, &in, SETPOINT_C));
        CHECK(b.duty == 0.0, "duty %.3f without supply", b.duty);
    }
    CHECK(c.state == CTRL_NO_SUPPLY && c.integ == integ, "no supply: state %s, integ %.3f -> %.3f",
          ctrl_state_name(c.state), integ, c.integ);
    b.supply = 15.0;
    peak = 0.0;
    for (int k = 0; k < 6000; k++) {
        const ctrl_inputs_t in = bench_measure(&b);
        bench_advance(&b, ctrl_step(&c, &in, SETPOINT_C));
        peak = fmax(peak, b.temp);
    }
    CHECK(c.state == CTRL_RUN && fabs(b.temp - SETPOINT_C) < 0.1 && peak - SETPOINT_C < 0.5,
          "after supply recovery: %s, %.2f degC, peak %.2f", ctrl_state_name(c.state), b.temp, peak);
}

static ctrl_state_t run_with(ctrl_inputs_t in, int steps, float duty_before)
{
    ctrl_t c;
    ctrl_init(&c);
    c.state = CTRL_RUN;
    c.duty = duty_before;
    float duty = 0.0f;
    for (int k = 0; k < steps; k++) {
        duty = ctrl_step(&c, &in, SETPOINT_C);
    }
    CHECK(!ctrl_is_fault(&c) || duty == 0.0f, "fault %s with duty %.2f", ctrl_state_name(c.state), duty);
    return c.state;
}

static void test_faults(void)
{
    const uint16_t t25 = adc_code(bridge_volts(ntc_r(25.0)));
    const uint16_t v15 = adc_code(15.0 / VS_DIVIDER);
    const uint16_t i1 = adc_code(1.0 * R_SHUNT_OHM * GAIN_I);

    ctrl_state_t s = run_with((ctrl_inputs_t){ adc_code(bridge_volts(1e12)), i1, v15 }, 1, 0.5f);
    CHECK(s == CTRL_FAULT_SENSOR, "NTC open: %s", ctrl_state_name(s));
    s = run_with((ctrl_inputs_t){ adc_code(bridge_volts(0.0)), i1, v15 }, 1, 0.5f);
    CHECK(s == CTRL_FAULT_OVERTEMP, "NTC shorted: %s", ctrl_state_name(s));
    s = run_with((ctrl_inputs_t){ adc_code(bridge_volts(ntc_r(95.0))), i1, v15 }, 1, 0.5f);
    CHECK(s == CTRL_FAULT_OVERTEMP, "95 degC: %s", ctrl_state_name(s));
    s = run_with((ctrl_inputs_t){ t25, i1, 4095 }, 1, 0.5f);
    CHECK(s == CTRL_FAULT_OVERVOLTAGE, "19 V supply: %s", ctrl_state_name(s));
    s = run_with((ctrl_inputs_t){ t25, 0, v15 }, HEATER_OPEN_STEPS - 1, 1.0f);
    CHECK(s == CTRL_RUN, "heater open, before 2 s: %s", ctrl_state_name(s));
    s = run_with((ctrl_inputs_t){ t25, 0, v15 }, HEATER_OPEN_STEPS, 1.0f);
    CHECK(s == CTRL_FAULT_HEATER_OPEN, "heater open, after 2 s: %s", ctrl_state_name(s));

    /* faults are latched: a valid measurement afterwards does not restart the heater */
    ctrl_t c;
    ctrl_init(&c);
    ctrl_inputs_t in = { adc_code(bridge_volts(1e12)), 0, v15 };
    ctrl_step(&c, &in, SETPOINT_C);
    in.temp = t25;
    const float duty = ctrl_step(&c, &in, SETPOINT_C);
    CHECK(c.state == CTRL_FAULT_SENSOR && duty == 0.0f, "latched fault: %s, duty %.2f",
          ctrl_state_name(c.state), duty);
}

static void test_csv(void)
{
    ctrl_t c;
    ctrl_init(&c);
    c.state = CTRL_RUN;
    c.temp_c = 49.876f;
    c.power_cmd_w = 10.8f;
    c.duty = 0.576f;
    c.current_a = 0.7203f;
    c.supply_v = 15.02f;
    c.r_heater = 12.04f;
    char line[128];
    ctrl_format_csv(line, sizeof line, &c, 123.4f, 50.0f);
    CHECK(strcmp(line, "123.4,49.88,50.0,10.80,57.6,0.720,15.02,12.0,RUN\r\n") == 0, "csv: %s", line);
    char small[8];
    const size_t n = ctrl_format_csv(small, sizeof small, &c, 123.4f, 50.0f);
    CHECK(n == 7 && small[7] == '\0', "csv truncation: %zu", n);
}

int main(void)
{
    printf("control.c host test\n");
    test_thermistor();
    test_conversions();
    test_pi_matches_python();
    test_closed_loop();
    test_faults();
    test_csv();
    printf("%d checks, %d failures\n", checks, failures);
    return failures ? 1 : 0;
}
