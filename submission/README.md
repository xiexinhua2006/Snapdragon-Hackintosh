# Submission follow-up for 7a26f74

This follow-up covers the change from f22a67c to 7a26f74. The earlier full suite at the root of this evidence branch covers b7eb8dd vs f22a67c only. The new measurements are limited to the changed submission path, rendering probes and pixel checks.

## Same-device tests

Yoga Slim 7x 83ED running macOS 27.3 26C60 on the same local kernel, AC, original thermal policy, CPU governor unchanged. The screen was locked. The GPU was pinned at OPP11 only for each measurement block and returned to dynamic operation afterwards. No new Ring 0 submits were observed during these blocks.

Each of the six orders of main (b7eb8dd), previous (f22a67c), and candidate (7a26f74) was run once. Five fresh runs of the upstream gpu_microbench per build per block yielded 30 samples per build. A separate process instrumented the same compute loop between those runs. Driver tracing for the surface wait was enabled for all three builds. No surface wait was logged during the synchronous compute benchmark. Its small kernel has no surface write or scheduled callback.

| Metric | main | previous | candidate |
| --- | ---: | ---: | ---: |
| 100 synchronous submissions, median ms | 3.475 | 3.465 | 3.475 |
| Minimum to maximum ms | 2.51–6.80 | 2.49–6.02 | 2.31–7.50 |
| Forced callback dependency, timed out of 8 | 8 | 8 | 0 |
| Callback ordering or completed data errors | 0 | 0 | 0 |

The original fixed-OPP regression did not reproduce consistently under interleaving. This is not a claim of equivalence or an overall performance improvement. The dependency test holds a scheduled handler until the submission call returns or a 50 ms deadline expires. Its wait time is artificial. The main and previous builds hit the deadline eight times each, the candidate never hit it. Three additional candidate runs had zero timeouts and zero ordering errors. The adjacent marker saw zero stale scheduled pixels on the candidate. The two layered targets each had zero incorrect voxels. All 21 pixel outputs matched the same-device main byte for byte in each of three rounds. The existing external-reference limitations still apply.

## Data

- [Upstream benchmark samples](blocks.csv) list each block, its position, the changes in the display ring submission and context-switch counters, and five elapsed times in ms.
- [Probe and benchmark lines](probes.txt) retain the measured fields. [Repeat checks](repeat.txt) and [pixel equality](pixels.csv) cover the candidate.
- [Detailed timings](detail.csv) distinguish upstream results from the diagnostic process. Each diagnostic process repeats 100 submissions four times. enc, com and wait are total milliseconds per stage. em, cm, wm and their maxima are microseconds. The final columns give a same-thread dependent-add loop duration in microseconds before and after each group. These are CPU timing proxies. The diagnostic process does not replace the original benchmark.

Candidate arm64e executable SHA-256 `aabe41e5d9adaa80031623d425cb80bc365f71b88e862083444fe7420c02ad45`. The optimized code is built against the same v59 base and dependencies. No application-specific workarounds are part of the change.
