Native Metal benchmark comparison
=================================

Three rounds per build. Changes use unrounded medians. Negative changes indicate lower values.
YES denotes an adverse change above 2 percent. REVIEW means the baseline was zero.
NA denotes an undefined relative change. A measurement alone does not establish a cause.

| Metric | Better | main | pr | Change | Regression over 2% |
| --- | --- | ---: | ---: | ---: | --- |
| GB7 CPU single | higher | 2174.0000 | 2182.0000 | +0.368% | no |
| GB7 CPU multi | higher | 16062.0000 | 16237.0000 | +1.090% | no |
| GB7 Metal | higher | 20633.0000 | 20612.0000 | -0.102% | no |
| GB7 OpenCL | higher | 15539.0000 | 15505.0000 | -0.219% | no |
| Safari average FPS | higher | 90.0162 | 90.0095 | -0.008% | no |
| Safari 1% low FPS | higher | 87.1244 | 89.5179 | +2.747% | no |
| Safari frames over 16 ms (%) | lower | 0.0000 | 0.0000 | NA | no |
| BW_VEC4 DCVS (GB/s) | higher | 67.4400 | 67.4500 | +0.015% | no |
| BW_SCALAR DCVS (GB/s) | higher | 64.5400 | 64.8000 | +0.403% | no |
| ALU_FP32 DCVS (TFLOPS) | higher | 1.1470 | 1.1470 | +0.000% | no |
| ALU_FP16 DCVS (TFLOPS) | higher | 1.2190 | 1.2190 | +0.000% | no |
| SGEMM_1024 DCVS (GFLOPS) | higher | 97.3300 | 97.3300 | +0.000% | no |
| DISPATCH_RAW_500 DCVS (ms) | lower | 1.4100 | 1.2500 | -11.348% | no |
| DISPATCH_INDEP_500 DCVS (ms) | lower | 1.2500 | 1.2600 | +0.800% | no |
| SUBMIT_SYNC_100 DCVS (ms) | lower | 3.5600 | 3.5000 | -1.685% | no |
| BLUR3K_6PASS DCVS (ms) | lower | 1.1600 | 1.1600 | +0.000% | no |
| BW_VEC4 OPP11 (GB/s) | higher | 67.5100 | 67.4000 | -0.163% | no |
| BW_SCALAR OPP11 (GB/s) | higher | 67.3800 | 66.4400 | -1.395% | no |
| ALU_FP32 OPP11 (TFLOPS) | higher | 1.1470 | 1.1470 | +0.000% | no |
| ALU_FP16 OPP11 (TFLOPS) | higher | 1.2190 | 1.2190 | +0.000% | no |
| SGEMM_1024 OPP11 (GFLOPS) | higher | 97.3400 | 97.3400 | +0.000% | no |
| DISPATCH_RAW_500 OPP11 (ms) | lower | 1.6300 | 1.4000 | -14.110% | no |
| DISPATCH_INDEP_500 OPP11 (ms) | lower | 1.8100 | 1.4900 | -17.680% | no |
| SUBMIT_SYNC_100 OPP11 (ms) | lower | 4.7400 | 5.5800 | +17.722% | YES |
| BLUR3K_6PASS OPP11 (ms) | lower | 1.1500 | 1.1500 | +0.000% | no |

Regression review
-----------------

- SUBMIT_SYNC_100 OPP11 (ms)

Pixel comparisons
-----------------

| Reference and target | Pass counts out of 21 | Wrong pixels | Byte-identical cases | Median passes |
| --- | --- | --- | --- | ---: |
| M4 vs main | 18 / 18 / 18 | 8605 / 8605 / 8605 | 15 / 15 / 15 | 18 |
| M4 vs pr | 18 / 18 / 18 | 8605 / 8605 / 8605 | 15 / 15 / 15 | 18 |
| Same device main vs pr | 21 / 21 / 21 | 0 / 0 / 0 | 21 / 21 / 21 | 21 |

The reference is M4, macOS 27.2 build 26B123. A channel error over 2 counts as a wrong pixel.
The same-device comparison pairs corresponding rounds. It cannot replace the independent reference test.
M4 reference gate (21 of 21 every round): NOT MET

Safari movement
---------------

| Round | Frames | X span | Y span | Changes | Reversals | Over 16 ms |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| main/01 | 1347 | 120 | 71 | 21 | 11 | 0 |
| main/02 | 1347 | 119 | 72 | 21 | 11 | 0 |
| main/03 | 1347 | 119 | 72 | 21 | 11 | 0 |
| pr/01 | 1348 | 120 | 74 | 21 | 11 | 0 |
| pr/02 | 1348 | 120 | 72 | 21 | 11 | 0 |
| pr/03 | 1348 | 119 | 73 | 21 | 11 | 0 |

Frame intervals are display-link callbacks during confirmed window motion.
The 1% low is 1000 divided by the mean of the largest floor(n/100) intervals in milliseconds.
The over-16-ms metric uses a strict threshold. The change in this table is relative to the main rate.

Geekbench 7.1.2 Browser results
-------------------------------

No individual Browser URL in the CLI output for these samples.
main/01 cpu, main/01 metal, main/01 opencl, main/02 cpu, main/02 metal, main/02 opencl, main/03 cpu, main/03 metal, main/03 opencl, pr/01 cpu, pr/01 metal, pr/01 opencl, pr/02 cpu, pr/02 metal, pr/02 opencl, pr/03 cpu, pr/03 metal, pr/03 opencl
Paths ending in /0 are placeholders. Scores come directly from the CLI.

No Browser URLs were visited or independently verified.
