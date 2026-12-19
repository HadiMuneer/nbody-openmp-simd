"""Correctness checks for all versions (run after build.py).

usage: python tools/check.py [--quick]

1. Accelerations (steps = 0) and short runs (10 and 100 steps) of every version are
   compared with the scalar reference, component by component, with the tolerance
   |v - ref| <= 1e-10 + 1e-8 |ref|  (Stage 1 plan).
2. Thread versions are checked with 1, 2, 4, 8 and 16 threads.
3. Energy and momentum are checked for a 100-step run.
4. Time-step convergence: the same physical time with dt, dt/2, dt/4 is compared
   with a dt/16 reference. For a second-order method the error should fall ~4x
   each time dt is halved.
5. Race-condition kernels (Newton's third law) are compared with the reference.
Writes results/<host>/correctness.json
"""
import json
import os
import platform
import struct
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
BUILD = os.environ.get("NBODY_BUILD") or os.path.join(ROOT, "build")
TMP = os.path.join(BUILD, "tmp")
ATOL, RTOL = 1e-10, 1e-8


def exe(name):
    return os.path.join(BUILD, f"nbody_{name}.exe" if os.name == "nt" else f"nbody_{name}")


def run(name, args, threads=None):
    env = dict(os.environ)
    if threads:
        env["OMP_NUM_THREADS"] = str(threads)
    r = subprocess.run([exe(name), *map(str, args)], capture_output=True, text=True, env=env)
    if r.returncode != 0:
        raise RuntimeError(r.stderr)
    return json.loads(r.stdout.strip().splitlines()[-1])


def read_state(path):
    with open(path, "rb") as f:
        n = struct.unpack("i", f.read(4))[0]
        arrs = [struct.unpack(f"{n}d", f.read(8 * n)) for _ in range(9)]
    return n, arrs   # x y z vx vy vz ax ay az


def compare(path_a, path_ref, which=range(9)):
    _, a = read_state(path_a)
    _, r = read_state(path_ref)
    max_abs = max_rel = 0.0
    fails = 0
    count = 0
    for k in which:
        for u, v in zip(a[k], r[k]):
            d = abs(u - v)
            count += 1
            max_abs = max(max_abs, d)
            if v != 0:
                max_rel = max(max_rel, d / abs(v))
            if d > ATOL + RTOL * abs(v):
                fails += 1
    return {"max_abs_err": max_abs, "max_rel_err": max_rel, "values": count, "outside_tol": fails}


def main():
    quick = "--quick" in sys.argv
    os.makedirs(TMP, exist_ok=True)
    out = {"tolerance": f"|v-ref| <= {ATOL} + {RTOL}|ref|", "agreement": [], "threads": [],
           "energy": [], "convergence": [], "sym_kernels": []}

    # ---- 1) versions vs scalar
    cases = [(1024, 0), (1027, 0), (4096, 0), (1024, 10), (1027, 100), (4096, 100)]
    if quick:
        cases = [(1027, 0), (1027, 10)]
    for n, steps in cases:
        ref = os.path.join(TMP, f"ref_{n}_{steps}.bin")
        run("scalar", ["--n", n, "--steps", steps, "--out", ref])
        for v, th in [("auto", None), ("simd", None), ("omp", 8), ("omp_simd", 8)]:
            p = os.path.join(TMP, f"{v}_{n}_{steps}.bin")
            run(v, ["--n", n, "--steps", steps, "--out", p], threads=th)
            which = range(6, 9) if steps == 0 else range(9)
            c = compare(p, ref, which)
            c.update(version=v, n=n, steps=steps, threads=th or 1,
                     compared="accelerations" if steps == 0 else "positions, velocities, accelerations")
            out["agreement"].append(c)
            print(f"{v:9s} n={n:5d} steps={steps:3d} max_abs={c['max_abs_err']:.2e} "
                  f"max_rel={c['max_rel_err']:.2e} outside_tol={c['outside_tol']}")

    # ---- 2) thread counts
    n, steps = 2048, 10
    ref = os.path.join(TMP, f"ref_{n}_{steps}.bin")
    run("scalar", ["--n", n, "--steps", steps, "--out", ref])
    for v in ["omp", "omp_simd"]:
        for th in [1, 2, 4, 8, 16]:
            p = os.path.join(TMP, f"{v}_t{th}.bin")
            run(v, ["--n", n, "--steps", steps, "--out", p], threads=th)
            c = compare(p, ref)
            c.update(version=v, n=n, steps=steps, threads=th)
            out["threads"].append(c)
            print(f"{v:9s} threads={th:2d} max_rel={c['max_rel_err']:.2e} outside_tol={c['outside_tol']}")

    # ---- 3) energy / momentum
    for v, th in [("scalar", None), ("simd", None), ("omp_simd", 8)]:
        r = run(v, ["--n", 1024, "--steps", 100, "--energy"], threads=th)
        drift = abs(r["e1"] - r["e0"]) / abs(r["e0"])
        dp = max(abs(a - b) for a, b in zip(r["p1"], r["p0"]))
        out["energy"].append({"version": v, "n": 1024, "steps": 100, "e0": r["e0"], "e1": r["e1"],
                              "rel_energy_change": drift, "max_momentum_change": dp})
        print(f"{v:9s} energy change={drift:.3e} momentum change={dp:.3e}")

    # ---- 4) dt convergence (same physical time T = 0.1)
    n, T = 256, 0.1
    ref = os.path.join(TMP, "conv_ref.bin")
    run("scalar", ["--n", n, "--steps", 1600, "--dt", T / 1600, "--out", ref])
    prev = None
    for steps in [100, 200, 400]:
        p = os.path.join(TMP, f"conv_{steps}.bin")
        run("simd", ["--n", n, "--steps", steps, "--dt", T / steps, "--out", p])
        c = compare(p, ref, range(0, 3))
        ratio = prev / c["max_abs_err"] if prev else None
        out["convergence"].append({"dt": T / steps, "steps": steps, "max_pos_err": c["max_abs_err"],
                                   "ratio_vs_previous": ratio})
        print(f"dt={T/steps:.2e} pos err={c['max_abs_err']:.3e} ratio={ratio}")
        prev = c["max_abs_err"]

    # ---- 5) symmetric (Newton's third law) kernels and the race condition
    n = 2048
    ref = os.path.join(TMP, "symref.bin")
    run("scalar", ["--n", n, "--steps", 0, "--out", ref])
    for k in ["sym-seq", "sym-race", "sym-atomic", "sym-private"]:
        for th in ([1] if k == "sym-seq" else [1, 2, 4, 8, 16]):
            for rep in range(3 if k == "sym-race" else 1):
                p = os.path.join(TMP, f"{k}_{th}_{rep}.bin")
                run("omp", ["--n", n, "--steps", 0, "--kernel", k, "--out", p], threads=th)
                c = compare(p, ref, range(6, 9))
                c.update(kernel=k, n=n, threads=th, repeat=rep + 1)
                out["sym_kernels"].append(c)
                print(f"{k:11s} t={th:2d} rep={rep+1} max_rel={c['max_rel_err']:.2e} "
                      f"outside_tol={c['outside_tol']}/{c['values']}")

    res = os.path.join(ROOT, "results", os.environ.get("NBODY_HOST", platform.node()))
    os.makedirs(res, exist_ok=True)
    with open(os.path.join(res, "correctness.json"), "w") as f:
        json.dump(out, f, indent=1)
    print("saved", os.path.join(res, "correctness.json"))


if __name__ == "__main__":
    main()
