# Test plan

- LRC parser: metadata tags, offset, centisecond timestamps, multiple timestamps per line, malformed lines, UTF-8 lyrics.
- Timing: stable line selection at boundaries, seek backwards/forwards, pause/resume, end-of-track.
- UI: focus visibility, remote directional navigation, safe-area layout, 60/120 Hz animation behavior.
- Integration: original Spotify ad-block dylib hash unchanged; ad URLs still blocked; bootstrap behavior unchanged; playback, login and navigation still work with LyricaTV disabled and enabled.
