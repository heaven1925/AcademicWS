"""Re-renders the scenario plots (paper Fig. "Representative functional scenarios") in IEEE style.

The recorded data are plotted unchanged; only the presentation differs from the thesis plots.
Input : figures/data/<name>.csv with columns
        time_s, vehicle_speed_kmh, steering_deg, inner_kmh, outer_kmh[, brake]
Output: figures/<name>.pdf (vector). graphicx prefers .pdf over .png, so the paper picks the
        new plots up automatically once they exist.
Usage : python figures/scripts/plot_scenarios.py [--check]
"""
import csv
import sys
from pathlib import Path

SCENARIOS = [
    "scenario-steering-sweep",
    "scenario-throttle-steering-ramp",
    "scenario-emergency-braking",
    "scenario-double-lane",
]
FIG_DIR = Path(__file__).resolve().parents[1]
DATA_DIR = FIG_DIR / "data"

# Grayscale-safe: every series differs in line style and marker, not only in color.
STYLE = {
    "vehicle_speed_kmh": dict(label="Vehicle speed", color="0.15", ls="-", marker="s"),
    "steering_deg": dict(label="Steering angle", color="tab:red", ls="--", marker="o"),
    "inner_kmh": dict(label="Inner wheel", color="tab:blue", ls="-", marker="^"),
    "outer_kmh": dict(label="Outer wheel", color="tab:green", ls="-.", marker="D"),
    "brake": dict(label="Brake command", color="0.35", ls="-", marker=None),
}


def load(path):
    with path.open(newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    if not rows:
        raise ValueError(f"{path}: no data rows")
    return {key: [float(r[key]) for r in rows] for key in rows[0]}


def series(ax, data, key):
    st = STYLE[key]
    n = len(data["time_s"])
    return ax.plot(data["time_s"], data[key], color=st["color"], ls=st["ls"], lw=1.1,
                   marker=st["marker"], markersize=3, markevery=max(1, n // 12),
                   label=st["label"])[0]


def render(name, plt, MaxNLocator):
    data = load(DATA_DIR / f"{name}.csv")
    has_brake = "brake" in data
    rows = 3 if has_brake else 2
    fig, axes = plt.subplots(rows, 1, sharex=True, figsize=(3.45, 0.95 * rows + 0.35))

    ax = axes[0]
    lines = [series(ax, data, "vehicle_speed_kmh")]
    ax.set_ylabel("Speed (km/h)")
    ax2 = ax.twinx()
    lines.append(series(ax2, data, "steering_deg"))
    ax2.set_ylabel("Steering (deg)")
    ax2.yaxis.set_major_locator(MaxNLocator(4))
    ax.legend(lines, [l.get_label() for l in lines], loc="upper right", ncol=2)

    ax = axes[1]
    series(ax, data, "inner_kmh")
    series(ax, data, "outer_kmh")
    ax.set_ylabel("Wheel speed (km/h)")
    ax.legend(loc="upper right", ncol=2)

    if has_brake:
        ax = axes[2]
        series(ax, data, "brake")
        ax.set_ylabel("Brake (–)")
        ax.set_ylim(-0.05, 1.05)

    for ax in axes:
        ax.yaxis.set_major_locator(MaxNLocator(4))
        ax.xaxis.set_major_locator(MaxNLocator(6))
        ax.grid(True, lw=0.3, color="0.85")
    axes[-1].set_xlabel("Time (s)")
    fig.align_ylabels(axes)
    fig.tight_layout(pad=0.2, h_pad=0.3)
    out = FIG_DIR / f"{name}.pdf"
    fig.savefig(out)
    plt.close(fig)
    print(f"OK: {out}")


def main():
    try:
        import matplotlib
        matplotlib.use("Agg")
        import matplotlib.pyplot as plt
        from matplotlib.ticker import MaxNLocator
    except ImportError:
        print("matplotlib missing: python -m pip install matplotlib", file=sys.stderr)
        return 2
    missing = [n for n in SCENARIOS if not (DATA_DIR / f"{n}.csv").exists()]
    if "--check" in sys.argv:
        print(f"matplotlib {matplotlib.__version__}; missing data: {missing or 'none'}")
        return 0
    if missing:
        print(f"Missing CSV files in {DATA_DIR}: {', '.join(missing)}", file=sys.stderr)
        return 1
    plt.rcParams.update({
        "font.family": "serif", "font.serif": ["Times New Roman", "Times", "DejaVu Serif"],
        "font.size": 8, "axes.labelsize": 8, "legend.fontsize": 7,
        "xtick.labelsize": 7, "ytick.labelsize": 7, "legend.frameon": False,
        "pdf.fonttype": 42,
    })
    for name in SCENARIOS:
        render(name, plt, MaxNLocator)
    return 0


if __name__ == "__main__":
    sys.exit(main())
