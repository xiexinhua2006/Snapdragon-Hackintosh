Native Metal benchmark comparison
=================================

Three rounds per build. Changes use unrounded medians. Negative changes indicate lower values.
YES denotes an adverse change above 2 percent. REVIEW means the baseline was zero.
NA denotes an undefined relative change. A measurement alone does not establish a cause.

| Metric | Better | main | pr | Change | Regression over 2% |
| --- | --- | ---: | ---: | ---: | --- |
| GB7 CPU single | higher | 2165.0000 | 2188.0000 | +1.062% | no |
| GB7 CPU multi | higher | 15537.0000 | 15399.0000 | -0.888% | no |
| GB7 Metal | higher | 20363.0000 | 20345.0000 | -0.088% | no |
| GB7 OpenCL | higher | 15255.0000 | 14895.0000 | -2.360% | YES |
| Safari average FPS | higher | 90.0325 | 90.0070 | -0.028% | no |
| Safari 1% low FPS | higher | 85.7746 | 85.1128 | -0.772% | no |
| Safari frames over 16 ms (%) | lower | 0.0000 | 0.0742 | NA | REVIEW |
| BW_VEC4 DCVS (GB/s) | higher | 67.4000 | 67.3700 | -0.045% | no |
| BW_SCALAR DCVS (GB/s) | higher | 61.5800 | 66.7600 | +8.412% | no |
| ALU_FP32 DCVS (TFLOPS) | higher | 1.1280 | 1.1460 | +1.596% | no |
| ALU_FP16 DCVS (TFLOPS) | higher | 1.1910 | 1.2180 | +2.267% | no |
| SGEMM_1024 DCVS (GFLOPS) | higher | 95.6100 | 97.3000 | +1.768% | no |
| DISPATCH_RAW_500 DCVS (ms) | lower | 5.0900 | 1.4800 | -70.923% | no |
| DISPATCH_INDEP_500 DCVS (ms) | lower | 1.2700 | 1.2700 | +0.000% | no |
| SUBMIT_SYNC_100 DCVS (ms) | lower | 5.2900 | 4.1100 | -22.306% | no |
| BLUR3K_6PASS DCVS (ms) | lower | 1.1700 | 1.1700 | +0.000% | no |
| BW_VEC4 OPP11 (GB/s) | higher | 68.1300 | 70.6500 | +3.699% | no |
| BW_SCALAR OPP11 (GB/s) | higher | 67.6700 | 67.2800 | -0.576% | no |
| ALU_FP32 OPP11 (TFLOPS) | higher | 1.1470 | 1.1210 | -2.267% | YES |
| ALU_FP16 OPP11 (TFLOPS) | higher | 1.2190 | 1.1940 | -2.051% | YES |
| SGEMM_1024 OPP11 (GFLOPS) | higher | 97.3100 | 94.0500 | -3.350% | YES |
| DISPATCH_RAW_500 OPP11 (ms) | lower | 1.2200 | 4.9900 | +309.016% | YES |
| DISPATCH_INDEP_500 OPP11 (ms) | lower | 1.1800 | 1.1000 | -6.780% | no |
| SUBMIT_SYNC_100 OPP11 (ms) | lower | 2.9700 | 5.3700 | +80.808% | YES |
| BLUR3K_6PASS OPP11 (ms) | lower | 1.1700 | 1.1800 | +0.855% | no |

Regression review
-----------------

- GB7 OpenCL
- Safari frames over 16 ms (%)
- ALU_FP32 OPP11 (TFLOPS)
- ALU_FP16 OPP11 (TFLOPS)
- SGEMM_1024 OPP11 (GFLOPS)
- DISPATCH_RAW_500 OPP11 (ms)
- SUBMIT_SYNC_100 OPP11 (ms)

Pixel comparisons
-----------------

| Reference and target | Pass counts out of 21 | Wrong pixels | Byte-identical cases | Median passes |
| --- | --- | --- | --- | ---: |
| M4 vs main | 21 / 21 / 21 | 0 / 0 / 0 | 17 / 17 / 17 | 21 |
| M4 vs pr | 21 / 21 / 21 | 0 / 0 / 0 | 17 / 17 / 17 | 21 |
| Same device main vs pr | 21 / 21 / 21 | 0 / 0 / 0 | 21 / 21 / 21 | 21 |

The reference is M4, macOS 27.2 build 26B123. A channel error over 2 counts as a wrong pixel.
The same-device comparison pairs corresponding rounds. It cannot replace the independent reference test.
M4 reference gate (21 of 21 every round): PASS

Safari movement
---------------

| Round | Frames | X span | Y span | Changes | Reversals | Over 16 ms |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| main/01 | 1347 | 119 | 79 | 21 | 11 | 0 |
| main/02 | 1348 | 120 | 75 | 21 | 11 | 0 |
| main/03 | 1348 | 120 | 78 | 21 | 11 | 0 |
| pr/01 | 1348 | 119 | 79 | 21 | 11 | 1 |
| pr/02 | 1348 | 120 | 77 | 21 | 11 | 1 |
| pr/03 | 1348 | 120 | 75 | 21 | 11 | 0 |

Frame intervals are display-link callbacks during confirmed window motion.
The 1% low is 1000 divided by the mean of the largest floor(n/100) intervals in milliseconds.
The over-16-ms metric uses a strict threshold. The change in this table is relative to the main rate.

Geekbench 7.1.2 Browser results
-------------------------------

No individual Browser URL in the CLI output for these samples.
main/01 cpu, main/01 metal, main/01 opencl, main/02 cpu, main/02 metal, main/02 opencl, main/03 cpu, main/03 metal, main/03 opencl, pr/01 cpu, pr/01 metal, pr/01 opencl, pr/02 cpu, pr/02 metal, pr/02 opencl, pr/03 cpu, pr/03 metal, pr/03 opencl
Paths ending in /0 are placeholders. Scores come directly from the CLI.

No Browser URLs were visited or independently verified.
