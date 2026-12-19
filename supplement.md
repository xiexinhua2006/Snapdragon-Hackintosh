GPU dispatch host timings and default pixel checks
==================================================

Median host times for 30 warmed batches after 3 warm-ups. Each batch validates 500 dependent dispatches.
This profile is a separate process, not the throughput test. Times in ms.

| Group and round | Encode | Commit | Wait | Total | Default pixels vs M4 / 21 |
| --- | ---: | ---: | ---: | ---: | ---: |
| main/1 | 0.125375 | 0.006125 | 0.426625 | 0.560542 | 19 |
| main/2 | 0.120938 | 0.004542 | 0.415250 | 0.540605 | 19 |
| main/3 | 0.120167 | 0.003667 | 0.413583 | 0.537646 | 19 |
| pr/1 | 0.120833 | 0.004375 | 0.412625 | 0.537875 | 19 |
| pr/2 | 0.121250 | 0.004354 | 0.412833 | 0.538354 | 19 |
| pr/3 | 0.120271 | 0.004209 | 0.413771 | 0.538833 | 19 |

Default pixel cases use native icons and default sample settings on the target.
M4 icon versions may vary. These checks complement the matched-input results.
Default pair 1 passed 21/21 and had 21 byte-identical cases.
Default pair 2 passed 21/21 and had 21 byte-identical cases.
Default pair 3 passed 21/21 and had 21 byte-identical cases.
