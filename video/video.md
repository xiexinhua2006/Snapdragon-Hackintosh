# CDSP handover and video sessions

Yoga Slim 7x 83ED, 32 GiB, macOS 27.3 26C60. The two builds share the same XNU, USB4 configuration, video daemon and Native Metal bundle. Main uses the CDSP source at c0d3d98. The second build changes only the CDSP proxy release in 8fc4b0a. The boot clock value is generated at launch. Both runs used wired Ethernet. Wi-Fi associated only on the second boot.

Run three pairs at the login window before the automatic CDSP startup and three after it reaches stage 11. Leave the normal startup guard and its VPU readiness checks intact. Record the encoder and decoder counts before and after each process.

~~~sh
xcrun clang++ -O2 -std=c++17 -fobjc-arc video_probe.mm -framework VideoToolbox -framework Foundation -framework CoreVideo -framework CoreMedia -o probe
sysctl -n debug.x1e_cdsp_pas debug.x1e_vpu_status
./probe h264
sysctl -n debug.x1e_vpu_status
./probe HEVC
sysctl -n debug.x1e_vpu_status debug.x1e_cdsp_pas
~~~

Each invocation uses six synthetic 640 x 384 NV12 frames. Require both hardware flags, six callbacks in each direction, two luma samples per decoded frame within tolerance, and a count increase of six on each engine. A decoder can report a hardware session before a subsequent error. The hardware_decode_requested column reports whether the session reached the positive hardware property check. A zero also covers creation failure. No third-party footage or private data is required.

After CDSP startup, main passed 0 of 6 pairs of encoder/decoder sessions. The patched driver passed all 6. The VPU status remained ready even on failed runs. This is a functional comparison on one machine with one boot per build. Power draw, battery life and behavior with the VPU disabled were not measured.
