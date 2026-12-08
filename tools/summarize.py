"""Summarize benchmark results and draw the figures.

usage: python tools/summarize.py
Reads every results/<host>/bench.csv (+ machine.json, correctness.json) and writes
results/<host>/summary.json and results/<host>/fig_*.png.
Numbers: median of the measured runs, with min and max.
Speed-up  S = T_scalar(1 thread, same N) / T_version.
Efficiency E = S_threads / p, where S_threads = T(1 thread) / T(p threads) of the same build.
Karp-Flatt serial fraction e = (1/S - 1/p) / (1 - 1/p).
Gflop/s uses the common count of 20 floating-point operations per interaction.
"""
import csv
import glob
import json
import os
import statistics as st
from collections import defaultdict

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)

# reference categorical palette (fixed order) + text inks
C = {"scalar": "#257de0", "auto": "#f47230", "simd": "#00b894", "omp": "#f2a600",
     "omp_simd": "#6a4ce2", "ideal": "#9c9c9c"}
LABEL = {"scalar": "Scalar (V0)", "auto": "Auto-vectorized (V1)", "simd": "OpenMP SIMD (V2)",
         "omp": "Threads only", "omp_simd": "Threads + SIMD (V3)"}
TXT, TXT2, GRID = "#191919", "#666666", "#e6e6e6"
FLOPS_PER_INTERACTION = 20


def style(ax, title, xlabel, ylabel):
    ax.set_title(title, loc="left", fontsize=11, color=TXT)
    ax.set_xlabel(xlabel, color=TXT2)
    ax.set_ylabel(ylabel, color=TXT2)
    ax.grid(True, color=GRID, linewidth=0.8)
    ax.set_axisbelow(True)
    for s in ("top", "right"):
        ax.spines[s].set_visible(False)
    for s in ("left", "bottom"):
        ax.spines[s].set_color("#bdbdbd")
    ax.tick_params(colors=TXT2)


def agg(rows):
    t = [float(r["t_total"]) for r in rows]
    f = [float(r["t_force"]) for r in rows]
    u = [float(r["t_update"]) for r in rows]
    return {"median": st.median(t), "min": min(t), "max": max(t), "runs": len(t),
            "force_median": st.median(f), "update_median": st.median(u),
            "interactions": float(rows[0]["interactions"])}


def summarize_host(d):
    rows = list(csv.DictReader(open(os.path.join(d, "bench.csv"))))
    machine = json.load(open(os.path.join(d, "machine.json")))
    groups = defaultdict(list)
    for r in rows:
        groups[(r["experiment"], r["version"], r["kernel"], int(r["n"]), int(r["threads"]), int(r["steps"]))].append(r)
    A = {k: agg(v) for k, v in groups.items()}

    out = {"machine": machine, "single": [], "threads": [], "sym": []}
    # ---- single-thread comparison
    sizes = sorted({k[3] for k in A if k[0] == "single"})
    base = {}
    for n in sizes:
        b = A[("single", "scalar", "full", n, 1, 100)]
        base[n] = b["median"]
        for v in ["scalar", "auto", "simd"]:
            a = A[("single", v, "full", n, 1, 100)]
            out["single"].append({
                "version": v, "n": n, **a,
                "speedup_vs_scalar": b["median"] / a["median"],
                "ginter_per_s": a["interactions"] / a["median"] / 1e9,
                "gflops": a["interactions"] * FLOPS_PER_INTERACTION / a["median"] / 1e9,
                "force_share": a["force_median"] / a["median"],
            })
    # ---- threads
    tsizes = sorted({k[3] for k in A if k[0] == "threads"})
    for n in tsizes:
        for v in ["omp", "omp_simd"]:
            keys = sorted([k for k in A if k[0] == "threads" and k[1] == v and k[3] == n], key=lambda k: k[4])
            if not keys:
                continue
            t1 = A[keys[0]]["median"]
            for k in keys:
                a = A[k]
                p = k[4]
                s_self = t1 / a["median"]
                kf = ((1 / s_self - 1 / p) / (1 - 1 / p)) if p > 1 else None
                row = {"version": v, "n": n, "threads": p, **a,
                       "speedup_vs_own_1thread": s_self, "efficiency": s_self / p, "karp_flatt": kf,
                       "gflops": a["interactions"] * FLOPS_PER_INTERACTION / a["median"] / 1e9,
                       "update_share": a["update_median"] / a["median"]}
                if n in base:
                    row["speedup_vs_scalar"] = base[n] / a["median"]
                out["threads"].append(row)
    # ---- symmetric kernels
    for k, a in A.items():
        if k[0] == "sym":
            out["sym"].append({"version": k[1], "kernel": k[2], "n": k[3], "threads": k[4], "steps": k[5], **a})
    cpath = os.path.join(d, "correctness.json")
    if os.path.exists(cpath):
        out["correctness"] = json.load(open(cpath))
    json.dump(out, open(os.path.join(d, "summary.json"), "w"), indent=1)
    figures(d, out)
    return out


def figures(d, out):
    cpu = out["machine"].get("cpu", "")
    # 1) single-thread time vs N
    fig, ax = plt.subplots(figsize=(6.4, 3.8), dpi=200)
    for v in ["scalar", "auto", "simd"]:
        pts = sorted([(r["n"], r["median"]) for r in out["single"] if r["version"] == v and r["n"] != 1027])
        ax.plot([p[0] for p in pts], [p[1] for p in pts], marker="o", ms=5, lw=2, color=C[v], label=LABEL[v])
    ax.set_xscale("log", base=2); ax.set_yscale("log")
    ax.set_xticks([512, 1024, 2048, 4096, 8192]); ax.set_xticklabels(["512", "1024", "2048", "4096", "8192"])
    style(ax, f"One thread: run time vs number of bodies (100 steps)\n{cpu}", "Number of bodies N (log scale)",
          "Median run time, s (log scale)")
    ax.legend(frameon=False, fontsize=8)
    fig.tight_layout(); fig.savefig(os.path.join(d, "fig_single_time.png")); plt.close(fig)

    # 2) SIMD speed-up vs N
    fig, ax = plt.subplots(figsize=(6.4, 3.4), dpi=200)
    ns = sorted({r["n"] for r in out["single"]})
    width = 0.38
    xs = range(len(ns))
    for off, v in [(-width / 2, "auto"), (width / 2, "simd")]:
        vals = [next(r["speedup_vs_scalar"] for r in out["single"] if r["version"] == v and r["n"] == n) for n in ns]
        bars = ax.bar([x + off for x in xs], vals, width=width - 0.04, color=C[v], label=LABEL[v])
        for b, val in zip(bars, vals):
            ax.text(b.get_x() + b.get_width() / 2, val + 0.03, f"{val:.2f}x", ha="center", va="bottom", fontsize=7, color=TXT)
    ax.axhline(1.0, color=C["ideal"], lw=1, ls="--")
    ax.set_xticks(list(xs)); ax.set_xticklabels([str(n) for n in ns])
    style(ax, "Speed-up over the scalar version (one thread)", "Number of bodies N", "Speed-up (x)")
    ax.set_ylim(0, 4.7)
    ax.legend(frameon=False, fontsize=8, loc="upper center", ncol=2, bbox_to_anchor=(0.5, 1.0))
    fig.tight_layout(); fig.savefig(os.path.join(d, "fig_simd_speedup.png")); plt.close(fig)

    # 3) strong scaling, speed-up vs scalar baseline
    big = max(r["n"] for r in out["threads"])
    for n in sorted({r["n"] for r in out["threads"] if r["n"] in (1024, 4096, 8192)}):
        fig, axs = plt.subplots(1, 2, figsize=(7.2, 3.4), dpi=200)
        ax = axs[0]
        ps = sorted({r["threads"] for r in out["threads"] if r["n"] == n})
        for v in ["omp", "omp_simd"]:
            pts = sorted([(r["threads"], r["speedup_vs_own_1thread"]) for r in out["threads"] if r["version"] == v and r["n"] == n])
            if pts:
                ax.plot([p[0] for p in pts], [p[1] for p in pts], marker="o", ms=5, lw=2, color=C[v], label=LABEL[v])
        ax.plot(ps, ps, ls="--", lw=1, color=C["ideal"], label="Ideal (linear)")
        ax.set_xscale("log", base=2); ax.set_xticks(ps); ax.set_xticklabels([str(p) for p in ps])
        style(ax, f"Speed-up vs own 1-thread run, N = {n}", "Threads p", "Speed-up")
        ax.legend(frameon=False, fontsize=7)
        ax = axs[1]
        for v in ["omp", "omp_simd"]:
            pts = sorted([(r["threads"], r["efficiency"]) for r in out["threads"] if r["version"] == v and r["n"] == n])
            if pts:
                ax.plot([p[0] for p in pts], [p[1] for p in pts], marker="o", ms=5, lw=2, color=C[v], label=LABEL[v])
        ax.set_xscale("log", base=2); ax.set_xticks(ps); ax.set_xticklabels([str(p) for p in ps])
        ax.set_ylim(0, 1.1)
        style(ax, "Parallel efficiency E = S / p", "Threads p", "Efficiency")
        fig.tight_layout(); fig.savefig(os.path.join(d, f"fig_scaling_{n}.png")); plt.close(fig)

    # 4) overall speed-up vs scalar for the combined version, several N
    fig, ax = plt.subplots(figsize=(6.4, 3.6), dpi=200)
    seq = ["#257de0", "#f47230", "#00b894", "#f2a600", "#ee7fac"]
    for i, n in enumerate(sorted({r["n"] for r in out["threads"] if r["version"] == "omp_simd" and "speedup_vs_scalar" in r})):
        pts = sorted([(r["threads"], r["speedup_vs_scalar"]) for r in out["threads"]
                      if r["version"] == "omp_simd" and r["n"] == n and "speedup_vs_scalar" in r])
        ax.plot([p[0] for p in pts], [p[1] for p in pts], marker="o", ms=5, lw=2, color=seq[i % 5], label=f"N = {n}")
    ps = sorted({r["threads"] for r in out["threads"]})
    ax.set_xscale("log", base=2); ax.set_xticks(ps); ax.set_xticklabels([str(p) for p in ps])
    style(ax, "Threads + SIMD: total speed-up over the scalar 1-thread version", "Threads p", "Speed-up vs scalar (x)")
    ax.legend(frameon=False, fontsize=8)
    fig.tight_layout(); fig.savefig(os.path.join(d, "fig_total_speedup.png")); plt.close(fig)

    # 5) symmetric kernels
    sym = [r for r in out["sym"] if r["kernel"].startswith("sym-") and r["kernel"] != "sym-seq"]
    if sym:
        fig, ax = plt.subplots(figsize=(6.4, 3.6), dpi=200)
        kc = {"sym-race": "#ec4647", "sym-atomic": "#f2a600", "sym-private": "#00b894"}
        kl = {"sym-race": "Race (no sync, WRONG)", "sym-atomic": "Atomic", "sym-private": "Private copies + reduction"}
        for k in ["sym-race", "sym-atomic", "sym-private"]:
            pts = sorted([(r["threads"], r["median"]) for r in sym if r["kernel"] == k])
            ax.plot([p[0] for p in pts], [p[1] for p in pts], marker="o", ms=5, lw=2, color=kc[k], label=kl[k])
        seqr = [r for r in out["sym"] if r["kernel"] == "sym-seq"]
        if seqr:
            ax.axhline(seqr[0]["median"], color=C["ideal"], ls="--", lw=1, label="Sequential symmetric")
        full = [r for r in out["sym"] if r["kernel"] == "full" and r["version"] == "scalar"]
        if full:
            ax.axhline(full[0]["median"], color=C["scalar"], ls=":", lw=1.5, label="Scalar full summation")
        ps = sorted({r["threads"] for r in sym})
        ax.set_xscale("log", base=2); ax.set_xticks(ps); ax.set_xticklabels([str(p) for p in ps])
        ax.set_yscale("log")
        style(ax, "Newton's third law kernels, N = 2048, 10 steps", "Threads p", "Median run time, s (log scale)")
        ax.legend(frameon=False, fontsize=7)
        fig.tight_layout(); fig.savefig(os.path.join(d, "fig_sym.png")); plt.close(fig)


def main():
    for d in sorted(glob.glob(os.path.join(ROOT, "results", "*"))):
        if os.path.exists(os.path.join(d, "bench.csv")):
            o = summarize_host(d)
            print("summarized", d, "-", o["machine"].get("cpu"))


if __name__ == "__main__":
    main()
