#!/usr/bin/env python3
"""Renders store assets from the frames integration_test/marketing/ filmed.

In:  build/marketing/frames/<clip>.rgba, <clip>_frames.json, <clip>_still.png
Out: build/marketing/out/
       screenshots/NN_<name>.jpg  App Store cards, 1284x2778 (iphone_65), JPEG 92:
                                  ready for appstore_tools/assets/gamez/iphone_65/
       app_preview.mp4            the App Preview: app footage only, 886x1920,
                                  30 fps, 15-30 s, with sound (see "Sound")
       app_preview_sound.wav      its soundtrack alone, to listen to
       clips/<clip>.mp4           each scene on its card, 1080 wide, for ads/social

With --ipad it reads build/marketing/ipad/frames/ (filmed on a 13-inch iPad)
and writes only build/marketing/ipad/out/screenshots/: 2064x2752 cards, ready
for appstore_tools/assets/<app>/ipad_pro_3gen_129/ (APP_IPAD_PRO_3GEN_129,
the 13-inch iPad slot every iPad app must fill). No iPad preview or clips:
Apple does not require an iPad App Preview.

Copy and colours are in SCENES below, so a new headline is a re-render
(seconds: tool/marketing/marketing.sh --render-only), not a re-shoot.

The card is drawn in the app's Comic Chaos look: the app's own Bangers
lettering, Pow colours, ink outlines and hard shadows.

Needs ffmpeg and Pillow. Run through tool/marketing/marketing.sh.
"""
import json
import math
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[2]
IPAD = "--ipad" in sys.argv[1:]
BASE = ROOT / ("build/marketing/ipad" if IPAD else "build/marketing")
FRAMES = BASE / "frames"
OUT = BASE / "out"
FONT = ROOT / "assets/google_fonts/Bangers-Regular.ttf"

# App Store 6.5" (APP_IPHONE_65), the slot appstore_tools uploads for Quizl,
# or 13" iPad (APP_IPAD_PRO_3GEN_129).
W, H = (2064, 2752) if IPAD else (1284, 2778)
# App Preview for 6.9"/6.5" iPhones, portrait.
PREVIEW_W, PREVIEW_H = 886, 1920

INK = (22, 22, 29)  # tokens.dart: ink
CREAM = (255, 246, 223)  # tokens.dart: cellLight
YELLOW, BLUE, RED, GREEN = (255, 214, 10), (45, 127, 249), (255, 59, 59), (32, 192, 92)

# In store order. The key is the clip name a scene gives FrameRecorder.
SCENES = [
    ("home", {"headline": "100 games. Zero Wi-Fi.", "ground": YELLOW}),
    ("2048", {"headline": "Swipe. Merge. Beat your best.", "ground": BLUE}),
    ("tetris", {"headline": "Arcade classics, freshly inked.", "ground": RED}),
    ("connect_four", {"headline": "Can you beat the AI?", "ground": GREEN}),
]

TOP = round(H * 0.185)  # headline band
BOTTOM = round(H * 0.045)
# Ink as thick on a 2064-wide iPad card as on the phone's 1284.
BEZEL = round(22 * W / 1284)
SHADOW = BEZEL  # the hard comic shadow under the device


def run(*args):
    subprocess.run(args, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)


def load(clip):
    meta = FRAMES / f"{clip}_frames.json"
    if not meta.exists():
        return None
    m = json.loads(meta.read_text())
    ts = m.get("timestampsUs") or []
    # Encode at the rate the frames were really taken, so the clip plays at
    # true speed however slow the capture was.
    m["fps"] = (len(ts) - 1) / ((ts[-1] - ts[0]) / 1e6) if len(ts) > 1 else 10.0
    m["raw"] = FRAMES / f"{clip}.rgba"
    m["still"] = FRAMES / f"{clip}_still.png"
    return m


def layout(src_w, src_h):
    """The screen rectangle on the card: as tall as fits under the headline."""
    sh = H - TOP - BOTTOM - 2 * BEZEL - SHADOW
    sw = round(sh * src_w / src_h / 2) * 2
    x = (W - sw) // 2
    return x, TOP + BEZEL, sw, sh


def ground(color):
    """The card behind the phone: a colour with comic rays and halftone dots."""
    img = Image.new("RGB", (W, H), color)
    over = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    d = ImageDraw.Draw(over)
    cx, cy, r = W / 2, TOP * 0.55, H * 1.5
    n = 28
    for i in range(0, n, 2):
        a0, a1 = 2 * math.pi * i / n, 2 * math.pi * (i + 1) / n
        d.polygon(
            [(cx, cy), (cx + r * math.cos(a0), cy + r * math.sin(a0)),
             (cx + r * math.cos(a1), cy + r * math.sin(a1))],
            fill=(255, 255, 255, 34),
        )
    # Halftone growing toward the bottom corners.
    step = 30
    for y in range(0, H, step):
        for x in range(0, W, step):
            off = step / 2 if (y // step) % 2 else 0
            t = max(abs(x - W / 2) / (W / 2), 0) * (y / H)
            rad = 1 + 7 * t * t
            if rad > 1.6:
                d.ellipse([x + off - rad, y - rad, x + off + rad, y + rad], fill=(*INK, 40))
    img.paste(over, (0, 0), over)
    return img


def headline(img, text):
    """Comic lettering: cream, thick ink outline, hard ink shadow. Two lines."""
    d = ImageDraw.Draw(img)
    text = text.upper()
    margin = round(W * 0.07)
    size = round(TOP * 0.42)
    while True:
        font = ImageFont.truetype(str(FONT), size)
        words, lines, cur = text.split(), [], ""
        for w in words:
            trial = f"{cur} {w}".strip()
            if d.textlength(trial, font=font) <= W - 2 * margin or not cur:
                cur = trial
            else:
                lines.append(cur)
                cur = w
        lines.append(cur)
        if len(lines) <= 2 or size < 60:
            break
        size -= 6
    stroke = max(6, size // 14)
    lead = round(size * 1.02)
    y = (TOP - lead * len(lines)) // 2 + round(size * 0.08)
    for line in lines:
        x = (W - d.textlength(line, font=font)) / 2
        d.text((x + stroke * 1.4, y + stroke * 1.6), line, font=font, fill=INK,
               stroke_width=stroke, stroke_fill=INK)
        d.text((x, y), line, font=font, fill=CREAM, stroke_width=stroke, stroke_fill=INK)
        y += lead


def card(scene, src_w, src_h):
    """The whole card, with a transparent hole where the screen goes.

    It is laid *over* the footage rather than under it: the hole's rounded
    corners then clip the footage's square ones, which a bezel laid over the
    footage cannot do where its outer corner curves away.
    """
    rect = x, y, w, h = layout(src_w, src_h)
    img = ground(scene["ground"]).convert("RGBA")
    headline(img, scene["headline"])
    d = ImageDraw.Draw(img)
    rad = round(w * (0.045 if IPAD else 0.12))  # an iPad's corners are tighter
    outer = [x - BEZEL, y - BEZEL, x + w + BEZEL, y + h + BEZEL]
    d.rounded_rectangle([v + SHADOW for v in outer], radius=rad + BEZEL, fill=(*INK, 255))
    d.rounded_rectangle(outer, radius=rad + BEZEL, fill=(*INK, 255))
    d.rounded_rectangle([x, y, x + w, y + h], radius=rad, fill=(0, 0, 0, 0))
    if IPAD:  # no island: an iPad's camera sits in its bezel
        return img, rect
    # The camera island, so it reads as today's iPhone.
    iw, ih = round(w * 0.3), round(w * 0.085)
    d.rounded_rectangle([x + (w - iw) / 2, y + ih * 0.45, x + (w + iw) / 2, y + ih * 1.45],
                        radius=ih / 2, fill=(*INK, 255))
    return img, rect


def slug(text):
    return re.sub(r"[^a-z0-9]+", "_", text.lower()).strip("_")


def render_still(n, scene, m, front, rect):
    x, y, w, h = rect
    shot = Image.open(m["still"]).convert("RGB").resize((w, h), Image.LANCZOS)
    img = Image.new("RGB", (W, H), INK)
    img.paste(shot, (x, y))
    img.paste(front, (0, 0), front)
    out = OUT / "screenshots" / f"{n:02d}_{slug(scene['headline'])}.jpg"
    img.save(out, quality=92)
    return out


# ── Sound ────────────────────────────────────────────────────────────────────
# The soundtrack is made of two kinds of sound, placed where the film logged
# them (`FrameRecorder.cue`):
#
#   app:<sfx>  what the app itself played at that moment: its Comic Chaos set,
#              assets/sounds/comic/<sfx>.wav, as shipped, at its own level.
#   kit:<id>   a marketing sound for what the app does not sound itself (the
#              finger's touch, a swipe, a Tetris drop, a disc), and the cuts:
#              tool/marketing/sounds/<id>.wav. Made with the local model in the
#              Comic Chaos manner, from the same anchor as Quizl's set; the
#              prompts are in tool/marketing/sounds/README.md.
#
# Kit takes are levelled to -3 dBFS; KIT_GAIN brings each to its tier, under
# the app's own sounds so the game stays the loudest thing on the track.
SR = 44100
APP_SOUNDS = ROOT / "assets/sounds/comic"
KIT_SOUNDS = ROOT / "tool/marketing/sounds"
KIT_GAIN = {  # dB
    "touch": -13,   # -> -16 dBFS, under the app's -14 tap
    "swish": -9,
    "riffle": -5,   # mostly below the phone band, so less quiet
    "thud": -6,
    "plonk": -7,
    "swoop": -6,
}


def read_wav(path):
    """Mono floats from a 16-bit WAV at 44.1 kHz."""
    import array
    import wave
    with wave.open(str(path)) as w:
        if w.getsampwidth() != 2 or w.getframerate() != SR:
            sys.exit(f"{path}: want 16-bit {SR} Hz")
        ch = w.getnchannels()
        data = array.array("h", w.readframes(w.getnframes()))
    if sys.byteorder == "big":
        data.byteswap()
    if ch > 1:
        return [sum(data[i:i + ch]) / ch / 32768 for i in range(0, len(data), ch)]
    return [s / 32768 for s in data]


_cache = {}


def sound(cue):
    kind, _, name = cue.partition(":")
    if cue not in _cache:
        path = (APP_SOUNDS if kind == "app" else KIT_SOUNDS) / f"{name}.wav"
        gain = 10 ** (KIT_GAIN.get(name, 0) / 20) if kind == "kit" else 1.0
        _cache[cue] = [s * gain for s in read_wav(path)] if path.exists() else None
        if _cache[cue] is None:
            print(f"    (no {path.relative_to(ROOT)}: {cue} left out)")
    return _cache[cue]


def video_time(m, t_us):
    """Where a wall-clock moment of filming lands in the encoded video."""
    ts = m["timestampsUs"]
    if t_us <= ts[0]:
        return max(0.0, (t_us - ts[0]) / 1e6 * m["fps"]) / m["fps"]
    for i in range(len(ts) - 1):
        if t_us < ts[i + 1]:
            return (i + (t_us - ts[i]) / (ts[i + 1] - ts[i])) / m["fps"]
    return (len(ts) - 1) / m["fps"]


def clip_cues(m, offset=0.0):
    return [(offset + video_time(m, s["t"]), s["id"]) for s in m.get("sounds", [])]


def write_mix(cues, seconds, out):
    """Mixes [(time, cue)] into a 16-bit mono WAV exactly [seconds] long,
    normalised to -1 dBFS peak: the balance between sounds is set by their
    own levels and KIT_GAIN, the overall level by this, so a video is never
    left at the -14 dBFS of a phone's tap."""
    import array
    import wave
    buf = [0.0] * round(seconds * SR)
    for at, cue in cues:
        x = sound(cue)
        if not x:
            continue
        start = round(at * SR)
        for i, s in enumerate(x[:max(0, len(buf) - start)]):
            buf[start + i] += s
    peak = max(1e-9, max(abs(s) for s in buf))
    scale = 10 ** (-1 / 20) / peak
    pcm = array.array("h", (round(s * scale * 32767) for s in buf))
    if sys.byteorder == "big":
        pcm.byteswap()
    with wave.open(str(out), "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes(pcm.tobytes())
    return out


def duration(path):
    return float(subprocess.run(
        ["ffprobe", "-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", str(path)],
        check=True, capture_output=True, text=True).stdout)


def render_clip(clip, m, front, rect, tmp):
    """The scene on its card, 1080 wide, with its sounds."""
    x, y, w, h = rect
    ov = tmp / f"{clip}_card.png"
    front.save(ov)
    mix = write_mix(clip_cues(m), m["frames"] / m["fps"], tmp / f"{clip}.wav")
    out = OUT / "clips" / f"{clip}.mp4"
    run("ffmpeg", "-y", "-loglevel", "error",
        "-f", "rawvideo", "-pix_fmt", "rgba", "-s", f"{m['width']}x{m['height']}",
        "-framerate", f"{m['fps']:.3f}", "-i", str(m["raw"]),
        "-loop", "1", "-i", str(ov),
        "-i", str(mix),
        "-filter_complex",
        f"[0:v]scale={w}:{h}:flags=lanczos,setsar=1,"
        f"pad={W}:{H}:{x}:{y}:color=0x16161D[s];"
        # shortest=1: the looped card never ends, so the footage must.
        f"[s][1:v]overlay=0:0:shortest=1,"
        f"scale=1080:-2:flags=lanczos,fps=30,format=yuv420p[v]",
        "-map", "[v]", "-map", "2:a", "-c:v", "libx264", "-crf", "20",
        "-c:a", "aac", "-b:a", "192k", "-af", "pan=stereo|c0=c0|c1=c0", "-ar", "48000",
        "-movflags", "+faststart", str(out))
    return out


def render_preview(scenes, tmp):
    """The App Preview: app footage only, end to end, at Apple's 886x1920.

    No card, no headline: Apple asks for footage captured from the app. The
    sound is the app's own plus the marketing kit: the app's start sting to
    open, a slide-whistle swoop on every cut, its victory fanfare to close.
    """
    parts, cues, at = [], [(0.0, "app:start")], 0.0
    for n, (clip, m) in enumerate(scenes):
        part = tmp / f"{clip}_preview.mp4"
        run("ffmpeg", "-y", "-loglevel", "error",
            "-f", "rawvideo", "-pix_fmt", "rgba", "-s", f"{m['width']}x{m['height']}",
            "-framerate", f"{m['fps']:.3f}", "-i", str(m["raw"]),
            "-vf", f"scale={PREVIEW_W}:{PREVIEW_H}:flags=lanczos,setsar=1,fps=30,format=yuv420p",
            "-c:v", "libx264", "-crf", "18", str(part))
        parts.append(part)
        if n:
            cues.append((max(0.0, at - 0.25), "kit:swoop"))
        cues += clip_cues(m, at)
        at += duration(part)
    cues.append((max(0.0, at - 2.0), "app:victory"))
    mix = write_mix(cues, at, tmp / "preview.wav")
    inputs = sum((["-i", str(p)] for p in parts), [])
    concat = "".join(f"[{i}:v]" for i in range(len(parts))) + f"concat=n={len(parts)}:v=1:a=0[v]"
    out = OUT / "app_preview.mp4"
    # Stereo AAC: App Store Connect has refused previews without an audio track.
    run("ffmpeg", "-y", "-loglevel", "error", *inputs, "-i", str(mix),
        "-filter_complex", concat, "-map", "[v]", "-map", f"{len(parts)}:a",
        "-c:v", "libx264", "-profile:v", "high", "-crf", "18", "-r", "30",
        "-c:a", "aac", "-b:a", "256k", "-af", "pan=stereo|c0=c0|c1=c0", "-ar", "48000",
        "-shortest", "-movflags", "+faststart", str(out))
    shutil.copy(mix, OUT / "app_preview_sound.wav")
    return out, duration(out)


def main():
    if not shutil.which("ffmpeg"):
        sys.exit("ffmpeg not found: brew install ffmpeg")
    found = [(clip, scene, load(clip)) for clip, scene in SCENES]
    found = [f for f in found if f[2]]
    if not found:
        sys.exit(f"No frames in {FRAMES}: run tool/marketing/marketing.sh first.")
    for sub in ("screenshots",) if IPAD else ("screenshots", "clips"):
        shutil.rmtree(OUT / sub, ignore_errors=True)
        (OUT / sub).mkdir(parents=True)

    with tempfile.TemporaryDirectory() as t:
        tmp = Path(t)
        for n, (clip, scene, m) in enumerate(found, 1):
            print(f"  {clip}: {m['frames']} frames at {m['fps']:.1f} fps "
                  f"= {m['frames'] / m['fps']:.1f}s")
            front, rect = card(scene, m["width"], m["height"])
            if m["still"].exists():
                print(f"    {render_still(n, scene, m, front, rect).relative_to(ROOT)}")
            if IPAD:
                continue
            print(f"    {render_clip(clip, m, front, rect, tmp).relative_to(ROOT)}")
        if IPAD:
            return
        out, dur = render_preview([(c, m) for c, _, m in found], tmp)
        print(f"  {out.relative_to(ROOT)}: {dur:.1f}s")
        if not 15 <= dur <= 30:
            print("  NOTE: App Previews must run 15-30 s; change the scenes' lengths.")


if __name__ == "__main__":
    main()
