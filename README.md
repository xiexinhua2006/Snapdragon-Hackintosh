# NativeMetal measurements on Yoga Slim 7x

[measured] Baseline plugin 3598990 and candidate 798c764. Same M152 test kernel throughout. Both default bundles have Photos XR disabled. No other local plugin changes included. AC power, 90 Hz, 2944 × 1840 pixels at 2×. No external display. Each group ran after login and five minutes of stabilization. CPU runs precede the five GPU suites. An incomplete first baseline suite was excluded and repeated because the Safari harness failed to close the app. The valid CPU, standalone pixel and dispatch samples from before that suite are retained. All complete GPU suites use the same quit procedure in the desktop session.

- [Per-round numeric records](metrics.csv), [comparison and motion checks](summary.md), [separate dispatch profile and default pixels](supplement.md), [scope and hashes](README.txt)
- [PM4 section outcomes](pm4.csv) are separate host fixtures. The same 18 sections fail before and after.
- Normal Geekbench online runs. Only score fields are included. There were no usable public result links.
- Five samples per metric per group. These are sequential groups on one device, without randomization. Small deltas may reflect run-to-run variation. A single comparison cannot establish a thermal cause.

## Median (min–max)

| Metric | main | PR | Change |
|---|---:|---:|---:|
| GB7 CPU single | 2224 (2177–2233) | 2225 (2184–2237) | +0.04% |
| GB7 CPU multi | 15737 (14721–15823) | 15897 (15727–16081) | +1.02% |
| GB7 Metal | 20764 (20745–20807) | 20766 (20744–20799) | +0.01% |
| GB7 OpenCL | 15536 (15510–15620) | 15578 (15474–15858) | +0.27% |
| Safari average FPS | 90.022 (90.000–90.026) | 90.010 (90.000–90.025) | -0.01% |
| Safari 1% low FPS | 87.543 (84.067–89.499) | 86.466 (85.523–88.865) | -1.23% |
| Safari frames over 16 ms (%) | 0.000 (0.000–0.074) | 0.000 (0.000–0.074) | 0% |
| BW_VEC4 DCVS (GB/s) | 68.140 (68.050–81.460) | 68.210 (68.040–68.690) | +0.10% |
| BW_SCALAR DCVS (GB/s) | 64.430 (61.760–67.520) | 66.530 (63.280–66.720) | +3.26% |
| ALU_FP32 DCVS (TFLOPS) | 1.896 (1.895–1.896) | 1.896 (1.895–1.896) | +0.00% |
| ALU_FP16 DCVS (TFLOPS) | 3.751 (3.747–3.751) | 3.750 (3.745–3.751) | -0.03% |
| SGEMM_1024 DCVS (GFLOPS) | 97.330 (97.320–97.340) | 97.320 (97.310–97.320) | -0.01% |
| DISPATCH_RAW_500 DCVS (ms) | 0.930 (0.900–1.040) | 0.980 (0.930–1.110) | +5.38% |
| DISPATCH_INDEP_500 DCVS (ms) | 1.040 (1.020–1.060) | 1.020 (1.000–1.150) | -1.92% |
| SUBMIT_SYNC_100 DCVS (ms) | 2.800 (2.200–2.980) | 3.200 (2.600–4.050) | +14.29% |
| BLUR3K_6PASS DCVS (ms) | 1.150 (1.140–1.160) | 1.170 (1.140–1.180) | +1.74% |
| BW_VEC4 OPP11 (GB/s) | 68.100 (68.030–74.120) | 68.180 (68.090–68.610) | +0.12% |
| BW_SCALAR OPP11 (GB/s) | 68.330 (67.470–75.640) | 67.640 (67.060–68.130) | -1.01% |
| ALU_FP32 OPP11 (TFLOPS) | 1.896 (1.895–1.896) | 1.896 (1.896–1.896) | +0.00% |
| ALU_FP16 OPP11 (TFLOPS) | 3.750 (3.747–3.751) | 3.750 (3.750–3.751) | +0.00% |
| SGEMM_1024 OPP11 (GFLOPS) | 97.330 (97.330–97.340) | 97.340 (97.330–97.340) | +0.01% |
| DISPATCH_RAW_500 OPP11 (ms) | 1.060 (0.980–1.270) | 0.980 (0.950–1.010) | -7.55% |
| DISPATCH_INDEP_500 OPP11 (ms) | 1.150 (1.040–1.420) | 1.080 (0.960–1.130) | -6.09% |
| SUBMIT_SYNC_100 OPP11 (ms) | 2.700 (2.390–3.430) | 3.380 (2.740–3.690) | +25.19% |
| BLUR3K_6PASS OPP11 (ms) | 1.150 (1.140–1.180) | 1.170 (1.150–1.270) | +1.74% |

## Concurrent compute pipeline creation

Run the included parallel_compile.mm in a fresh process per version with its own empty NATIVE_METAL_CACHE_DIR. Each batch uses a distinct library. Eight caller threads start together. Completion includes thread scheduling and Metal pipeline creation up to receipt of all eight results. Source library creation, GPU execution and readback fall outside the timing window. These times do not isolate AIR translation or represent application launch latency. Zero-based round 0 warms the process and is excluded from medians. Each mode validates 1,024 uints per round on the GPU, including warmup.

| 8 requests, ms | main | PR | Change |
|---|---:|---:|---:|
| Sync, distinct | 13.998 (11.780–16.059) | 14.188 (11.898–15.946) | +1.36% |
| Sync, identical | 11.625 (9.807–18.051) | 3.189 (2.985–3.717) | -72.57% |
| Async, distinct | 15.802 (13.834–17.996) | 13.700 (11.639–14.312) | -13.30% |
| Async, identical | 7.249 (5.593–9.571) | 2.946 (2.865–3.563) | -59.35% |

[All main batches](main/parallel_compile.csv) · [All PR batches](pr/parallel_compile.csv). All 24,576 values per build matched. Both builds reported zero GPU resets, no preemption timeout and two live queues at health checks. See [main](main/health.csv) and [PR](pr/health.csv). Observations cover preflight and inter-test checks, including harness retries.

WindowServer on the baseline logged zero frame periods for display objects 1 and 2. The PR also logged zero on those objects. One internal-panel snapshot reported 90 Hz, 18,626 zero-period observations for ID 1, 15,940 accepted and 7,632 adjusted wakeups. Counts are evidence of policy activation and do not count presented frames.

## Follow-up after the main comparison

[measured] Short microbenchmarks using the same executable, separate processes and the same system settings. Reverse order (PR then main), 25 additional rounds per build. Odd rounds start with DCVS, even rounds start with OPP 11. The lock is restored after each fixed-frequency run. These additional samples follow the comparison above and are excluded from its medians. There was no extra Geekbench upload.

[All timings](followup.csv). Time is the total per batch in ms. Lower is better. RAW and INDEP refer to 500 dispatches in one command buffer. SUBMIT_SYNC measures 100 command buffers submitted separately, each immediately followed by waitUntilCompleted.

| Mode | Test | main, median (range) | PR, median (range) | Change |
|---|---|---:|---:|---:|
| dcvs | DISPATCH_RAW_500 | 1.02 (0.93–1.60) | 1.13 (0.96–1.41) | +10.78% |
| dcvs | DISPATCH_INDEP_500 | 1.07 (0.95–1.68) | 1.19 (1.01–1.51) | +11.21% |
| dcvs | SUBMIT_SYNC_100 | 2.96 (2.27–5.37) | 3.94 (2.78–5.77) | +33.11% |
| opp11 | DISPATCH_RAW_500 | 1.23 (0.97–1.84) | 1.17 (0.96–1.93) | -4.88% |
| opp11 | DISPATCH_INDEP_500 | 1.32 (0.97–1.67) | 1.27 (0.96–1.74) | -3.79% |
| opp11 | SUBMIT_SYNC_100 | 3.43 (2.22–4.57) | 4.27 (2.76–6.33) | +24.49% |
