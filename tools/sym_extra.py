"""Control run for the symmetric (Newton's third law) kernels at a slightly different N.

usage: python tools/sym_extra.py [--n 2056] [--reps 5]
On the Apple M3 Pro the private-copy kernel was unstable at N = 2048 (see the paper, Section 4.8):
every array is exactly 16 KiB, so the arrays can compete for the same cache sets. N = 2056 has
the same work but different array offsets. Writes results/<host>/sym_n<N>.json (median, min, max).
"""
import json
import os
import platform
import random
import statistics as st
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import machine_info  # noqa: E402
import run_bench  # noqa: E402


def main():
    n = int(sys.argv[sys.argv.index("--n") + 1]) if "--n" in sys.argv else 2056
    reps = int(sys.argv[sys.argv.index("--reps") + 1]) if "--reps" in sys.argv else 5
    info = machine_info.collect(run_bench.BUILD)
    max_t = int(info.get("logical_cpus") or 16)
    cfgs = [c for c in run_bench.configs(False, max_t, int(info.get("physical_cores") or 0) or None,
                                         int(info.get("cores_performance") or 0) or None)
            if c["experiment"] == "sym"]
    for c in cfgs:
        c["n"] = n
    for c in cfgs:                         # warm-up
        run_bench.run_one(c)
    rng = random.Random(2026)
    times = {}
    for _ in range(reps):
        order = cfgs[:]
        rng.shuffle(order)
        for c in order:
            out, _, _ = run_bench.run_one(c)
            times.setdefault((c["kernel"], c["version"], c["threads"]), []).append(out["t_total"])
    rows = [{"kernel": k, "version": v, "threads": p, "n": n, "steps": 10, "median": st.median(t),
             "min": min(t), "max": max(t), "runs": len(t)} for (k, v, p), t in sorted(times.items())]
    res = os.path.join(ROOT, "results", os.environ.get("NBODY_HOST", platform.node()))
    path = os.path.join(res, f"sym_n{n}.json")
    json.dump(rows, open(path, "w"), indent=1)
    print("saved", path)
    for r in rows:
        print(f"{r['kernel']:12s} {r['version']:7s} p={r['threads']:2d} median={r['median']:.3f} "
              f"[{r['min']:.3f}-{r['max']:.3f}]")


if __name__ == "__main__":
    main()
