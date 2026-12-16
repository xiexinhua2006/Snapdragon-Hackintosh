# Photos launch and sidebar observations

On the same active, unlocked Color LCD desktop, each launch was requested via open -b com.apple.Photos. The monitor checked for the same PID for 12 seconds and counted new Photos diagnostic reports. A successful instance was asked to terminate before the next trial. Launch survival alone does not establish correct rendering.

| Metal build | 1 | 2 | 3 | Alive at 12 s | New reports |
| --- | ---: | ---: | ---: | ---: | ---: |
| main | 1.00 s | 1.00 s | 1.00 s | 0/3 | 3 |
| PR on | 12.04 s | 12.33 s | 12.06 s | 3/3 | 0 |

All three baseline reports contained EXC_BREAKPOINT in the same path through PXGView _updateMetalView, MTKView setColorPixelFormat:atIndex: and CAMetalLayer setPixelFormat:. An earlier separate baseline check during a locked session also exited 3/3 and is excluded here. In an ordinary probe process outside Photos, both builds accepted format 80 and rejected 552 and 554 on all three launches. P3 was available in both.

On a separate PR launch, Photos and WindowServer mapped the installed candidate binary. For three paced Collections → Library cycles we checked the selected sidebar row and the return of colored content. All three returned, with first observed content recovery around 1.694 / 2.571 / 1.596 s after the remote click. Measurements include screen sharing, polling and compositing. They are neither input latency at the panel nor proof of HDR accuracy. During an earlier quicker sequence one attempted return still showed the Collections content at the check. Startup on main did not reach this UI, so no comparable main sidebar times exist. No claim about editing, full HDR fidelity or eliminating all stalls.

## Interpreting the performance changes

- OPP11 vector bandwidth fell 4.49%. Both tests read back 0 → 11 → 0. The median timed loop went from 30.45 to 31.88 ms for 16 × 128 MB. The ranges overlap (66.96–77.92 vs 66.71–74.82 GB/s), while DCVS went up 1.26%. Both builds reported the same vector PSO width. The short benchmark does not request the Photos XR path. A specific cause has not been isolated, and a regression cannot be excluded.
- Safari 1% low fell 6.07%. At 1,346–1,348 samples the statistic uses the slowest 13 intervals. The longest interval in each run increased from 16.73 / 17.28 / 16.73 to 27.84 / 25.76 / 25.67 ms. The two latter spikes were at sample 9. The proportion above 16 ms was 0.074% at the median in both groups. These rare long callbacks depress the tail measure even with similar average rates. Screen sharing and background scheduling are potential confounders. No frames have been trimmed.
