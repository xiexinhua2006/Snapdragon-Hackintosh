# NativeMetal synchronous-submit investigation

[measured] Same machine and boot session as the normal suite. These exploratory diagnostics were collected before the formal two-login comparison while the console was locked. One independently loaded and verified Metal plugin per process, using the driver factory on the same accelerator. No WindowServer restart between samples and no screen capture. A mode of 11 denotes a request to lock OPP 11, checked before and after launching each process. It is not a continuous frequency residency measurement.

- main = Yoga 3598990. old-PR = 798c764.
- lease-only = old-PR with a lazily boxed 256-slot recent-lease cache.
- fixed-PR here = incremental build D using the same production source as d96e764. Its executable differs from the clean build used for the final desktop suite and crossover. Also defers reservation for the replacement operation list.
- alternate-rotation = lease-only plus an experimental empty-rotation fast path. This frontend change is excluded from the PR.

## Per-submit timings

Adapted from gpu_microbench.mm. For each process the test runs 23 batches of 100 distinct command buffers with a single 64-lane small_noop dispatch each. Status is checked after each wait. All 64 lanes must contain the expected accumulated increments after each batch. The first three batches warm up. Each interval is the measured batch sum divided by 100. The table shows median (min–max) across process medians of the last 20 batches, in microseconds. The clocks between stages and process-startup conditions differ from the full benchmark. Component medians need not add up to the median of the total.

The first experiment rotates main, old-PR and lease-only through all six permutations four times. The second rotates main, lease-only, fixed-PR and alternate-rotation through four position-balanced orders six times. Each build gets 24 processes per mode per experiment. All recorded batches including warm-ups are in [stages.csv](stages.csv). No individual intervals were selected or discarded based on speed.

| Experiment | Requested OPP | Build | Make CB | Commit | Wait | Total |
|---|---|---|---:|---:|---:|---:|
| iso | 0 | main | 1.000 (0.949–1.089) | 19.979 (14.883–21.450) | 2.506 (2.088–2.940) | 26.088 (20.844–27.784) |
| iso | 0 | old-PR | 2.069 (1.965–3.174) | 22.297 (18.095–24.425) | 2.955 (2.358–3.238) | 29.922 (24.991–31.894) |
| iso | 0 | lease-only | 1.075 (1.005–1.870) | 19.705 (15.043–21.559) | 2.455 (2.360–2.771) | 26.041 (21.115–27.934) |
| iso | 11 | main | 1.010 (0.953–1.140) | 19.986 (14.960–22.184) | 2.345 (2.023–2.992) | 25.698 (21.107–28.374) |
| iso | 11 | old-PR | 2.100 (1.963–2.410) | 23.353 (18.017–24.409) | 2.678 (2.343–3.151) | 30.617 (25.072–31.691) |
| iso | 11 | lease-only | 1.083 (0.985–1.673) | 19.951 (15.675–21.611) | 2.433 (2.335–2.761) | 26.382 (21.990–27.711) |
| options | 0 | main | 1.015 (0.958–1.442) | 20.205 (15.632–21.900) | 2.537 (1.979–2.771) | 26.244 (21.341–28.610) |
| options | 0 | lease-only | 1.069 (1.006–1.324) | 18.338 (15.017–22.435) | 2.510 (2.119–3.437) | 25.509 (20.958–28.868) |
| options | 0 | fixed-PR | 1.087 (1.040–1.855) | 19.025 (14.856–21.192) | 2.422 (2.058–2.961) | 25.558 (20.971–27.354) |
| options | 0 | alternate-rotation | 1.058 (0.986–1.769) | 16.623 (14.719–21.721) | 2.593 (2.071–2.923) | 23.613 (20.257–28.045) |
| options | 11 | main | 1.019 (0.920–1.715) | 19.343 (14.723–22.335) | 2.585 (2.025–2.933) | 25.624 (20.957–29.001) |
| options | 11 | lease-only | 1.060 (1.013–1.720) | 19.061 (15.034–21.551) | 2.452 (2.335–2.850) | 25.319 (20.818–28.615) |
| options | 11 | fixed-PR | 1.087 (1.017–1.804) | 17.509 (15.032–21.623) | 2.439 (2.029–2.983) | 23.714 (20.589–27.625) |
| options | 11 | alternate-rotation | 1.073 (1.007–1.832) | 20.193 (15.597–21.379) | 2.529 (2.064–2.913) | 26.208 (21.480–27.573) |

## Short uninstrumented loop

Separate diagnostic comparison of main and fixed-PR, in alternating ABBA and BAAB orders, 24 processes per build per mode. Runs the same microbenchmark sequence using the test factory and omitting OpenCL device enumeration. The three benchmark loops have no extra timestamps. Unlike the timing probe, they do not verify the per-buffer status and output. The desktop suite with normal device creation is reported separately. The locked-screen runs have substantial variance. Each value is the median (min–max) of totals in ms. See [isolated.csv](isolated.csv).

| Requested OPP | Build | RAW 500 | Independent 500 | Synchronous 100 |
|---|---|---:|---:|---:|
| 0 | main | 3.970 (1.010–4.150) | 1.055 (0.980–5.120) | 2.420 (2.130–6.650) |
| 0 | fixed-PR | 3.690 (1.000–4.430) | 1.055 (0.960–1.940) | 2.615 (2.110–6.690) |
| 11 | main | 3.690 (0.980–4.920) | 1.060 (0.990–1.520) | 2.645 (2.130–7.460) |
| 11 | fixed-PR | 3.955 (1.000–5.010) | 1.030 (0.980–2.010) | 2.625 (2.170–9.270) |

## Allocation check

[measured] Windows x86_64 Rust host mock, release. The production build uses the same data structures, but these are host allocation counts, not on-device memory or cycle measurements. Each steady run uses 10,000 single-dispatch batches, repeated twice after startup. The allocation counts and bytes per batch were identical across the repeats.

| Build | Inline lease set bytes | Allocations per batch | Bytes requested per batch |
|---|---:|---:|---:|
| main | 64 | 8 | 8400 |
| old-PR | 6208 | 8 | 14544 |
| lease-only | 72 | 8 | 8408 |
| fixed-PR | 72 | 7 | 1240 |

The new cache requests one 4 KiB backing allocation on first use and can retain it across clear and reuse. Total requested bytes over a loop are not peak or resident memory.
