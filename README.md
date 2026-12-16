# Photos XR on Yoga 83ED

The two builds use the same local 26C60 VM34 kernel, display and storage adaptations, 32 GiB RAM, 1472 × 920 at 2× and 90 Hz, internal Color LCD (P3), external display disconnected, AC above 80%. Baseline native Metal bundle b7eb8dd, then 687880c with X1E_PHOTOS_XR=1. Each build booted separately. Five minutes after login, three CPU runs then three rounds of pixels, DCVS, OPP11, Safari, Metal and OpenCL. The same host SSH adapter handled the upstream suite's commands and authenticated sysctl writes with OPP and tracing restored. No persistent privilege changes.

| Metric | main 1 | 2 | 3 | PR 1 | 2 | 3 | main median | PR median | Change |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| CPU single | 2168 | 2170 | 2180 | 2217 | 2220 | 2220 | 2170 | 2220 | +2.30% |
| CPU multi | 16273 | 16190 | 16221 | 16328 | 16337 | 16330 | 16221 | 16330 | +0.67% |
| Metal | 20356 | 20304 | 20331 | 19889 | 20309 | 20275 | 20331 | 20275 | -0.28% |
| OpenCL | 14730 | 14965 | 15009 | 14745 | 14991 | 14841 | 14965 | 14841 | -0.83% |
| BW_VEC4 OPP11 (GB/s) | 66.960 | 70.540 | 77.920 | 67.370 | 74.820 | 66.710 | 70.540 | 67.370 | -4.49% |
| BW_VEC4 DCVS (GB/s) | 66.810 | 77.910 | 73.870 | 68.410 | 74.800 | 75.520 | 73.870 | 74.800 | +1.26% |
| Safari avg FPS | 90.000 | 90.004 | 90.010 | 89.877 | 90.053 | 90.045 | 90.004 | 90.045 | +0.05% |
| Safari 1% low FPS | 85.933 | 85.640 | 85.889 | 77.153 | 80.672 | 81.123 | 85.889 | 80.672 | -6.07% |
| Safari >16 ms (%) | 0.074 | 0.074 | 0.074 | 0.149 | 0.074 | 0.074 | 0.074 | 0.074 | +0.000 pp |

- [Per-round filtered logs](suite/) include failed tests. They omit identifying fields, private paths, URLs with query strings and free-form debug data. No edits to the measured scores. The Geekbench CLI returned [CPU](https://browser.geekbench.com/v7/cpu/0) and [GPU](https://browser.geekbench.com/v7/gpu/0) placeholders. Both redirect to [Pre-Release Hardware Blocked](https://browser.geekbench.com/prerelease). Neither is a public score.
- [Pixel comparisons](pixels.md) use the upstream tolerance of 2. The Apple reference available here is an M4, not the documented M1 Max.
- Exclude SSH Safari runs in suite/ from FPS results. The window stayed still. A diagnostic copy reported Apple Event reply -1743. The separate drag JSONs in this directory come from the original auto_safari_drag run locally in Terminal with permission, screen sharing connected and no remote input during each 15 s capture. Positions are start, 21 samples via --print-bounds and final position. This counts display link callbacks while moving, not unique presented frames. 1% low = 1000 / mean of the largest floor(n/100) intervals in ms. Medians use unrounded values.
