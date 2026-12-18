# PSP Turing Panel 7.0.22

## USB reconnection and photo refresh
- Periodically checks USB/COM availability and serial-handle health.
- Closes stale handles and retries screen discovery after disconnect/reconnect.
- Rescans the Photos folder every four seconds while the slideshow is active.
- Keeps the current photo when new files are added.

The Rev-A USB transport is unchanged: 115200 baud, RTS/CTS, horizontal orientation, RGB565 little-endian, `DISPLAY_BITMAP` command 197 and 3,840-byte image chunks.

## Validation scope
Local syntax and simulated reconnect/photo-refresh checks passed. Physical disconnect/reconnect and installer testing on Windows with the actual Turing display remain outstanding.
