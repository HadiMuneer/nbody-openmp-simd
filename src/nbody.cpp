// nbody.cpp - Direct-summation gravitational N-body simulation (ARTI 503, Group 5)
//
// One source file, several builds. The build flags choose the version:
//   scalar  : -DNB_VARIANT="scalar"  + -fno-tree-vectorize -fno-tree-slp-vectorize
//   auto    : -DNB_VARIANT="auto"    (compiler decides, no OpenMP)
//   simd    : -DNB_SIMD              + -fopenmp-simd  (#pragma omp simd on the source loop)
//   omp     : -DNB_THREADS           + -fopenmp       (threads, inner loop scalar)
//   omp_simd: -DNB_THREADS -DNB_SIMD + -fopenmp       (threads + SIMD)
// The omp builds also contain the "symmetric" kernels used for the race-condition
// experiments (Newton's third law, each pair computed once): race / atomic / private.
//
// Model: G = 1, Plummer softening eps, velocity Verlet with one shared time step,
// Structure of Arrays (x, y, z, m, vx, vy, vz, ax, ay, az), double precision.

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <string>
#include <vector>
#ifdef _OPENMP
#include <omp.h>
#endif

#ifndef NB_VARIANT
#define NB_VARIANT "unknown"
#endif

using clk = std::chrono::steady_clock;
static double seconds_since(clk::time_point t0) {
    return std::chrono::duration<double>(clk::now() - t0).count();
}

struct System {
    int n = 0;
    std::vector<double> x, y, z, m, vx, vy, vz, ax, ay, az;
    void resize(int n_) {
        n = n_;
        for (auto* v : {&x, &y, &z, &m, &vx, &vy, &vz, &ax, &ay, &az}) v->assign(n, 0.0);
    }
};

// ---------------------------------------------------------------- input data
// splitmix64: small, portable generator, so every compiler and machine
// produces exactly the same initial state for the same seed.
static uint64_t sm_state;
static inline uint64_t splitmix64() {
    uint64_t z = (sm_state += 0x9E3779B97F4A7C15ULL);
    z = (z ^ (z >> 30)) * 0xBF58476D1CE4E5B9ULL;
    z = (z ^ (z >> 27)) * 0x94D049BB133111EBULL;
    return z ^ (z >> 31);
}
static inline double uniform01() { return (splitmix64() >> 11) * (1.0 / 9007199254740992.0); }

static void init_system(System& s, int n, uint64_t seed) {
    s.resize(n);
    sm_state = seed;
    for (int i = 0; i < n; ++i) {
        s.x[i] = uniform01(); s.y[i] = uniform01(); s.z[i] = uniform01();   // unit cube
        s.vx[i] = 0.1 * (uniform01() - 0.5);                                 // small velocities
        s.vy[i] = 0.1 * (uniform01() - 0.5);
        s.vz[i] = 0.1 * (uniform01() - 0.5);
        s.m[i] = 1.0 / n;                                                    // equal masses, total 1
    }
}

// --------------------------------------------------------------- force kernels
// Full directed summation: each target i adds the pull of ALL sources j.
// j == i gives dx = dy = dz = 0, so its contribution is exactly zero (eps > 0):
// no branch is needed inside the loop.
static void forces_full(System& s, double eps2) {
    const int n = s.n;
    const double* __restrict x = s.x.data();
    const double* __restrict y = s.y.data();
    const double* __restrict z = s.z.data();
    const double* __restrict m = s.m.data();
    double* __restrict ax = s.ax.data();
    double* __restrict ay = s.ay.data();
    double* __restrict az = s.az.data();
#ifdef NB_THREADS
#pragma omp parallel for schedule(static)
#endif
    for (int i = 0; i < n; ++i) {
        const double xi = x[i], yi = y[i], zi = z[i];
        double sx = 0.0, sy = 0.0, sz = 0.0;
#ifdef NB_SIMD
#pragma omp simd reduction(+ : sx, sy, sz)
#endif
        for (int j = 0; j < n; ++j) {
            const double dx = x[j] - xi;
            const double dy = y[j] - yi;
            const double dz = z[j] - zi;
            const double r2 = dx * dx + dy * dy + dz * dz + eps2;
            const double inv = 1.0 / std::sqrt(r2);
            const double scale = m[j] * inv * inv * inv;   // G = 1
            sx += dx * scale;
            sy += dy * scale;
            sz += dz * scale;
        }
        ax[i] = sx; ay[i] = sy; az[i] = sz;
    }
}

#ifdef _OPENMP
// Symmetric ("reduced") kernels: each pair (i, j>i) is computed ONCE and the
// force is added to i and subtracted from j (Newton's third law). Half the
// arithmetic, but the writes to a[j] are shared between threads.
enum class SymMode { Seq, Race, Atomic, Private };

static void forces_sym(System& s, double eps2, SymMode mode) {
    const int n = s.n;
    const double* x = s.x.data(); const double* y = s.y.data();
    const double* z = s.z.data(); const double* m = s.m.data();
    double* ax = s.ax.data(); double* ay = s.ay.data(); double* az = s.az.data();
    std::fill(s.ax.begin(), s.ax.end(), 0.0);
    std::fill(s.ay.begin(), s.ay.end(), 0.0);
    std::fill(s.az.begin(), s.az.end(), 0.0);

    if (mode == SymMode::Seq) {
        for (int i = 0; i < n; ++i)
            for (int j = i + 1; j < n; ++j) {
                double dx = x[j] - x[i], dy = y[j] - y[i], dz = z[j] - z[i];
                double r2 = dx * dx + dy * dy + dz * dz + eps2;
                double inv = 1.0 / std::sqrt(r2), inv3 = inv * inv * inv;
                double fi = m[j] * inv3, fj = m[i] * inv3;
                ax[i] += dx * fi; ay[i] += dy * fi; az[i] += dz * fi;
                ax[j] -= dx * fj; ay[j] -= dy * fj; az[j] -= dz * fj;
            }
        return;
    }
    if (mode == SymMode::Race) {
        // WRONG ON PURPOSE: two threads can update the same a[j] at the same
        // time (load - add - store), so some updates are lost (data race).
#pragma omp parallel for schedule(static, 1)
        for (int i = 0; i < n; ++i)
            for (int j = i + 1; j < n; ++j) {
                double dx = x[j] - x[i], dy = y[j] - y[i], dz = z[j] - z[i];
                double r2 = dx * dx + dy * dy + dz * dz + eps2;
                double inv = 1.0 / std::sqrt(r2), inv3 = inv * inv * inv;
                double fi = m[j] * inv3, fj = m[i] * inv3;
                ax[i] += dx * fi; ay[i] += dy * fi; az[i] += dz * fi;
                ax[j] -= dx * fj; ay[j] -= dy * fj; az[j] -= dz * fj;   // RACE
            }
        return;
    }
    if (mode == SymMode::Atomic) {
        // Correct: every shared update is an atomic read-modify-write.
#pragma omp parallel for schedule(static, 1)
        for (int i = 0; i < n; ++i)
            for (int j = i + 1; j < n; ++j) {
                double dx = x[j] - x[i], dy = y[j] - y[i], dz = z[j] - z[i];
                double r2 = dx * dx + dy * dy + dz * dz + eps2;
                double inv = 1.0 / std::sqrt(r2), inv3 = inv * inv * inv;
                double fi = m[j] * inv3, fj = m[i] * inv3;
#pragma omp atomic
                ax[i] += dx * fi;
#pragma omp atomic
                ay[i] += dy * fi;
#pragma omp atomic
                az[i] += dz * fi;
#pragma omp atomic
                ax[j] -= dx * fj;
#pragma omp atomic
                ay[j] -= dy * fj;
#pragma omp atomic
                az[j] -= dz * fj;
            }
        return;
    }
    // Private: each thread adds into its own copy of the acceleration arrays,
    // then the copies are added together (a hand-written reduction).
    int T = omp_get_max_threads();
    std::vector<double> buf((size_t)T * 3 * n, 0.0);
#pragma omp parallel
    {
        int t = omp_get_thread_num();
        double* bx = buf.data() + (size_t)t * 3 * n;
        double* by = bx + n;
        double* bz = by + n;
#pragma omp for schedule(static, 1)
        for (int i = 0; i < n; ++i)
            for (int j = i + 1; j < n; ++j) {
                double dx = x[j] - x[i], dy = y[j] - y[i], dz = z[j] - z[i];
                double r2 = dx * dx + dy * dy + dz * dz + eps2;
                double inv = 1.0 / std::sqrt(r2), inv3 = inv * inv * inv;
                double fi = m[j] * inv3, fj = m[i] * inv3;
                bx[i] += dx * fi; by[i] += dy * fi; bz[i] += dz * fi;
                bx[j] -= dx * fj; by[j] -= dy * fj; bz[j] -= dz * fj;
            }
        // implicit barrier: all private copies are complete here
#pragma omp for schedule(static)
        for (int k = 0; k < n; ++k) {
            double sx = 0, sy = 0, sz = 0;
            for (int q = 0; q < T; ++q) {
                const double* b = buf.data() + (size_t)q * 3 * n;
                sx += b[k]; sy += b[n + k]; sz += b[2 * n + k];
            }
            ax[k] = sx; ay[k] = sy; az[k] = sz;
        }
    }
}
#endif

// ------------------------------------------------------------- diagnostics
static double total_energy(const System& s, double eps2) {
    double ke = 0.0, pe = 0.0;
    for (int i = 0; i < s.n; ++i)
        ke += 0.5 * s.m[i] * (s.vx[i] * s.vx[i] + s.vy[i] * s.vy[i] + s.vz[i] * s.vz[i]);
    for (int i = 0; i < s.n; ++i)
        for (int j = i + 1; j < s.n; ++j) {
            double dx = s.x[j] - s.x[i], dy = s.y[j] - s.y[i], dz = s.z[j] - s.z[i];
            pe -= s.m[i] * s.m[j] / std::sqrt(dx * dx + dy * dy + dz * dz + eps2);
        }
    return ke + pe;
}
static void momentum(const System& s, double p[3]) {
    p[0] = p[1] = p[2] = 0.0;
    for (int i = 0; i < s.n; ++i) {
        p[0] += s.m[i] * s.vx[i]; p[1] += s.m[i] * s.vy[i]; p[2] += s.m[i] * s.vz[i];
    }
}

static bool write_state(const System& s, const std::string& path) {
    FILE* f = std::fopen(path.c_str(), "wb");
    if (!f) return false;
    int32_t n = s.n;
    std::fwrite(&n, sizeof n, 1, f);
    for (auto* v : {&s.x, &s.y, &s.z, &s.vx, &s.vy, &s.vz, &s.ax, &s.ay, &s.az})
        std::fwrite(v->data(), sizeof(double), s.n, f);
    std::fclose(f);
    return true;
}

// ------------------------------------------------------------------- main
static void usage() {
    std::fprintf(stderr,
        "usage: nbody [--n N] [--steps S] [--dt DT] [--eps EPS] [--seed SEED]\n"
        "             [--threads T] [--kernel full|sym-seq|sym-race|sym-atomic|sym-private]\n"
        "             [--out state.bin] [--energy]\n");
}

int main(int argc, char** argv) {
    int n = 1024, steps = 100, threads = 0;
    double dt = 1e-3, eps = 1e-2;
    uint64_t seed = 20261018ULL;
    std::string kernel = "full", out;
    bool want_energy = false;
    for (int a = 1; a < argc; ++a) {
        std::string k = argv[a];
        auto next = [&]() -> const char* { if (a + 1 >= argc) { usage(); std::exit(2); } return argv[++a]; };
        if (k == "--n") n = std::atoi(next());
        else if (k == "--steps") steps = std::atoi(next());
        else if (k == "--dt") dt = std::atof(next());
        else if (k == "--eps") eps = std::atof(next());
        else if (k == "--seed") seed = std::strtoull(next(), nullptr, 10);
        else if (k == "--threads") threads = std::atoi(next());
        else if (k == "--kernel") kernel = next();
        else if (k == "--out") out = next();
        else if (k == "--energy") want_energy = true;
        else { usage(); return 2; }
    }
#ifdef _OPENMP
    if (threads > 0) omp_set_num_threads(threads);
    int used_threads = omp_get_max_threads();
#else
    int used_threads = 1;
#endif
    const double eps2 = eps * eps;

    System s;
    init_system(s, n, seed);   // data generation is NOT timed

    auto compute_forces = [&](System& sys) {
        if (kernel == "full") { forces_full(sys, eps2); return; }
#ifdef _OPENMP
        if (kernel == "sym-seq")     { forces_sym(sys, eps2, SymMode::Seq); return; }
        if (kernel == "sym-race")    { forces_sym(sys, eps2, SymMode::Race); return; }
        if (kernel == "sym-atomic")  { forces_sym(sys, eps2, SymMode::Atomic); return; }
        if (kernel == "sym-private") { forces_sym(sys, eps2, SymMode::Private); return; }
#endif
        std::fprintf(stderr, "kernel '%s' not available in this build\n", kernel.c_str());
        std::exit(2);
    };

    double e0 = 0.0, p0[3] = {0, 0, 0};
    if (want_energy) { e0 = total_energy(s, eps2); momentum(s, p0); }

    // ---------------- timed region: initial forces + all time steps
    double t_force = 0.0, t_update = 0.0;
    const int nn = n;
    double* x = s.x.data(); double* y = s.y.data(); double* z = s.z.data();
    double* vx = s.vx.data(); double* vy = s.vy.data(); double* vz = s.vz.data();
    double* ax = s.ax.data(); double* ay = s.ay.data(); double* az = s.az.data();
    std::vector<double> oax(n), oay(n), oaz(n);

    auto t_all = clk::now();
    auto t0 = clk::now();
    compute_forces(s);
    t_force += seconds_since(t0);

    for (int step = 0; step < steps; ++step) {
        t0 = clk::now();
        // 1) positions: x += v dt + a dt^2 / 2 ; keep the old accelerations
#ifdef NB_THREADS
#pragma omp parallel for schedule(static)
#endif
        for (int i = 0; i < nn; ++i) {
            x[i] += vx[i] * dt + 0.5 * ax[i] * dt * dt;
            y[i] += vy[i] * dt + 0.5 * ay[i] * dt * dt;
            z[i] += vz[i] * dt + 0.5 * az[i] * dt * dt;
            oax[i] = ax[i]; oay[i] = ay[i]; oaz[i] = az[i];
        }
        t_update += seconds_since(t0);

        // 2) new accelerations from the complete new positions
        t0 = clk::now();
        compute_forces(s);
        t_force += seconds_since(t0);

        // 3) velocities: v += (a_old + a_new) dt / 2
        t0 = clk::now();
#ifdef NB_THREADS
#pragma omp parallel for schedule(static)
#endif
        for (int i = 0; i < nn; ++i) {
            vx[i] += 0.5 * (oax[i] + ax[i]) * dt;
            vy[i] += 0.5 * (oay[i] + ay[i]) * dt;
            vz[i] += 0.5 * (oaz[i] + az[i]) * dt;
        }
        t_update += seconds_since(t0);
    }
    double t_total = seconds_since(t_all);
    // ---------------- end of timed region

    double e1 = 0.0, p1[3] = {0, 0, 0};
    if (want_energy) { e1 = total_energy(s, eps2); momentum(s, p1); }
    if (!out.empty() && !write_state(s, out)) { std::fprintf(stderr, "cannot write %s\n", out.c_str()); return 1; }

    double checksum = 0.0;
    for (int i = 0; i < n; ++i) checksum += x[i] + y[i] + z[i];
    const double force_evals = steps + 1.0;
    const double interactions = force_evals * (double)n * (double)n;

    std::printf("{\"variant\":\"%s\",\"kernel\":\"%s\",\"n\":%d,\"steps\":%d,\"threads\":%d,"
                "\"t_total\":%.6f,\"t_force\":%.6f,\"t_update\":%.6f,"
                "\"interactions\":%.0f,\"checksum\":%.17g",
                NB_VARIANT, kernel.c_str(), n, steps, used_threads,
                t_total, t_force, t_update, interactions, checksum);
    if (want_energy)
        std::printf(",\"e0\":%.17g,\"e1\":%.17g,\"p0\":[%.6e,%.6e,%.6e],\"p1\":[%.6e,%.6e,%.6e]",
                    e0, e1, p0[0], p0[1], p0[2], p1[0], p1[1], p1[2]);
    std::printf("}\n");
    return 0;
}
