/**
 * @file    control.h
 * @brief   Temperature control of the heating resistor: measurements, PI loop, safety.
 *
 * Portable C (no register access), so the same code runs on the STM32 and in the
 * host test (test/test_control.c). The constants come from the shield schematic
 * (hardware/kicad) and from the analysis (notebooks/thermal_model_and_pi.ipynb).
 */
#ifndef CONTROL_H
#define CONTROL_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/* ---- Measuring chain of the shield ---------------------------------------------- */
#define ADC_FULL_SCALE      4095.0f
#define VDDA_V              3.3f        /* ADC reference, also supplies the bridge   */

/* Thermistor bridge:  3V3 - R1 - NTC - (+IN) - R2 - GND
 *                     3V3 - R3 - (-IN) - R4 - GND
 * AD623 U2 with RG = R5 = 100 k:  Vout = G_T * (V+IN - V-IN), REF = GND.
 * Vout / VDDA does not depend on the 3.3 V value (ratiometric measurement). */
#define BRIDGE_R1_OHM       10000.0f
#define BRIDGE_R2_OHM       10000.0f
#define BRIDGE_R3_OHM       100000.0f
#define BRIDGE_R4_OHM       4700.0f
#define GAIN_T              (1.0f + 100000.0f / 100000.0f)   /* = 2      */

/* NTC EPCOS B57045K473K, Steinhart-Hart fitted on the datasheet table (-10..110 degC,
 * error < 0.12 K): 1/T = A + B ln R + C (ln R)^3, T in kelvin. */
#define NTC_SH_A            1.1403726e-03f
#define NTC_SH_B            1.9038374e-04f
#define NTC_SH_C            1.3399428e-07f
#define NTC_T_OFFSET_C      0.0f        /* one-point calibration (R25 is +/-10 %)    */

/* Heater current: shunt R9 = 50 mOhm, AD623 U3 with RG = R7 = 4.3 k, RC filter
 * 1 k / 10 uF, so the ADC reads the current averaged over the PWM period. */
#define R_SHUNT_OHM         0.05f
#define GAIN_I              (1.0f + 100000.0f / 4300.0f)     /* = 24.26  */

/* Supply voltage: divider R13 = 47 k / R14 = 10 k. */
#define VS_DIVIDER          ((47000.0f + 10000.0f) / 10000.0f)

/* ---- Control ------------------------------------------------------------------- */
#define CONTROL_PERIOD_MS   100u
#define CONTROL_PERIOD_S    0.1f
#define SETPOINT_C          50.0f       /* 60 degC would need 14.6 W out of 15 W    */
#define PI_KP               2.0f        /* W/K                                      */
#define PI_KI               0.04f       /* W/(K.s), Ti = 50 s (SIMC tuning)         */
#define HEATER_P_MAX_W      15.0f       /* heater rating                            */
#define HEATER_R_NOMINAL    15.0f       /* ohm, first guess before it is measured   */
#define HEATER_R_MIN        3.0f
#define HEATER_R_MAX        200.0f

/* ---- Safety -------------------------------------------------------------------- */
#define T_MIN_VALID_C       0.0f        /* below: NTC open (reads about -4 degC)    */
#define T_MAX_C             90.0f       /* above: overheating or NTC shorted        */
#define VS_MIN_V            8.0f        /* below: heater supply off, heating paused */
#define VS_MAX_V            18.0f       /* ADC input saturates at 18.8 V            */
#define HEATER_OPEN_A       0.02f       /* no current while the duty cycle is high  */
#define HEATER_OPEN_DUTY    0.2f
#define HEATER_OPEN_STEPS   20u         /* 2 s                                      */

typedef enum {
    CTRL_RUN = 0,           /* regulating                                            */
    CTRL_NO_SUPPLY,         /* 15 V absent: heater off, integrator frozen, resumes   */
    CTRL_FAULT_SENSOR,      /* latched faults: heater off until reset                */
    CTRL_FAULT_OVERTEMP,
    CTRL_FAULT_HEATER_OPEN,
    CTRL_FAULT_OVERVOLTAGE,
} ctrl_state_t;

/** Averaged ADC codes of one control period (12 bits, 0..4095). */
typedef struct {
    uint16_t temp;          /* PB0, ADC1_IN8: thermistor bridge amplifier            */
    uint16_t current;       /* PA0, ADC1_IN0: heater current amplifier               */
    uint16_t supply;        /* PA1, ADC1_IN1: heater supply divider                  */
} ctrl_inputs_t;

typedef struct {
    ctrl_state_t state;
    float integ;            /* integral term of the PI (W)                           */
    float r_heater;         /* estimated heater resistance (ohm)                     */
    float duty;             /* duty cycle applied during the last period (0..1)      */
    uint32_t open_steps;
    /* last values, for the telemetry */
    float temp_c, current_a, supply_v, power_cmd_w;
} ctrl_t;

void  ctrl_init(ctrl_t *c);

/** Runs one control period: returns the PWM duty cycle to apply (0..1). */
float ctrl_step(ctrl_t *c, const ctrl_inputs_t *in, float setpoint_c);

/** PI with clamping anti-windup; output in 0..p_max (W). */
float pi_step(float *integ, float error, float p_max);

float ntc_resistance_from_adc(uint16_t code);   /* ohm, <= 0 if out of range */
float ntc_temperature_c(float r_ohm);
float current_from_adc(uint16_t code);          /* A */
float supply_from_adc(uint16_t code);           /* V */

bool        ctrl_is_fault(const ctrl_t *c);
const char *ctrl_state_name(ctrl_state_t s);

/** One CSV telemetry line (see CTRL_CSV_HEADER); returns its length. */
#define CTRL_CSV_HEADER "time_s,temp_c,setpoint_c,power_cmd_w,duty_pct,current_a,supply_v,r_heater_ohm,state\r\n"
size_t ctrl_format_csv(char *buf, size_t size, const ctrl_t *c, float time_s, float setpoint_c);

#endif /* CONTROL_H */
