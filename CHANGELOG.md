# Changelog

## 7.0.22
- Adds periodic USB/COM presence checks rather than relying only on the serial object's `is_open` flag.
- Closes stale serial handles when the display disappears or the COM handle becomes unhealthy, then retries discovery.
- Rescans the Photos folder every four seconds while the slideshow is active.
- Keeps the tested Rev-A packet format, baud rate, RTS/CTS, orientation, RGB565 byte order and 3,840-byte image chunks unchanged.
- USB reconnection was simulated locally; a physical Windows/Turing test is still required.

## 7.0.21
- Makes the photo slideshow immersive at 480×320, with a compact footer clock.
- Preserves original photo brightness.
- Keeps `Fotos/` and `Recordatorios/` beside `main.py` and preserves them during updates.

## 7.0.20
- Adds app-local `Fotos/` and `Recordatorios/` folders.
- Adds non-destructive migration from previous default locations.
- Installer preserves user folders and reuses a valid Python 3.11 virtual environment.
- Adds `Ctrl+0` to toggle Spanish / English.
