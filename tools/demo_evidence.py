"""Short live runs for evidence screenshots.
usage: python tools/demo_evidence.py check|bench"""
import datetime
import json
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
from check import compare, exe  # noqa: E402

TMP = os.path.join(ROOT, "build", "tmp")
os.makedirs(TMP, exist_ok=True)


def run(v, args, threads=None):
    env = dict(os.environ)
    if threads:
        env["OMP_NUM_THREADS"] = str(threads)
    r = subprocess.run([exe(v), *map(str, args)], capture_output=True, text=True, env=env, check=True)
    return json.loads(r.stdout.strip().splitlines()[-1])


def header(title):
    cpu = subprocess.run(["powershell", "-NoProfile", "-Command", "(Get-CimInstance Win32_Processor).Name"],
                         capture_output=True, text=True).stdout.strip()
    print("=" * 78)
    print(f" ARTI 503 - Project Stage 3 - Group 5 (9MA1G5) - {title}")
    print(f" Date and time : {datetime.datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print(f" CPU           : {cpu}  ({os.cpu_count()} logical processors)")
    print(f" Compiler      : {open(os.path.join(ROOT, 'build', 'compiler.txt')).readline().strip()}")
    print("=" * 78)


def check():
    header("CORRECTNESS CHECK")
    n, steps = 1027, 10
    ref = os.path.join(TMP, "ev_ref.bin")
    run("scalar", ["--n", n, "--steps", steps, "--out", ref])
    print(f"\n 1) Every version vs scalar reference (N = {n}, {steps} steps), tolerance 1e-10 + 1e-8|ref|")
    print(f"    {'version':10s} {'threads':>7s} {'max rel. difference':>20s} {'outside tol.':>13s}  result")
    for v, th in [("auto", 1), ("simd", 1), ("omp", 8), ("omp_simd", 8), ("omp_simd", 16)]:
        p = os.path.join(TMP, f"ev_{v}_{th}.bin")
        run(v, ["--n", n, "--steps", steps, "--out", p], threads=th)
        c = compare(p, ref)
        ok = "PASS" if c["outside_tol"] == 0 else "FAIL"
        print(f"    {v:10s} {th:7d} {c['max_rel_err']:20.2e} {c['outside_tol']:13d}  {ok}")
    r = run("simd", ["--n", 1024, "--steps", 100, "--energy"])
    print(f"\n 2) Energy change over 100 steps: {abs(r['e1'] - r['e0']) / abs(r['e0']):.2e} (relative)")
    n = 2048
    ref = os.path.join(TMP, "ev_symref.bin")
    run("scalar", ["--n", n, "--steps", 0, "--out", ref])
    print(f"\n 3) Race-condition test, Newton's 3rd law kernel (N = {n}, accelerations)")
    print(f"    {'kernel':12s} {'threads':>7s} {'values outside tolerance':>26s}  result")
    for k, th in [("sym-race", 1), ("sym-race", 8), ("sym-atomic", 8), ("sym-private", 8)]:
        p = os.path.join(TMP, f"ev_{k}_{th}.bin")
        run("omp", ["--n", n, "--steps", 0, "--kernel", k, "--out", p], threads=th)
        c = compare(p, ref, range(6, 9))
        ok = "PASS" if c["outside_tol"] == 0 else "WRONG (race condition)"
        print(f"    {k:12s} {th:7d} {c['outside_tol']:>13d} of {c['values']:<10d}  {ok}")
    print("\n Done.")


def bench():
    header("BENCHMARK (live run)")
    n, steps = 4096, 100
    print(f"\n N = {n} bodies, {steps} steps, one run each (the paper uses the median of 5 runs)\n")
    print(f"    {'version':22s} {'threads':>7s} {'time (s)':>10s} {'speed-up vs scalar':>20s}")
    base = None
    for v, th, label in [("scalar", 1, "scalar"), ("auto", 1, "auto-vectorized"), ("simd", 1, "OpenMP SIMD"),
                         ("omp", 8, "threads only"), ("omp_simd", 8, "threads + SIMD"),
                         ("omp_simd", 16, "threads + SIMD")]:
        r = run(v, ["--n", n, "--steps", steps], threads=th)
        t = r["t_total"]
        base = base or t
        print(f"    {label:22s} {th:7d} {t:10.3f} {base / t:19.2f}x")
    print("\n Done.")


if __name__ == "__main__":
    {"check": check, "bench": bench}[sys.argv[1]]()
