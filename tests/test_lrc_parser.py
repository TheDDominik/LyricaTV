"""Reference tests for the Objective-C LTVLRCParser implementation."""
import re

PATTERN = re.compile(r"\[(\d{1,3}):(\d{2})(?:\.(\d{1,3}))?\]")

def parse(source):
    out = []
    for raw in source.splitlines():
        line = raw.strip()
        if not line:
            continue
        matches = list(PATTERN.finditer(line))
        if not matches:
            continue
        lyric = line[matches[-1].end():].strip()
        for m in matches:
            fraction = float("0." + m.group(3)) if m.group(3) else 0.0
            out.append((int(m.group(1))*60 + int(m.group(2)) + fraction, lyric))
    return sorted(out)

def test_multiple_timestamps_and_order():
    assert parse("[00:02.50]second\n[00:01.00][00:03.00]first") == [
        (1.0, "first"), (2.5, "second"), (3.0, "first")
    ]

def test_metadata_and_empty_lines_ignored():
    assert parse("[ar:Artist]\n[ti:Title]\n\n[00:00.00]hello") == [(0.0, "hello")]

if __name__ == "__main__":
    test_multiple_timestamps_and_order()
    test_metadata_and_empty_lines_ignored()
    print("LRC parser reference tests: PASS")
