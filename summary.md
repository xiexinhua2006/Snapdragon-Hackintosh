Native Metal benchmark comparison
=================================

Three rounds per build. Changes use unrounded medians. Negative changes indicate lower values.
YES denotes an adverse change above 2 percent. REVIEW means the baseline was zero.
NA denotes an undefined relative change. A measurement alone does not establish a cause.

| Metric | Better | main | pr | Change | Regression over 2% |
| --- | --- | ---: | ---: | ---: | --- |
| GB7 CPU single | higher | 2232.0000 | 2234.0000 | +0.090% | no |
| GB7 CPU multi | higher | 16354.0000 | 16028.0000 | -1.993% | no |
| GB7 Metal | higher | 20618.0000 | 20517.0000 | -0.490% | no |
| GB7 OpenCL | higher | 15474.0000 | 15472.0000 | -0.013% | no |
| Safari average FPS | higher | 90.0099 | 90.0240 | +0.016% | no |
| Safari 1% low FPS | higher | 85.9777 | 86.9540 | +1.136% | no |
| Safari frames over 16 ms (%) | lower | 0.0000 | 0.0000 | NA | no |
| BW_VEC4 DCVS (GB/s) | higher | 67.7500 | 68.1900 | +0.649% | no |
| BW_SCALAR DCVS (GB/s) | higher | 64.0700 | 64.9300 | +1.342% | no |
| ALU_FP32 DCVS (TFLOPS) | higher | 1.1470 | 1.1470 | +0.000% | no |
| ALU_FP16 DCVS (TFLOPS) | higher | 1.2190 | 1.2190 | +0.000% | no |
| SGEMM_1024 DCVS (GFLOPS) | higher | 97.2400 | 97.2300 | -0.010% | no |
| DISPATCH_RAW_500 DCVS (ms) | lower | 1.2700 | 1.1000 | -13.386% | no |
| DISPATCH_INDEP_500 DCVS (ms) | lower | 1.3200 | 1.1500 | -12.879% | no |
| SUBMIT_SYNC_100 DCVS (ms) | lower | 3.6500 | 3.3900 | -7.123% | no |
| BLUR3K_6PASS DCVS (ms) | lower | 1.1600 | 1.1700 | +0.862% | no |
| BW_VEC4 OPP11 (GB/s) | higher | 67.9700 | 67.9000 | -0.103% | no |
| BW_SCALAR OPP11 (GB/s) | higher | 67.3600 | 67.4000 | +0.059% | no |
| ALU_FP32 OPP11 (TFLOPS) | higher | 1.1470 | 1.1470 | +0.000% | no |
| ALU_FP16 OPP11 (TFLOPS) | higher | 1.2190 | 1.2190 | +0.000% | no |
| SGEMM_1024 OPP11 (GFLOPS) | higher | 97.2400 | 97.2300 | -0.010% | no |
| DISPATCH_RAW_500 OPP11 (ms) | lower | 1.1200 | 1.1600 | +3.571% | YES |
| DISPATCH_INDEP_500 OPP11 (ms) | lower | 1.2400 | 1.2100 | -2.419% | no |
| SUBMIT_SYNC_100 OPP11 (ms) | lower | 3.7900 | 3.4100 | -10.026% | no |
| BLUR3K_6PASS OPP11 (ms) | lower | 1.1600 | 1.1600 | +0.000% | no |

Regression review
-----------------

- DISPATCH_RAW_500 OPP11 (ms)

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
| main/01 | 1348 | 120 | 80 | 21 | 11 | 0 |
| main/02 | 1348 | 120 | 80 | 21 | 11 | 0 |
| main/03 | 1347 | 120 | 80 | 21 | 11 | 0 |
| pr/01 | 1348 | 120 | 78 | 21 | 11 | 0 |
| pr/02 | 1348 | 120 | 79 | 21 | 11 | 0 |
| pr/03 | 1348 | 120 | 79 | 21 | 11 | 1 |

Frame intervals are display-link callbacks during confirmed window motion.
The 1% low is 1000 divided by the mean of the largest floor(n/100) intervals in milliseconds.
The over-16-ms metric uses a strict threshold. The change in this table is relative to the main rate.

Geekbench 7.1.2 Browser results
-------------------------------

No individual Browser URL in the CLI output for these samples.
main/01 cpu, main/01 metal, main/01 opencl, main/02 cpu, main/02 metal, main/02 opencl, main/03 cpu, main/03 metal, main/03 opencl, pr/01 cpu, pr/01 metal, pr/01 opencl, pr/02 cpu, pr/02 metal, pr/02 opencl, pr/03 cpu, pr/03 metal, pr/03 opencl
Paths ending in /0 are placeholders. Scores come directly from the CLI.

No Browser URLs were visited or independently verified.
