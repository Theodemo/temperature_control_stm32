"""Identified thermal model vs measurements, and the PI loop run by the firmware.

Model (first order):  P·Cp · dT/dt = Pe − hc · (T − T0)
Values identified in notebooks/thermal_model_and_pi.ipynb: P·Cp = 23 J/K, hc = 0.33 W/K,
heating test at Pe = 12 W. The PI parameters are those of firmware/IPS_Asserv/Core/Src/main.c
(Kp = 10, Ki = 0.01, set point 60 °C, Pe limited to 15 W).

Usage: python scripts/plot_model_and_pi.py [output.png]
"""
import sys
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

PCP, HC, T0 = 23.0, 0.33, 20.5

# heating test: thermistor readings converted to temperature (notebook, cell "time_points")
t_meas = np.arange(0, 301, 20)
T_meas = np.array([20.49, 26.77, 33.17, 40.20, 45.20, 48.51, 50.67, 52.10, 53.23,
                   53.85, 54.60, 55.14, 55.56, 55.81, 55.96, 56.14])


def model(t, pe):
    return T0 + pe / HC * (1 - np.exp(-HC * t / PCP))


def pi_loop(kp=10.0, ki=0.01, setpoint=60.0, pmax=15.0, dt=0.1, tf=600.0):
    t = np.arange(0, tf, dt)
    T = np.empty_like(t); P = np.empty_like(t)
    temp, integral = T0, 0.0
    for k in range(len(t)):
        err = setpoint - temp
        integral += err * dt
        pe = min(max(kp * err + ki * integral, 0.0), pmax)
        temp += dt * (pe - HC * (temp - T0)) / PCP
        T[k], P[k] = temp, pe
    return t, T, P


def main(out):
    fig, (a, b) = plt.subplots(1, 2, figsize=(13, 4.4), dpi=130)
    tt = np.linspace(0, 300, 600)
    a.plot(t_meas, T_meas, "o", label="measured (thermistor)")
    a.plot(tt, model(tt, 12.0), lw=2, label="model: P·Cp = 23 J/K, hc = 0.33 W/K")
    a.set(title="Heating test at 12 W: model identification", xlabel="time (s)", ylabel="temperature (°C)")
    a.legend(loc="lower right"); a.grid(alpha=0.3)

    t, T, P = pi_loop()
    b.plot(t, T, lw=2, label="temperature")
    b.axhline(60, color="gray", ls="--", lw=1, label="set point 60 °C")
    b2 = b.twinx(); b2.plot(t, P, color="tab:green", lw=1.3, label="heating power"); b2.set_ylabel("power (W)"); b2.set_ylim(0, 16)
    b.set(title="PI loop of the firmware (simulated on the model)", xlabel="time (s)", ylabel="temperature (°C)")
    lines = b.get_lines() + b2.get_lines()
    b.legend(lines, [l.get_label() for l in lines], loc="center right"); b.grid(alpha=0.3)
    fig.tight_layout(); fig.savefig(out)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "model_and_pi.png")
