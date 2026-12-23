Native Metal benchmark comparison
=================================

Five rounds per build. Changes use unrounded medians. Negative changes indicate lower values.
YES denotes an adverse change above 2 percent. REVIEW means the baseline was zero.
NA denotes an undefined relative change. A measurement alone does not establish a cause.

| Metric | Better | main | pr | Change | Regression over 2% |
| --- | --- | ---: | ---: | ---: | --- |
| GB7 CPU single | higher | 2224.0000 | 2227.0000 | +0.135% | no |
| GB7 CPU multi | higher | 15844.0000 | 15883.0000 | +0.246% | no |
| GB7 Metal | higher | 20647.0000 | 20740.0000 | +0.450% | no |
| GB7 OpenCL | higher | 15661.0000 | 15554.0000 | -0.683% | no |
| Safari average FPS | higher | 90.0102 | 90.0225 | +0.014% | no |
| Safari 1% low FPS | higher | 87.9439 | 87.2301 | -0.812% | no |
| Safari frames over 16 ms (%) | lower | 0.0000 | 0.0000 | NA | no |
| BW_VEC4 DCVS (GB/s) | higher | 67.6700 | 67.8000 | +0.192% | no |
| BW_SCALAR DCVS (GB/s) | higher | 64.8700 | 62.8300 | -3.145% | YES |
| ALU_FP32 DCVS (TFLOPS) | higher | 1.8960 | 1.8960 | +0.000% | no |
| ALU_FP16 DCVS (TFLOPS) | higher | 3.7510 | 3.7510 | +0.000% | no |
| SGEMM_1024 DCVS (GFLOPS) | higher | 97.3300 | 97.3300 | +0.000% | no |
| DISPATCH_RAW_500 DCVS (ms) | lower | 0.9200 | 0.9200 | +0.000% | no |
| DISPATCH_INDEP_500 DCVS (ms) | lower | 0.9800 | 0.9600 | -2.041% | no |
| SUBMIT_SYNC_100 DCVS (ms) | lower | 2.2900 | 2.7300 | +19.214% | YES |
| BLUR3K_6PASS DCVS (ms) | lower | 1.1600 | 1.1700 | +0.862% | no |
| BW_VEC4 OPP11 (GB/s) | higher | 67.6600 | 67.7900 | +0.192% | no |
| BW_SCALAR OPP11 (GB/s) | higher | 66.9500 | 66.5400 | -0.612% | no |
| ALU_FP32 OPP11 (TFLOPS) | higher | 1.8960 | 1.8960 | +0.000% | no |
| ALU_FP16 OPP11 (TFLOPS) | higher | 3.7500 | 3.7480 | -0.053% | no |
| SGEMM_1024 OPP11 (GFLOPS) | higher | 97.3400 | 97.3400 | +0.000% | no |
| DISPATCH_RAW_500 OPP11 (ms) | lower | 1.0800 | 1.1400 | +5.556% | YES |
| DISPATCH_INDEP_500 OPP11 (ms) | lower | 1.1900 | 1.3500 | +13.445% | YES |
| SUBMIT_SYNC_100 OPP11 (ms) | lower | 2.9300 | 3.7500 | +27.986% | YES |
| BLUR3K_6PASS OPP11 (ms) | lower | 1.1500 | 1.1500 | +0.000% | no |

Regression review
-----------------

- BW_SCALAR DCVS (GB/s)
- SUBMIT_SYNC_100 DCVS (ms)
- DISPATCH_RAW_500 OPP11 (ms)
- DISPATCH_INDEP_500 OPP11 (ms)
- SUBMIT_SYNC_100 OPP11 (ms)

Pixel comparisons
-----------------

| Reference and target | Pass counts out of 21 | Wrong pixels | Byte-identical cases | Median passes |
| --- | --- | --- | --- | ---: |
| M4 vs main | 21 / 21 / 21 / 21 / 21 | 0 / 0 / 0 / 0 / 0 | 17 / 17 / 17 / 17 / 17 | 21 |
| M4 vs pr | 21 / 21 / 21 / 21 / 21 | 0 / 0 / 0 / 0 / 0 | 17 / 17 / 17 / 17 / 17 | 21 |
| Same device main vs pr | 21 / 21 / 21 / 21 / 21 | 0 / 0 / 0 / 0 / 0 | 21 / 21 / 21 / 21 / 21 | 21 |

The reference is M4, macOS 27.2 build 26B123. A channel error over 2 counts as a wrong pixel.
The same-device comparison pairs corresponding rounds. It cannot replace the independent reference test.
M4 reference gate (21 of 21 every round): PASS

Safari movement
---------------

| Round | Frames | X span | Y span | Changes | Reversals | Over 16 ms |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| main/01 | 1347 | 120 | 80 | 21 | 11 | 0 |
| main/02 | 1348 | 119 | 79 | 21 | 11 | 0 |
| main/03 | 1348 | 120 | 80 | 21 | 11 | 0 |
| main/04 | 1348 | 120 | 80 | 21 | 11 | 0 |
| main/05 | 1348 | 119 | 80 | 21 | 11 | 0 |
| pr/01 | 1348 | 119 | 74 | 21 | 11 | 1 |
| pr/02 | 1348 | 120 | 76 | 20 | 11 | 0 |
| pr/03 | 1348 | 120 | 73 | 21 | 11 | 0 |
| pr/04 | 1348 | 119 | 75 | 21 | 11 | 0 |
| pr/05 | 1348 | 119 | 73 | 21 | 11 | 0 |

Frame intervals are display-link callbacks during confirmed window motion.
The 1% low is 1000 divided by the mean of the largest floor(n/100) intervals in milliseconds.
The over-16-ms metric uses a strict threshold. The change in this table is relative to the main rate.

Geekbench 7.1.2 Browser results
-------------------------------

No usable individual Browser URL for these samples.
main/01 cpu, main/01 metal, main/01 opencl, main/02 cpu, main/02 metal, main/02 opencl, main/03 cpu, main/03 metal, main/03 opencl, main/04 cpu, main/04 metal, main/04 opencl, main/05 cpu, main/05 metal, main/05 opencl, pr/01 cpu, pr/01 metal, pr/01 opencl, pr/02 cpu, pr/02 metal, pr/02 opencl, pr/03 cpu, pr/03 metal, pr/03 opencl, pr/04 cpu, pr/04 metal, pr/04 opencl, pr/05 cpu, pr/05 metal, pr/05 opencl
Paths ending in /0 are placeholders. Scores come directly from the CLI.

No Browser URLs were visited or independently verified.
