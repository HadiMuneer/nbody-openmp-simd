# Parallel N-Body Gravitational Simulation Using OpenMP

ARTI 503 Parallel Architecture and Programming, Term 1 2026-2027, Group 5 (AI1-5).
College of Computer Science and Information Technology, Imam Abdulrahman Bin Faisal University.

A 3D gravity N-body simulation in C++ (direct summation, Plummer softening, velocity Verlet).
The same source file is built in five versions so that we can measure the effect of
SIMD vectorization and OpenMP threads separately.

| Build | What it does |
|---|---|
| `nbody_scalar` | Reference. One thread, compiler vectorization turned off. |
| `nbody_auto` | One thread, normal optimized build; the compiler decides about vectorization. |
| `nbody_simd` | One thread, `#pragma omp simd reduction(+:sx,sy,sz)` on the inner (source) loop. |
| `nbody_omp` | OpenMP threads over the target bodies, inner loop scalar. Also has the race-condition kernels. |
| `nbody_omp_simd` | OpenMP threads over the target bodies + SIMD inner loop. |

## Requirements

- A 64-bit GCC with OpenMP (we used WinLibs GCC 16.2, MinGW-w64 UCRT, on Windows 11).
- Python 3.9+ with matplotlib (only for figures).
- An x86-64 CPU with AVX2 and FMA (Intel Haswell / AMD Zen or newer).

## Run everything

```
python tools/build.py  C:\path\to\mingw64\bin\g++.exe   # build all versions + vectorization reports
python tools/check.py                                     # correctness checks
python tools/run_bench.py                                 # benchmarks (about 1-2 hours)
python tools/summarize.py                                 # tables (summary.json) and figures
```

Results are saved in `results/<computer name>/`.

## Run on a second computer without a compiler

The files in `build/` are static `.exe` files, so they run on any 64-bit Windows PC with an
AVX2 CPU. Copy the whole folder, install Python, then run:

```
python tools/check.py
python tools/run_bench.py
```

and send back the folder `results/<computer name>/`.

## Program options

```
nbody_<version>.exe --n 4096 --steps 100 --dt 0.001 --eps 0.01 --seed 20261018
                    --threads 8 --kernel full|sym-seq|sym-race|sym-atomic|sym-private
                    --out state.bin --energy
```

Each run prints one JSON line with the total time, the force-phase time, the update-phase
time and a checksum.

## Note

`sym-race` is wrong on purpose (data race). It is only used to show the race condition.

## Second computer: Apple silicon (Arm64) Mac

The `.exe` files are for x86-64 Windows only. On a Mac with Apple silicon, build the same source with
Homebrew GCC (`brew install gcc`) into a separate build folder and name the results folder:

```
export NBODY_BUILD=$PWD/build_apple_m3 NBODY_HOST=apple_m3_pro
python3 tools/build.py g++-16        # uses -mcpu=native (NEON) and no -static on non-x86 CPUs
python3 tools/check.py
python3 tools/run_bench.py           # about 10 minutes; macOS has no thread pinning
python3 tools/sym_extra.py --n 2056 --reps 7   # control run for the symmetric kernels
python3 tools/summarize.py
```

`NBODY_BUILD` (build folder) and `NBODY_HOST` (name of `results/<name>/`) are optional on every platform.
