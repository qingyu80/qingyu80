#!/usr/bin/env python3
"""Generate launcher icons (cream character with sunglasses on a blue sky)."""
import pathlib
from PIL import Image, ImageDraw

SIZES = {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}
BASE = pathlib.Path(__file__).parent / "app/src/main/res"


def draw(size: int) -> Image.Image:
    s = size * 4  # supersample
    img = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    # sky background, rounded
    d.rounded_rectangle([0, 0, s, s], radius=s * 0.22, fill=(143, 216, 255, 255))
    d.ellipse([s * .62, s * .06, s * .94, s * .38], fill=(255, 211, 77, 255))      # sun
    d.rectangle([0, s * .78, s, s], fill=(125, 138, 148, 255))                      # road
    d.rectangle([0, s * .78, s, s * .83], fill=(105, 185, 111, 255))                # grass
    # bike wheels
    for cx in (s * .30, s * .72):
        d.ellipse([cx - s * .13, s * .58, cx + s * .13, s * .84], outline=(43, 58, 66, 255), width=int(s * .035))
        d.ellipse([cx - s * .02, s * .69, cx + s * .02, s * .73], fill=(43, 58, 66, 255))
    # frame
    d.line([(s * .30, s * .71), (s * .47, s * .52), (s * .66, s * .52), (s * .51, s * .71), (s * .30, s * .71)],
           fill=(230, 69, 69, 255), width=int(s * .04), joint="curve")
    d.line([(s * .66, s * .52), (s * .72, s * .71)], fill=(230, 69, 69, 255), width=int(s * .04))
    # head
    d.ellipse([s * .30, s * .10, s * .68, s * .48], fill=(255, 248, 234, 255))
    d.ellipse([s * .30, s * .10, s * .42, s * .22], fill=(255, 217, 194, 255))      # ear
    d.ellipse([s * .56, s * .10, s * .68, s * .22], fill=(255, 217, 194, 255))
    # sunglasses
    d.rounded_rectangle([s * .33, s * .24, s * .48, s * .35], radius=s * .04, fill=(29, 38, 44, 255))
    d.rounded_rectangle([s * .51, s * .24, s * .66, s * .35], radius=s * .04, fill=(29, 38, 44, 255))
    d.rectangle([s * .47, s * .27, s * .52, s * .30], fill=(29, 38, 44, 255))
    d.ellipse([s * .56, s * .36, s * .65, s * .42], fill=(255, 182, 193, 255))      # blush
    d.arc([s * .44, s * .33, s * .60, s * .47], start=15, end=140, fill=(138, 90, 59, 255), width=int(s * .02))
    # scarf
    d.line([(s * .34, s * .46), (s * .16, s * .52)], fill=(230, 69, 69, 255), width=int(s * .05))
    return img.resize((size, size), Image.LANCZOS)


if __name__ == "__main__":
    for density, size in SIZES.items():
        out = BASE / f"mipmap-{density}"
        out.mkdir(parents=True, exist_ok=True)
        draw(size).save(out / "ic_launcher.png")
        print(out / "ic_launcher.png", size)
