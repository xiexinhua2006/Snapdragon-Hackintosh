# NativeMetal measurements on Yoga Slim 7x

[measured] Baseline plugin 3598990 and candidate d96e764. Same M152 test kernel throughout. Both default bundles have Photos XR disabled. No other local plugin changes included. AC power, 90 Hz, 2944 × 1840 pixels at 2×. No external display. Each group ran after login and five minutes of stabilization. CPU runs precede the five GPU suites. All GPU suites use the same quit procedure in the desktop session. Yoga eaa3489 has identical stage 4 and benchmark sources. The two later kernel changes on main were not present in this control kernel.

- [Per-round numeric records](metrics.csv), [comparison and motion checks](summary.md), [separate dispatch profile and default pixels](supplement.md), [scope and hashes](README.txt)
- [Prior PM4 section outcomes](pm4.csv) are the previous host control fixtures on the unchanged PM4 emitter. The same 18 sections fail before and after.
- Normal Geekbench online runs. Only score fields are included. There were no usable public result links.
- Five samples per metric per group. These are sequential groups on one device, without randomization. Small deltas may reflect run-to-run variation. A single comparison cannot establish a thermal cause.

## Synchronous submission findings

[measured] The earlier PR version increased the inline size of each resource lease set from 64 to 6,208 bytes. The fix takes the inline structure down to 72 bytes, keeps the full 256-slot lookup and avoids reserving the next operation vector until it is actually used. The original per-batch allocation cost was reproducible without a GPU.

[Same-session crossover and three-build comparison](crossover.md) · [Exploratory build isolation and allocation checks](isolation.md)

The five suite medians for 100 submissions are slower for the PR, while both 25-round follow-ups are faster. The crossover uses a separate process per observation with the same desktop, a balanced order and output verification. All four paired-difference intervals span zero. The data support removal of the large recurring allocation penalty, but do not establish a speedup in every workload or rule out smaller regressions. Full microbenchmark and steady timing-probe sessions are reported separately.

## Median (min–max)

| Metric | main | PR | Change |
|---|---:|---:|---:|
| GB7 CPU single | 2224 (2180–2228) | 2227 (2182–2230) | +0.13% |
| GB7 CPU multi | 15844 (15188–16036) | 15883 (15642–15944) | +0.25% |
| GB7 Metal | 20647 (20462–20728) | 20740 (20721–20830) | +0.45% |
| GB7 OpenCL | 15661 (15560–15792) | 15554 (15352–15717) | -0.68% |
| Safari average FPS | 90.010 (90.004–90.013) | 90.022 (90.000–90.031) | +0.01% |
| Safari 1% low FPS | 87.944 (86.006–88.182) | 87.230 (83.980–88.761) | -0.81% |
| Safari frames over 16 ms (%) | 0.000 (0.000–0.000) | 0.000 (0.000–0.074) | 0% |
| BW_VEC4 DCVS (GB/s) | 67.670 (67.520–68.490) | 67.800 (67.700–68.470) | +0.19% |
| BW_SCALAR DCVS (GB/s) | 64.870 (62.020–67.930) | 62.830 (62.450–66.390) | -3.14% |
| ALU_FP32 DCVS (TFLOPS) | 1.896 (1.896–1.896) | 1.896 (1.896–1.896) | +0.00% |
| ALU_FP16 DCVS (TFLOPS) | 3.751 (3.750–3.751) | 3.751 (3.751–3.751) | +0.00% |
| SGEMM_1024 DCVS (GFLOPS) | 97.330 (97.320–97.330) | 97.330 (97.320–97.340) | +0.00% |
| DISPATCH_RAW_500 DCVS (ms) | 0.920 (0.920–0.930) | 0.920 (0.900–1.040) | +0.00% |
| DISPATCH_INDEP_500 DCVS (ms) | 0.980 (0.940–1.000) | 0.960 (0.950–1.120) | -2.04% |
| SUBMIT_SYNC_100 DCVS (ms) | 2.290 (2.240–2.730) | 2.730 (2.390–2.790) | +19.21% |
| BLUR3K_6PASS DCVS (ms) | 1.160 (1.140–1.170) | 1.170 (1.140–1.180) | +0.86% |
| BW_VEC4 OPP11 (GB/s) | 67.660 (67.260–68.390) | 67.790 (67.710–68.460) | +0.19% |
| BW_SCALAR OPP11 (GB/s) | 66.950 (65.930–67.750) | 66.540 (66.460–68.180) | -0.61% |
| ALU_FP32 OPP11 (TFLOPS) | 1.896 (1.895–1.896) | 1.896 (1.895–1.896) | +0.00% |
| ALU_FP16 OPP11 (TFLOPS) | 3.750 (3.750–3.751) | 3.748 (3.746–3.751) | -0.05% |
| SGEMM_1024 OPP11 (GFLOPS) | 97.340 (97.310–97.340) | 97.340 (97.320–97.340) | +0.00% |
| DISPATCH_RAW_500 OPP11 (ms) | 1.080 (0.980–1.240) | 1.140 (0.940–1.220) | +5.56% |
| DISPATCH_INDEP_500 OPP11 (ms) | 1.190 (0.990–1.360) | 1.350 (1.010–1.370) | +13.45% |
| SUBMIT_SYNC_100 OPP11 (ms) | 2.930 (2.650–3.290) | 3.750 (2.390–4.180) | +27.99% |
| BLUR3K_6PASS OPP11 (ms) | 1.150 (1.150–1.170) | 1.150 (1.140–1.170) | +0.00% |

## Concurrent compute pipeline creation

Run the included parallel_compile.mm in a fresh process per version with its own empty NATIVE_METAL_CACHE_DIR. Each batch uses a distinct library. Eight caller threads start together. Completion includes thread scheduling and Metal pipeline creation up to receipt of all eight results. Source library creation, GPU execution and readback fall outside the timing window. These times do not isolate AIR translation or represent application launch latency. Zero-based round 0 warms the process and is excluded from medians. Each mode validates 1,024 uints per round on the GPU, including warmup.

| 8 requests, ms | main | PR | Change |
|---|---:|---:|---:|
| Sync, distinct | 11.752 (9.662–19.770) | 11.787 (9.989–15.372) | +0.30% |
| Sync, identical | 13.944 (9.485–19.420) | 2.960 (2.836–3.374) | -78.77% |
| Async, distinct | 15.735 (13.525–18.090) | 11.445 (7.898–15.849) | -27.26% |
| Async, identical | 8.277 (7.118–9.260) | 2.819 (2.771–7.975) | -65.94% |

[All main batches](main/parallel_compile.csv) · [All PR batches](pr/parallel_compile.csv). All 24,576 values per build matched. Both builds reported zero GPU resets, no preemption timeout and two live queues at health checks. See [main](main/health.csv) and [PR](pr/health.csv). Observations cover preflight and inter-test checks, including harness retries.

WindowServer on the baseline logged zero frame periods for display objects 1 and 2. The PR also logged zero on those objects. The candidate checks the current internal panel rate when the native period is missing.

## Follow-up after the main comparison

[measured] Short microbenchmarks using the same executable, separate processes and the same system settings. Same order (main then PR), 25 additional rounds per build. Odd rounds start with DCVS, even rounds start with OPP 11. The lock is restored after each fixed-frequency run. These additional samples are collected after the five suites within each login and are excluded from its medians. There was no extra Geekbench upload.

[All timings](followup.csv). Time is the total per batch in ms. Lower is better. RAW and INDEP refer to 500 dispatches in one command buffer. SUBMIT_SYNC measures 100 command buffers submitted separately, each immediately followed by waitUntilCompleted.

| Mode | Test | main, median (range) | PR, median (range) | Change |
|---|---|---:|---:|---:|
| dcvs | DISPATCH_RAW_500 | 1.04 (0.95–1.34) | 1.04 (0.95–1.32) | +0.00% |
| dcvs | DISPATCH_INDEP_500 | 1.17 (0.98–1.39) | 1.06 (0.94–1.43) | -9.40% |
| dcvs | SUBMIT_SYNC_100 | 3.26 (2.29–5.43) | 2.80 (2.29–6.03) | -14.11% |
| opp11 | DISPATCH_RAW_500 | 1.04 (0.90–1.33) | 1.03 (0.90–1.32) | -0.96% |
| opp11 | DISPATCH_INDEP_500 | 1.15 (0.95–1.47) | 1.13 (0.92–1.51) | -1.74% |
| opp11 | SUBMIT_SYNC_100 | 3.17 (2.20–4.22) | 2.80 (2.22–4.74) | -11.67% |
