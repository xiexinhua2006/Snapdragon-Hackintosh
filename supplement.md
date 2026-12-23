GPU dispatch host timings and default pixel checks
==================================================

Median host times for 30 warmed batches after 3 warm-ups. Each batch validates 500 dependent dispatches.
This profile is a separate process, not the throughput test. Times in ms.

| Group and round | Encode | Commit | Wait | Total | Default pixels vs M4 / 21 |
| --- | ---: | ---: | ---: | ---: | ---: |
| main/1 | 0.121104 | 0.003938 | 0.411979 | 0.537438 | 19 |
| main/2 | 0.121250 | 0.003938 | 0.412937 | 0.538750 | 19 |
| main/3 | 0.121604 | 0.004063 | 0.415166 | 0.541855 | 19 |
| main/4 | 0.121291 | 0.003854 | 0.413813 | 0.540938 | 19 |
| main/5 | 0.121062 | 0.003500 | 0.411583 | 0.536458 | 19 |
| pr/1 | 0.214271 | 0.008375 | 0.431250 | 0.653500 | 19 |
| pr/2 | 0.119125 | 0.003729 | 0.417354 | 0.540166 | 19 |
| pr/3 | 0.123312 | 0.004292 | 0.418396 | 0.546417 | 19 |
| pr/4 | 0.119229 | 0.003562 | 0.417312 | 0.540104 | 19 |
| pr/5 | 0.119416 | 0.004375 | 0.551125 | 0.674395 | 19 |

Default pixel cases use native icons and default sample settings on the target.
M4 icon versions may vary. These checks complement the matched-input results.
Default pair 1 passed 21/21 and had 21 byte-identical cases.
Default pair 2 passed 21/21 and had 21 byte-identical cases.
Default pair 3 passed 21/21 and had 21 byte-identical cases.
Default pair 4 passed 21/21 and had 21 byte-identical cases.
Default pair 5 passed 21/21 and had 21 byte-identical cases.
