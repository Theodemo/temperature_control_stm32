"""Thermistor, thermal model and PI loop of the heating-resistor bench.

Everything the firmware relies on is computed here, so the numbers in
firmware/IPS_Asserv/Core/Inc/control.h can be traced back to the data:

* NTC EPCOS B57045K473K (R25 = 47 kOhm): datasheet R/T table, Steinhart-Hart fit.
* Measuring bridge + AD623 of the shield (hardware/kicad): ADC code <-> resistance.
* Thermal model identified on the 12 W heating test (data/heating_test_12W.csv):
  first order, and first order plus dead time (FOPDT).
* PI controller with power saturation and anti-windup, the same algorithm as
  control_pi_step() in firmware/IPS_Asserv/Core/Src/control.c.
"""
from pathlib import Path

import numpy as np
from scipy.optimize import curve_fit

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data"

# --- Thermistor -----------------------------------------------------------------
R25 = 47e3  # ohm, EPCOS B57045K473K (tolerance +/-10 %)
FIT_RANGE_C = (-10.0, 110.0)  # range used for the Steinhart-Hart fit


def load_ntc_table():
    """Datasheet R/T table: temperature (degC) and resistance (ohm)."""
    t, ratio = np.loadtxt(DATA / "ntc_b57045k473k.csv", delimiter=",", skiprows=1, unpack=True)
    return t, ratio * R25


def fit_steinhart_hart(t_c=None, r_ohm=None, t_range=FIT_RANGE_C):
    """Least-squares fit of 1/T = A + B ln R + C (ln R)^3 (T in kelvin)."""
    if t_c is None:
        t_c, r_ohm = load_ntc_table()
    keep = (t_c >= t_range[0]) & (t_c <= t_range[1])
    ln_r = np.log(r_ohm[keep])
    m = np.column_stack([np.ones_like(ln_r), ln_r, ln_r**3])
    coeffs, *_ = np.linalg.lstsq(m, 1.0 / (t_c[keep] + 273.15), rcond=None)
    return coeffs


SH = fit_steinhart_hart()


def ntc_temperature(r_ohm, coeffs=SH):
    """Resistance (ohm) -> temperature (degC)."""
    ln_r = np.log(r_ohm)
    return 1.0 / (coeffs[0] + coeffs[1] * ln_r + coeffs[2] * ln_r**3) - 273.15


def ntc_resistance(t_c, coeffs=SH):
    """Temperature (degC) -> resistance (ohm): inverse of Steinhart-Hart (Cardano)."""
    a, b, c = coeffs
    y = 1.0 / (np.asarray(t_c, dtype=float) + 273.15)
    p, q = b / c, (a - y) / c
    disc = np.sqrt((q / 2) ** 2 + (p / 3) ** 3)
    return np.exp(np.cbrt(-q / 2 + disc) + np.cbrt(-q / 2 - disc))


# --- Measuring chain of the shield (values from the KiCad schematic) ---------------
VDDA = 3.3              # V, ADC reference = bridge supply (ratiometric measurement)
ADC_FULL_SCALE = 4095.0
BRIDGE_RA = 10e3        # R1: 3V3 -> NTC
BRIDGE_RB = 10e3        # R2: NTC -> GND, node = AD623 +IN
BRIDGE_RC = 100e3       # R3: 3V3 -> reference node (AD623 -IN)
BRIDGE_RD = 4.7e3       # R4: reference node -> GND
GAIN_T = 1 + 100e3 / 100e3     # AD623, RG = 100 kOhm -> G = 2
R_SHUNT = 0.05          # ohm
GAIN_I = 1 + 100e3 / 4.3e3     # AD623, RG = 4.3 kOhm -> G = 24.26
VS_DIVIDER = (47e3 + 10e3) / 10e3  # supply sense divider 47k / 10k


def bridge_ratio(t_c):
    """AD623 output of the thermistor channel, as a fraction of VDDA."""
    r = ntc_resistance(t_c)
    v_plus = BRIDGE_RB / (BRIDGE_RA + BRIDGE_RB + r)
    v_minus = BRIDGE_RD / (BRIDGE_RC + BRIDGE_RD)
    return np.clip(GAIN_T * (v_plus - v_minus), 0.0, None)


def bridge_resistance(ratio):
    """Inverse of bridge_ratio(): fraction of VDDA -> NTC resistance (ohm)."""
    k = ratio / GAIN_T + BRIDGE_RD / (BRIDGE_RC + BRIDGE_RD)
    return BRIDGE_RB / k - BRIDGE_RA - BRIDGE_RB


# --- Heating test and thermal model ------------------------------------------------
P_TEST = 12.0  # W, constant power during the heating test


def load_heating_test():
    """Heating test at 12 W: time (s), NTC resistance (ohm), temperature (degC)."""
    t, r_k = np.loadtxt(DATA / "heating_test_12W.csv", delimiter=",", skiprows=1, unpack=True)
    r = r_k * 1e3
    return t, r, ntc_temperature(r)


def first_order(t, c_th, g_th, t_amb, p=P_TEST):
    """Step response of C dT/dt = P - G (T - Tamb)."""
    return t_amb + p / g_th * (1 - np.exp(-g_th * t / c_th))


def fopdt(t, c_th, g_th, t_amb, delay, p=P_TEST):
    """First order plus dead time: the same model, delayed by `delay` seconds."""
    return first_order(np.clip(t - delay, 0.0, None), c_th, g_th, t_amb, p)


def identify(t, temp):
    """Fit both models; returns dicts of parameters and RMS residual (K)."""
    p1, _ = curve_fit(lambda t, c, g, ta: first_order(t, c, g, ta), t, temp, p0=[25, 0.35, temp[0]])
    p2, _ = curve_fit(lambda t, c, g, ta, d: fopdt(t, c, g, ta, d), t, temp, p0=[25, 0.35, temp[0], 3])
    rms1 = np.sqrt(np.mean((temp - first_order(t, *p1)) ** 2))
    rms2 = np.sqrt(np.mean((temp - fopdt(t, *p2)) ** 2))
    fo = dict(c_th=p1[0], g_th=p1[1], t_amb=p1[2], tau=p1[0] / p1[1], rms=rms1)
    fd = dict(c_th=p2[0], g_th=p2[1], t_amb=p2[2], delay=p2[3], tau=p2[0] / p2[1], rms=rms2)
    return fo, fd


# --- PI controller (same algorithm as the firmware) --------------------------------
KP = 2.0      # W/K
KI = 0.04     # W/(K.s)  -> Ti = 50 s
DT = 0.1      # s, control period
P_MAX = 15.0  # W, heater rating
SETPOINT = 50.0


def pi_step(state, error, p_max, kp=KP, ki=KI, dt=DT):
    """One PI step with clamping anti-windup. `state` is the integral term (W)."""
    u = kp * error + state
    # integrate only if it does not push further into saturation
    if not ((u >= p_max and error > 0) or (u <= 0.0 and error < 0)):
        state = min(max(state + ki * error * dt, 0.0), p_max)
    u = min(max(kp * error + state, 0.0), p_max)
    return state, u


def simulate(model, kp=KP, ki=KI, setpoint=SETPOINT, p_max=P_MAX, t_end=900.0, dt=DT):
    """Closed loop on a FOPDT model (dict from identify()); returns t, T measured, P."""
    n = int(round(t_end / dt))
    lag = int(round(model.get("delay", 0.0) / dt))
    temp = model["t_amb"]
    history = [temp] * (lag + 1)  # the sensor sees the temperature `delay` seconds late
    integ = 0.0
    out = np.empty((n, 3))
    for k in range(n):
        measured = history[0]
        integ, p = pi_step(integ, setpoint - measured, p_max, kp, ki, dt)
        temp += dt * (p - model["g_th"] * (temp - model["t_amb"])) / model["c_th"]
        history = history[1:] + [temp]
        out[k] = (k * dt, measured, p)
    return out.T


def loop_margins(model, kp=KP, ki=KI):
    """Crossover frequency, phase margin (deg) and gain margin (dB) of PI x FOPDT."""
    w = np.logspace(-4, 1, 200_000)
    s = 1j * w
    loop = (kp + ki / s) * (1 / model["g_th"]) / (1 + model["tau"] * s) * np.exp(-s * model.get("delay", 0.0))
    mag, phase = np.abs(loop), np.unwrap(np.angle(loop))
    i = np.flatnonzero(np.diff(np.sign(mag - 1)))[0]
    j = np.flatnonzero(np.diff(np.sign(phase + np.pi)))
    pm = 180 + np.degrees(phase[i])
    gm = -20 * np.log10(mag[j[0]]) if len(j) else np.inf
    return w[i], pm, gm
