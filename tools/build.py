"""Build all versions of the N-body program.

usage: python tools/build.py [path-to-g++]

Every version is built from the same source (src/nbody.cpp). Only the
vectorization and threading flags change. The common flags are the same for all
versions, so the arithmetic is the same:
  -O3                     optimize
  -march=x86-64-v3        AVX2 + FMA target (runs on Intel and AMD CPUs from ~2015)
  -ffp-contract=off       no automatic fused multiply-add (same rounding in all versions)
  -fno-math-errno         sqrt does not need to set errno (allows a vector sqrt)
  -static                 one .exe without extra DLLs (easy to run on other PCs)
The compiler's vectorization report for every version is saved in build/reports/.
"""
import os
import platform
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
SRC = os.path.join(ROOT, "src", "nbody.cpp")
OUT = os.environ.get("NBODY_BUILD") or os.path.join(ROOT, "build")
REP = os.path.join(OUT, "reports")

IS_X86 = platform.machine().lower() in ("x86_64", "amd64")
if IS_X86:
    # x86-64: AVX2 + FMA target, static link (runs on any 64-bit Windows PC with AVX2)
    ARCH = ["-march=x86-64-v3"]
    STATIC = ["-static"]
else:
    # Arm (e.g. Apple silicon): tune for the CPU that builds the program (NEON, 128-bit);
    # macOS cannot link fully static executables
    ARCH = ["-mcpu=native"]
    STATIC = []
COMMON = ["-O3", *ARCH, "-ffp-contract=off", "-fno-math-errno", "-std=c++17", *STATIC]
EXT = ".exe" if os.name == "nt" else ""
NOVEC = ["-fno-tree-vectorize", "-fno-tree-slp-vectorize"]

VERSIONS = {
    #  name        extra flags
    "scalar":   NOVEC + ['-DNB_VARIANT="scalar"'],
    "auto":     ['-DNB_VARIANT="auto"'],
    "simd":     ["-fopenmp-simd", "-DNB_SIMD", '-DNB_VARIANT="simd"'],
    "omp":      ["-fopenmp", "-DNB_THREADS", '-DNB_VARIANT="omp"'] + NOVEC,
    "omp_simd": ["-fopenmp", "-DNB_THREADS", "-DNB_SIMD", '-DNB_VARIANT="omp_simd"'],
}


def main():
    cxx = sys.argv[1] if len(sys.argv) > 1 else "g++"
    os.makedirs(REP, exist_ok=True)
    ver = subprocess.run([cxx, "--version"], capture_output=True, text=True).stdout.splitlines()[0]
    print("compiler:", ver)
    with open(os.path.join(OUT, "compiler.txt"), "w") as f:
        f.write(ver + "\n")
        f.write("common flags: " + " ".join(COMMON) + "\n")
        for name, extra in VERSIONS.items():
            f.write(f"{name}: {' '.join(extra)}\n")
    for name, extra in VERSIONS.items():
        exe = os.path.join(OUT, f"nbody_{name}{EXT}")
        rep = os.path.join(REP, f"vec_{name}.txt")
        cmd = [cxx, *COMMON, *extra, f"-fopt-info-vec-all={rep}", SRC, "-o", exe]
        print("building", name)
        r = subprocess.run(cmd, capture_output=True, text=True)
        if r.returncode != 0:
            print(r.stdout, r.stderr)
            sys.exit(r.returncode)
        # assembly of the same build, for checking packed (vector) instructions
        asm = os.path.join(REP, f"nbody_{name}.s")
        subprocess.run([cxx, *COMMON, *extra, "-S", SRC, "-o", asm], check=True)
    print("done:", OUT)


if __name__ == "__main__":
    main()
