Filtered per-round benchmark records

The two groups are main followed by pr. Values were extracted from the suite logs with fixed field lists.
CPU was run separately on AC after 5 minutes of desktop stabilization. Both groups use the same M152 kernel, with only the user-space plugin switched between logins. Each group has five rounds, with a DCVS run and a locked OPP 11 run per round.
opp.txt records 0, 11 and 0 in execution order. suite.sha256 identifies the upstream control script.
The Safari probe ran in Terminal. Each 15-second run includes 21 intermediate window-position checks.
Only measured timings and window coordinates are included. Screen contents are excluded.
Absolute timestamps, device names, network identifiers, personal paths and unfiltered diagnostics are omitted.
Only selected numeric boot settings are included. A separate local check validates the complete boot configuration.
Individual Geekbench URL query strings are removed. A missing result link is reported separately.
Per-round pixel reports are regenerated from RGBA8 data. No images or binary payloads are exported.
See metrics.csv for numeric values and summary.md for medians and regressions.

Main suite revision 3598990, matched M4 icon input for test 13, tolerance 2.
The pixel process alone used NATIVE_METAL_SINGLE_SAMPLE=0 NM_V2_NPU_OFFLOAD=0 X1E_NPU_DAEMON=1.
Separate default sampling and native icon results are in default-N and default-pairs.
API dispatch profiles are independent of the suite and use default settings.
main Metal executable SHA256 2a0f428e49b26f0a1653f72b7ada20887d83b91f5c5469faf2b9ff74a1252802
pr Metal executable SHA256 d3214c7621eb9268f2620f84881e3de27be4061dd78ee6b5884492d170699ff0
