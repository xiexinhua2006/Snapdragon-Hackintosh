# Same-desktop crossover test

[measured] This follow-up was specified after the five main benchmark rounds and the 25 microbenchmark repeats disagreed about synchronous submission. Both control and release binaries were compared on the same desktop running the fixed WindowServer plugin. Each process loads exactly one signed plugin using its device factory. The executable, OS, kernel, power source and display stay the same. No change to GPU synchronization or application preferences.

In each of four experiments, 96 pairs of independent processes were launched. In each block of four pairs, two start with main and two with the PR, shuffled with a fixed Python Random seed (810155) continuing across experiments. Each of the 192 observations per experiment is included. Runs are ordered as listed. The OPP request is checked immediately before and after each process and restored to automatic after every block. No claim of continuous frequency residency.

- Full microbenchmark. Same GPU workloads as gpu_microbench.mm, with OpenCL enumeration omitted and an isolated Metal device. The shared buffer is initialized before timing. After measuring 500 dependent dispatches and 100 separately committed command buffers, all 64 lanes are checked for exactly 600 increments. Each process contributes its one 100-submit batch. See [per-process times](crossover.csv).
- Instrumented loop. Each process runs 23 batches of 100 synchronous submissions, checking the completion status for each command buffer and all 64 lanes after each batch. The first three batches are warmups. Each process contributes the median of its 20 measured batches. See [all batch averages](crossover-stages.csv), including warm-ups.

Totals in ms per 100 submissions, median (min–max) across processes. Paired differences are PR minus main within each pair. A positive time difference means slower. The variability interval is a percentile bootstrap of the median paired difference, resampling the 24 balanced blocks with replacement 10,000 times. This is a descriptive sensitivity check, not a guarantee for every application. It does not remove long-term thermal drift.

| Test | Requested OPP | main | PR | Median change | Median paired difference | 95% bootstrap interval, ms | PR faster / tied / slower |
|---|---|---|---|---:|---:|---:|---:|
| full | 0 | 3.410 (2.400–5.530) | 3.525 (2.190–5.550) | +3.37% | +0.0850 | -0.1300 to +0.4500 | 42 / 1 / 53 |
| full | 11 | 3.330 (2.200–5.540) | 3.145 (2.230–5.210) | -5.56% | -0.0500 | -0.1350 to +0.1300 | 52 / 0 / 44 |
| timed | 0 | 2.550 (2.066–3.226) | 2.506 (2.061–3.201) | -1.74% | -0.0080 | -0.0561 to +0.0490 | 49 / 0 / 47 |
| timed | 11 | 2.563 (2.077–3.284) | 2.570 (2.041–3.159) | +0.27% | +0.0031 | -0.0348 to +0.0391 | 47 / 0 / 49 |

## Other metrics

In the timed rows each stage is in ms per 100 submissions. Full rows indicate their own units. Medians of components need not sum to the median total.

| Test | Requested OPP | Stage | main | PR | Change |
|---|---|---|---:|---:|---:|
| full | 0 | RAW 500 ms | 1.080 (0.880–4.050) | 1.085 (0.890–4.630) | +0.46% |
| full | 0 | INDEP 500 ms | 1.200 (0.970–1.710) | 1.190 (0.920–1.690) | -0.83% |
| full | 0 | BW scalar GB/s | 64.510 (61.560–71.490) | 64.655 (61.800–68.670) | +0.22% |
| full | 11 | RAW 500 ms | 1.070 (0.870–2.000) | 1.065 (0.870–1.990) | -0.47% |
| full | 11 | INDEP 500 ms | 1.175 (0.980–1.470) | 1.160 (0.940–2.010) | -1.28% |
| full | 11 | BW scalar GB/s | 68.045 (66.470–78.300) | 67.870 (66.510–76.970) | -0.26% |
| timed | 0 | Make CB | 0.097 (0.090–0.188) | 0.103 (0.091–0.188) | +6.26% |
| timed | 0 | Make encoder | 0.047 (0.046–0.051) | 0.049 (0.048–0.053) | +3.51% |
| timed | 0 | Bind | 0.048 (0.046–0.056) | 0.047 (0.046–0.051) | -1.18% |
| timed | 0 | Dispatch and end | 0.117 (0.109–0.199) | 0.119 (0.112–0.202) | +1.46% |
| timed | 0 | Commit | 1.858 (1.416–2.482) | 1.898 (1.447–2.482) | +2.19% |
| timed | 0 | Wait | 0.241 (0.195–0.382) | 0.266 (0.234–0.352) | +10.73% |
| timed | 11 | Make CB | 0.098 (0.090–0.194) | 0.105 (0.097–0.201) | +7.20% |
| timed | 11 | Make encoder | 0.047 (0.046–0.051) | 0.049 (0.048–0.055) | +3.94% |
| timed | 11 | Bind | 0.048 (0.046–0.057) | 0.047 (0.046–0.055) | -0.61% |
| timed | 11 | Dispatch and end | 0.117 (0.109–0.202) | 0.119 (0.113–0.206) | +1.40% |
| timed | 11 | Commit | 1.940 (1.440–2.526) | 1.913 (1.437–2.390) | -1.38% |
| timed | 11 | Wait | 0.260 (0.195–0.415) | 0.268 (0.234–0.355) | +3.06% |

## Direct control with the old PR

[measured] As a positive control for the previous regression, the instrumented test also ran across all six permutations of main (3598990), old-PR (798c764) and fixed-PR (d96e764) repeated 12 times per frequency policy, for 72 processes per build per mode. Same release executables and same desktop as the paired comparison. One process contributes the median of 20 checked batches after 3 warm-ups, as above. Each row shows median (min–max) across those 72 processes, in microseconds per submit. The components are independent medians. [All timings](three-builds.csv).

| Requested OPP | Build | Make CB | Commit | Wait | Total |
|---|---|---:|---:|---:|---:|
| 0 | main | 0.980 (0.890–1.829) | 19.853 (14.436–24.043) | 2.591 (1.944–3.964) | 25.443 (20.702–31.579) |
| 0 | old-PR | 2.045 (1.915–3.158) | 18.778 (17.131–24.617) | 2.935 (2.442–3.523) | 26.224 (23.771–31.990) |
| 0 | fixed-PR | 1.028 (0.934–1.877) | 20.190 (14.395–23.226) | 2.675 (2.355–3.809) | 25.920 (20.699–31.189) |
| 11 | main | 0.977 (0.896–1.986) | 19.091 (14.878–23.469) | 2.590 (1.969–3.818) | 24.794 (20.610–31.247) |
| 11 | old-PR | 2.070 (1.965–3.270) | 19.658 (17.930–28.292) | 2.953 (2.622–3.501) | 27.731 (24.961–37.792) |
| 11 | fixed-PR | 1.028 (0.942–1.827) | 16.079 (14.309–23.405) | 2.709 (2.336–3.806) | 22.215 (20.811–31.701) |
