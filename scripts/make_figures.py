"""Figures of the README and the numbers used by the firmware.

Usage:  python scripts/make_figures.py          (writes docs/img/*.png)
"""
import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

import thermal as th

OUT = th.ROOT / "docs" / "img"

# reference palette (categorical slots in fixed order) and text inks
BLUE, ORANGE, AQUA = "#257de0", "#f47230", "#00b894"
INK, INK2, GRID = "#191919", "#666666", "#e6e6e6"

# temperatures of the 2024 notebook, converted with a degree-9 polynomial + fsolve
T_ORIGINAL = np.array([20.49, 26.77, 33.17, 40.20, 45.20, 48.51, 50.67, 52.10,
                       53.23, 53.85, 54.60, 55.14, 55.56, 55.81, 55.96, 56.14])

plt.rcParams.update({
    "font.size": 10, "axes.edgecolor": INK2, "axes.labelcolor": INK, "axes.titlesize": 11,
    "axes.titleweight": "bold", "axes.titlelocation": "left", "xtick.color": INK2,
    "ytick.color": INK2, "axes.spines.top": False, "axes.spines.right": False,
    "axes.grid": True, "grid.color": GRID, "grid.linewidth": 0.8, "legend.frameon": False,
    "lines.linewidth": 2, "savefig.dpi": 150, "savefig.bbox": "tight",
})


def figure_identification(t, temp, fo, fd):
    tt = np.linspace(0, 300, 601)
    fig, ax = plt.subplots(figsize=(7.2, 4.2))
    ax.plot(t, T_ORIGINAL, "o", ms=6, mfc="none", mec="#9c9c9c", mew=1.4,
            label="original conversion (polynomial), up to 3.9 K too high")
    ax.plot(tt, th.first_order(tt, fo["c_th"], fo["g_th"], fo["t_amb"]), color=ORANGE, ls="--",
            label=f"first order: C = {fo['c_th']:.1f} J/K, G = {fo['g_th']:.3f} W/K (rms {fo['rms']:.2f} K)")
    ax.plot(tt, th.fopdt(tt, fd["c_th"], fd["g_th"], fd["t_amb"], fd["delay"]), color=AQUA,
            label=f"with dead time: C = {fd['c_th']:.1f} J/K, G = {fd['g_th']:.3f} W/K, "
                  f"L = {fd['delay']:.1f} s (rms {fd['rms']:.2f} K)")
    ax.plot(t, temp, "o", ms=7, color=BLUE, mec="white", mew=1.2, label="measured (Steinhart-Hart)")
    ax.set(xlabel="time (s)", ylabel="temperature (°C)", xlim=(-5, 305))
    ax.set_title("Heating test at 12 W: identification of the thermal model")
    ax.legend(loc="lower right", fontsize=8.5)
    fig.savefig(OUT / "model_identification.png")
    plt.close(fig)


def figure_pi(fd):
    t_new, temp_new, p_new = th.simulate(fd)
    t_old, temp_old, p_old = th.simulate(fd, kp=10.0, ki=0.01)
    fig, (a, b) = plt.subplots(2, 1, figsize=(7.2, 5.6), sharex=True, gridspec_kw={"height_ratios": [3, 2]})
    a.axhline(th.SETPOINT, color=INK2, ls=(0, (4, 3)), lw=1)
    a.text(895, th.SETPOINT + 0.6, f"set point {th.SETPOINT:.0f} °C", color=INK2, ha="right", fontsize=9)
    a.plot(t_old, temp_old, color=ORANGE, label="original gains: Kp = 10 W/K, Ki = 0.01 W/(K·s)")
    a.plot(t_new, temp_new, color=BLUE, label=f"new gains: Kp = {th.KP:g} W/K, Ki = {th.KI:g} W/(K·s)")
    a.set(ylabel="temperature (°C)", ylim=(18, 56))
    a.set_title("PI loop of the firmware, simulated on the identified model")
    a.legend(loc="lower right", fontsize=8.5)
    b.plot(t_old, p_old, color=ORANGE, lw=1.4)
    b.plot(t_new, p_new, color=BLUE, lw=1.6)
    b.set(xlabel="time (s)", ylabel="heating power (W)", ylim=(-0.5, 16), xlim=(0, 900))
    fig.align_ylabels()
    fig.savefig(OUT / "pi_simulation.png")
    plt.close(fig)


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    t_tab, r_tab = th.load_ntc_table()
    keep = (t_tab >= th.FIT_RANGE_C[0]) & (t_tab <= th.FIT_RANGE_C[1])
    err = th.ntc_temperature(r_tab[keep]) - t_tab[keep]
    print("Steinhart-Hart A, B, C =", ", ".join(f"{c:.6e}" for c in th.SH))
    print(f"  max fit error on {th.FIT_RANGE_C[0]:.0f}..{th.FIT_RANGE_C[1]:.0f} degC: {np.abs(err).max():.3f} K")

    t, r, temp = th.load_heating_test()
    fo, fd = th.identify(t, temp)
    print("First order:", {k: round(v, 3) for k, v in fo.items()})
    print("FOPDT      :", {k: round(v, 3) for k, v in fd.items()})
    print(f"  power needed at {th.SETPOINT:.0f} degC: {fd['g_th'] * (th.SETPOINT - fd['t_amb']):.1f} W"
          f" (max {th.P_MAX:.0f} W -> highest reachable {fd['t_amb'] + th.P_MAX / fd['g_th']:.1f} degC)")
    for name, kp, ki in [("original", 10.0, 0.01), ("new", th.KP, th.KI)]:
        wc, pm, gm = th.loop_margins(fd, kp, ki)
        print(f"  {name:8s} Kp={kp:g} Ki={ki:g}: crossover {wc:.3f} rad/s, PM {pm:.0f} deg, GM {gm:.1f} dB")

    print("Bridge output (fraction of VDDA): ",
          ", ".join(f"{tc} degC -> {th.bridge_ratio(tc) * th.VDDA:.2f} V" for tc in (0, 25, 50, 100)))
    figure_identification(t, temp, fo, fd)
    figure_pi(fd)
    print("figures written to", OUT)


if __name__ == "__main__":
    main()
