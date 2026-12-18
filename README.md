# Native Metal output validation

[Summary](summary.md) · [Per-run metrics](metrics.csv) · [Collection notes](README.txt) · [main probe log](probes/main.txt) · [candidate probe log](probes/pr.txt)

The driver was built from sqlsec/Snapdragon-Hackintosh b7eb8dd7dd46efda09a0c7af4ad4fec116ba17b6 and then from the same base with both output fixes at f22a67cb653c86ba1e45dcdea689a32fc0e01817. Both were built for arm64e against NativeMetal f884d7ea60213e366d6b3da4d3427ac151b41ad2 with the same Mesa build and pinned, unchanged Rust FFI archive. Each version had a fresh PM4 build. The later probe exit-status option and documentation have no effect on the executable.

| NativeAdrenoMetalV2 | SHA-256 |
| --- | --- |
| main | eb912609e205782f840cea0665a6ce0e14d489da6a90f28b6c8f88f4286660e4 |
| PR | 86c8c4c316896629bc2d84f64b404acb7277fdca6c9bf4e9cefe356f99cbecb8 |

## Conditions

Yoga Slim 7x 83ED, X1E-78-100, 32 GiB, macOS 27.3 26C60, 12 cores. Both tests used the same local 27.3 compatibility kernel with a GPU page-table recycling change and the internal panel at 1472 × 920 logical, 2944 × 1840 physical, 90 Hz. The local boot entry differs from the published default. AC above 80%, unchanged boot arguments, thermal policy and runtime controls. No reboot between builds. Only the Metal bundle changed. Newly launched processes loaded the version under test. Existing desktop processes were left running, so drag results include the same resident compositor. No game-specific code, assets or configurations are included.

The host ran the unmodified upstream run-full-benchmark.sh three times per group using a transport adapter to execute its SSH jobs and authenticate temporary sysctl changes. The Safari step ran from the authorized local Terminal and sampled the moving window to check actual displacement and restoration. Three CPU runs preceded each group's GPU runs. Browser URLs ending in /0 are placeholders from Geekbench 7.1.2. The Browser previously displayed Pre-Release Hardware Blocked for these links. The CLI scores are the evidence here.

## Separate rendering probes

Each run switches from one layer to two RGB10A2 volumes, then compares 65,536 voxels with the generated reference. The second probe schedules an empty notification after a direct IOSurface write. Each process runs 90 iterations, alternating normal submission with enqueue followed by reverse commit. The entry marked disabled was run with NATIVE_METAL_SURFACE_CALLBACK=0 on the candidate. Main and the opt-out each observed 90 early samples per run. The default candidate observed zero. All completion samples were correct.

An Apple M4 on macOS 27.2 26B123 also had zero bad voxels and 90 early samples in each of three runs. A scheduled callback can precede GPU completion under Metal. The optional visibility assertion tests an additional driver policy for this handoff pattern. It does not measure displayed frames or establish a failure on Apple hardware.

The original 21 pixel tests were compared with an available Apple M4 reference using the unmodified comparator and its default tolerance of 2. M1 Max golden images were unavailable. Both groups scored 18/21 against M4 and had identical differences in cases 04, 13 and 17. On the same Yoga all 21 outputs were byte-identical across matched rounds. No case was excluded. The comparison reports are retained, and the original binary images are omitted for privacy.

## Supplemental check of 100 synchronous compute submissions

The OPP11 median increased from 4.74 to 5.58 ms in the original suite. The following separate run held OPP11 over nine fresh launches per build, PR first then main, with NATIVE_METAL_SURFACE_TRACE=1. It is not pooled with the three required runs. No SURFWAIT line appeared in the captured output.

- PR in ms: 6.61, 4.89, 5.99, 5.79, 5.95, 5.77, 4.92, 4.42, 4.95. Median 5.77.
- Main in ms: 4.90, 3.71, 4.87, 4.50, 4.76, 5.69, 5.82, 5.14, 5.66. Median 4.90.

The loop in gpu_microbench.mm dispatches compute and waits for completion. It does not enqueue a scheduled handler. The timing difference repeated, but we have not isolated a cause. The bookkeeping on the common submission path is one candidate to profile. The default DCVS result in the main comparison was 3.56 vs 3.50 ms.

