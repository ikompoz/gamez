#!/usr/bin/env python3
"""Builds the marketing sounds (<id>.wav here) from the model takes in takes/.

    PYTHON=~/Work/sfx-lab/.venv/bin/python
    $PYTHON tool/marketing/sounds/build.py          # writes tool/marketing/sounds/<id>.wav

Deterministic: the same takes give the same files, byte for byte. Each take is
kept as recorded apart from what it needs (the ui-sound-sets method): skip a
quiet lead-in, a low-pass on a take that is mostly hiss, trim to its length,
3 ms fade in, fade out, 80 Hz high-pass, peak -3 dBFS. The renderer
(tool/marketing/render.py, KIT_GAIN) sets each one's level on the video.

Needs numpy and scipy.
"""
from pathlib import Path

import numpy as np
from scipy.io import wavfile
from scipy.signal import butter, sosfilt

HERE = Path(__file__).resolve().parent
SR = 44100

# id: (take, skip s, length ms, low-pass Hz or None)
SOUNDS = {
    "touch": ("touch_t4.wav", 0.0, 120, None),
    "swish": ("swish_t4.wav", 0.0, 400, None),
    "riffle": ("riffle_t2.wav", 0.008, 220, 4500),
    "thud": ("thud_t1.wav", 0.0, 260, None),
    "plonk": ("plonk_t1.wav", 0.0, 240, None),
    "swoop": ("swoop_t3.wav", 0.03, 540, None),
}


def build(take, skip, ms, lowpass):
    sr, x = wavfile.read(HERE / "takes" / take)
    assert sr == SR, take
    x = x.astype(np.float64) / 32768
    if x.ndim == 2:
        x = x.mean(axis=1)
    x = x[int(skip * SR):]
    x = sosfilt(butter(2, 80, "high", fs=SR, output="sos"), x)
    if lowpass:
        x = sosfilt(butter(4, lowpass, "low", fs=SR, output="sos"), x)
    n = int(ms / 1000 * SR)
    x = np.concatenate([x[:n], np.zeros(max(0, n - len(x)))])
    fi, fo = int(0.003 * SR), int((0.02 if ms < 300 else 0.06) * SR)
    x[:fi] *= np.linspace(0, 1, fi)
    x[-fo:] *= np.linspace(1, 0, fo)
    x[-1] = 0
    x *= 10 ** (-3 / 20) / max(1e-9, np.abs(x).max())
    return np.round(x * 32767).astype(np.int16)


def main():
    for sid, spec in SOUNDS.items():
        wavfile.write(HERE / f"{sid}.wav", SR, build(*spec))
        print(f"{sid}.wav  {spec[2]} ms  from takes/{spec[0]}")


if __name__ == "__main__":
    main()
