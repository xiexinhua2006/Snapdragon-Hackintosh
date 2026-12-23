GPU dispatch host timings and default pixel checks
==================================================

Median host times for 30 warmed batches after 3 warm-ups. Each batch validates 500 dependent dispatches.
This profile is a separate process, not the throughput test. Times in ms.

| Group and round | Encode | Commit | Wait | Total | Default pixels vs M4 / 21 |
| --- | ---: | ---: | ---: | ---: | ---: |
| main/1 | 0.121271 | 0.004417 | 0.422334 | 0.552500 | 19 |
| main/2 | 0.121146 | 0.004354 | 0.414667 | 0.540479 | 19 |
| main/3 | 0.120875 | 0.003917 | 0.459959 | 0.584937 | 19 |
| main/4 | 0.121333 | 0.004208 | 0.412645 | 0.539021 | 19 |
| main/5 | 0.121083 | 0.004000 | 0.459959 | 0.585583 | 19 |
| pr/1 | 0.117916 | 0.004229 | 0.414521 | 0.537375 | 19 |
| pr/2 | 0.118417 | 0.004209 | 0.413459 | 0.536625 | 19 |
| pr/3 | 0.118146 | 0.004208 | 0.441604 | 0.563562 | 19 |
| pr/4 | 0.117604 | 0.004292 | 0.412833 | 0.534604 | 19 |
| pr/5 | 0.118229 | 0.004479 | 0.590167 | 0.712813 | 19 |

Default pixel cases use native icons and default sample settings on the target.
M4 icon versions may vary. These checks complement the matched-input results.
Default pair 1 passed 21/21 and had 21 byte-identical cases.
Default pair 2 passed 21/21 and had 21 byte-identical cases.
Default pair 3 passed 21/21 and had 21 byte-identical cases.
Default pair 4 passed 21/21 and had 21 byte-identical cases.
Default pair 5 passed 21/21 and had 21 byte-identical cases.
