"""Benchmark all versions on this machine (run after build.py).

usage: python tools/run_bench.py [--reps 5] [--quick]

Method (Stage 1 / Stage 2 plan):
- one warm-up run per configuration (not recorded), then --reps measured runs;
- in each repetition round, the configurations run in a new random order,
  so slow drifts (heat, background load) do not favour one version;
- the timer covers the initial force evaluation and all time steps, and not
  data generation or file output; force and update phases are also timed;
- the median and the min-max range are reported (summarize.py).
Writes results/<host>/bench.csv and results/<host>/machine.json
"""
import csv
import json
import os
import platform
import random
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
BUILD = os.environ.get("NBODY_BUILD") or os.path.join(ROOT, "build")
sys.path.insert(0, HERE)
import machine_info  # noqa: E402

STEPS = 100


def exe(name):
    return os.path.join(BUILD, f"nbody_{name}.exe" if os.name == "nt" else f"nbody_{name}")


def configs(quick=False, max_threads=16, physical=None, perf_cores=None):
    sizes = [512, 1024, 1027, 2048, 4096, 8192]
    threads = {t for t in (1, 2, 4, 8, 16, 32) if t <= max_threads}
    threads |= {max_threads}              # always test "all logical CPUs"
    if physical:
        threads |= {physical}             # and "one thread per physical core"
    if perf_cores:
        threads |= {perf_cores}           # hybrid CPUs: "one thread per performance core"
    threads = sorted(threads)
    if quick:
        sizes, threads = [512, 1024], [1, 2]
    cfg = []
    # A) one thread: scalar vs auto vs simd, every size (size scaling)
    for n in sizes:
        for v in ["scalar", "auto", "simd"]:
            cfg.append(dict(experiment="single", version=v, kernel="full", n=n, threads=1, steps=STEPS))
    # B) threads: omp (no SIMD) and omp_simd, strong scaling for several sizes
    for n in ([1024, 4096, 8192] if not quick else [1024]):
        for v in ["omp", "omp_simd"]:
            for t in threads:
                cfg.append(dict(experiment="threads", version=v, kernel="full", n=n, threads=t, steps=STEPS))
    for n in ([512, 2048] if not quick else []):
        for t in threads:
            cfg.append(dict(experiment="threads", version="omp_simd", kernel="full", n=n, threads=t, steps=STEPS))
    # C) Newton's-third-law kernels (race / atomic / private), fewer steps
    for k in ["sym-seq", "sym-race", "sym-atomic", "sym-private"]:
        for t in ([1] if k == "sym-seq" else threads):
            cfg.append(dict(experiment="sym", version="omp", kernel=k, n=2048, threads=t, steps=10))
    cfg.append(dict(experiment="sym", version="omp", kernel="full", n=2048, threads=1, steps=10))
    cfg.append(dict(experiment="sym", version="scalar", kernel="full", n=2048, threads=1, steps=10))
    return cfg


def run_one(c):
    env = dict(os.environ)
    env["OMP_NUM_THREADS"] = str(c["threads"])
    if sys.platform == "darwin":
        # macOS has no thread-affinity API; libgomp would only print a warning
        env.pop("OMP_PROC_BIND", None)
        env.pop("OMP_PLACES", None)
        env["OMP_PROC_BIND"] = "unsupported"
        env["OMP_PLACES"] = "unsupported"
        run_env = {k: v for k, v in env.items() if k not in ("OMP_PROC_BIND", "OMP_PLACES")}
    else:
        env.setdefault("OMP_PROC_BIND", "close")
        env.setdefault("OMP_PLACES", "cores" if c["threads"] <= (os.cpu_count() or 1) // 2 else "threads")
        run_env = env
    args = [exe(c["version"]), "--n", str(c["n"]), "--steps", str(c["steps"]), "--kernel", c["kernel"]]
    r = subprocess.run(args, capture_output=True, text=True, env=run_env)
    if r.returncode != 0:
        raise RuntimeError(f"{c}: {r.stderr}")
    return json.loads(r.stdout.strip().splitlines()[-1]), env["OMP_PROC_BIND"], env["OMP_PLACES"]


def main():
    reps = 5
    if "--reps" in sys.argv:
        reps = int(sys.argv[sys.argv.index("--reps") + 1])
    quick = "--quick" in sys.argv
    info = machine_info.collect(BUILD)
    max_t = int(info.get("logical_cpus") or os.cpu_count() or 16)
    res = os.path.join(ROOT, "results", os.environ.get("NBODY_HOST", platform.node()))
    os.makedirs(res, exist_ok=True)
    with open(os.path.join(res, "machine.json"), "w") as f:
        json.dump(info, f, indent=1)
    print(json.dumps(info, indent=1))

    cfg = configs(quick, max_t, int(info.get("physical_cores") or 0) or None,
                   int(info.get("cores_performance") or 0) or None)
    print(f"{len(cfg)} configurations x ({reps} runs + 1 warm-up)")
    t_start = time.time()
    for c in cfg:                      # warm-up round
        run_one(c)
    rows = []
    rng = random.Random(2026)
    path = os.path.join(res, "bench.csv")
    fields = ["experiment", "version", "kernel", "n", "threads", "steps", "rep",
              "t_total", "t_force", "t_update", "interactions", "checksum", "omp_proc_bind", "omp_places"]
    with open(path, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=fields)
        w.writeheader()
        for rep in range(1, reps + 1):
            order = cfg[:]
            rng.shuffle(order)
            for c in order:
                out, bind, places = run_one(c)
                row = {**c, "rep": rep, "t_total": out["t_total"], "t_force": out["t_force"],
                       "t_update": out["t_update"], "interactions": out["interactions"],
                       "checksum": out["checksum"], "omp_proc_bind": bind, "omp_places": places}
                w.writerow(row)
                f.flush()
                rows.append(row)
            print(f"round {rep}/{reps} done, {time.time() - t_start:.0f} s so far")
    print("saved", path)


if __name__ == "__main__":
    main()
