#!/usr/bin/env python3
"""Wake the guest display and run the shutdown+relaunch sequence in one shot
(no analysis pauses — Energy Saver re-sleeps in minutes)."""

import subprocess
import sys
import time

sys.path.insert(0, "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/recomp/tools/goldencap")
from adb import Qmp, mouse_move, mouse_button, click  # noqa: E402

G = "/Users/mitch/Developer/forge.mitch.science/hwh-decompiled/golden/macos9"


def shot(q, name, crop=None):
    p = f"{G}/sessions/{name}.ppm"
    q.screendump(p)
    from PIL import Image
    im = Image.open(p)
    if crop:
        im.crop(crop).save(f"{G}/sessions/{name}.png")
    else:
        im.save(f"{G}/sessions/{name}.png")
    print(f"shot {name}")


def wake(q):
    # poke until two consecutive frames differ (display awake)
    import os
    from PIL import Image, ImageChops
    import numpy as np
    for attempt in range(8):
        p1, p2 = f"{G}/sessions/w_a.ppm", f"{G}/sessions/w_b.ppm"
        q.screendump(p1)
        mouse_move(q, 2, 0)
        mouse_move(q, -2, 0)
        time.sleep(0.6)
        q.screendump(p2)
        a = np.array(Image.open(p1).convert("RGB"))
        b = np.array(Image.open(p2).convert("RGB"))
        if np.abs(a.astype(int) - b.astype(int)).sum() > 1000:
            print(f"awake after {attempt} pokes")
            return True
        # stronger stimulus
        mouse_button(q, 1)
        time.sleep(0.05)
        mouse_button(q, 0)
        q.key("esc")
        time.sleep(1.5)
    return False


def main():
    q = Qmp()
    if not wake(q):
        print("FAILED to wake display")
        sys.exit(1)

    # Special menu → Shut Down (last item). Click menu, dump, then click item.
    click(q, 240, 7)
    time.sleep(1.2)
    shot(q, "sd_menu", crop=(150, 0, 460, 380))
    print("menu open — now click Shut Down (last item).")
    q.close()


if __name__ == "__main__":
    main()
