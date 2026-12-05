#!/usr/bin/env python3

import json
import subprocess
import time


def hyprctl(*args: str) -> str:
    return subprocess.check_output(["hyprctl", *args], text=True, stderr=subprocess.DEVNULL)


def monitor_rectangles() -> list[tuple[float, float, float, float]]:
    monitors = json.loads(hyprctl("-j", "monitors"))
    return [
        (m["x"], m["y"], m["width"], m["height"])
        for m in monitors
        if m.get("active", True)
    ]


def in_top_right(x: float, y: float, rects: list[tuple[float, float, float, float]], margin: int) -> bool:
    return any(x >= mx + width - margin and y <= my + margin for mx, my, width, _ in rects)


def main() -> None:
    rects = monitor_rectangles()
    last_refresh = time.monotonic()
    armed = True
    while True:
        try:
            now = time.monotonic()
            if now - last_refresh >= 5:
                rects = monitor_rectangles()
                last_refresh = now
            cursor = json.loads(hyprctl("-j", "cursorpos"))
            x, y = cursor["x"], cursor["y"]
            if armed and in_top_right(float(x), float(y), rects, 12):
                time.sleep(0.15)
                cursor = json.loads(hyprctl("-j", "cursorpos"))
                x, y = cursor["x"], cursor["y"]
                if in_top_right(float(x), float(y), rects, 12):
                    hyprctl("eval", 'hl.plugin.scrolloverview.overview("toggle all")')
                    armed = False
            elif not armed and not in_top_right(float(x), float(y), rects, 40):
                armed = True
        except (OSError, subprocess.CalledProcessError, json.JSONDecodeError, KeyError, TypeError, ValueError):
            pass
        time.sleep(0.1)


if __name__ == "__main__":
    main()
