GPU dispatch host timings and default pixel checks
==================================================

Median host times for 30 warmed batches after 3 warm-ups. Each batch validates 500 dependent dispatches.
This profile is a separate process, not the throughput test. Times in ms.

| Group and round | Encode | Commit | Wait | Total | Default pixels vs M4 / 21 |
| --- | ---: | ---: | ---: | ---: | ---: |
| main/1 | 0.118208 | 0.003750 | 0.480875 | 0.602750 | 19 |
| main/2 | 0.118604 | 0.004167 | 0.415917 | 0.540500 | 19 |
| main/3 | 0.120146 | 0.003980 | 0.415000 | 0.539625 | 19 |
| pr/1 | 0.118688 | 0.004125 | 0.416687 | 0.539708 | 19 |
| pr/2 | 0.118229 | 0.004042 | 0.567084 | 0.689167 | 19 |
| pr/3 | 0.118562 | 0.003834 | 0.589771 | 0.712041 | 19 |

Default pixel cases use native icons and default sample settings on the target.
M4 icon versions may vary. These checks complement the matched-input results.
Default pair 1 passed 21/21 and had 21 byte-identical cases.
Default pair 2 passed 21/21 and had 21 byte-identical cases.
Default pair 3 passed 21/21 and had 21 byte-identical cases.
