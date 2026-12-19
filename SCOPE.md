# Diagnostic data, separate from the release comparison

All tables at the repository root compare the main GPU path with the final candidate at its default settings. The root pr/ folder contains those three candidate runs. The test tools and baseline are identical.

paired.csv uses the final candidate kernel throughout, OPP 11 and the unchanged upstream microbenchmark. A is the main bundle and B the candidate bundle. Each of eight blocks has one warm-up (trial 0) and eight measured fresh processes. The order is A B B A B A A B. Temperatures are pre-process snapshots in milli-degrees Celsius. The global clock lock was restored to zero. This comparison does not isolate kernel changes.

The experimental/ folder records the earlier evaluation with the cross-ring dependency waits active. This mode is off by default in the final candidate. The earlier evaluation used the same user-space bundle. Its throughput scores do not establish that all GPU work completed successfully. During the initial evaluation the kernel reported 1013 dependency wait timeouts, including 717 conservative-wait timeouts. Neither counter measures displayed frames. The experimental mode can reject submissions. The default candidate does not opt into it.

The extra/ subdirectory in experimental/ contains only the follow-up tests of that earlier variant. These auxiliary runs are excluded from all primary three-run medians.
