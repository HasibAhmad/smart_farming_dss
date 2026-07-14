"""
Regenerate brand asset PNGs from sources. Idempotent.

  - assets/illustrations/paper_grain.png  (procedural noise)
  - assets/store/icon/icon.png            (wheat sheaf on paper, 1024x1024)
  - assets/store/icon/icon_foreground.png (wheat sheaf on transparent, 1024x1024)
  - assets/store/icon/icon_background.png (solid #2F5D3A, 1024x1024)
  - assets/store/icon/splash.png          (wheat sheaf on green, 1024x1024)

Run from repo root:
    python scripts/regen_brand_assets.py paper_grain
    python scripts/regen_brand_assets.py icons
    python scripts/regen_brand_assets.py all
"""

from __future__ import annotations

import argparse
import os
import random
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent

# ---------------------------------------------------------------------------
# Paper grain (procedural noise -> PNG)
# ---------------------------------------------------------------------------

def regen_paper_grain(out: Path = REPO / "assets/illustrations/paper_grain.png",
                      size: int = 220, seed: int = 42) -> None:
    from PIL import Image

    rng = random.Random(seed)
    img = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    px = img.load()
    # Two-octave value noise with warm-tinted output. Matches the
    # color matrix in styles/tokens.css `--grain` definition:
    # red~0.42 green~0.36 blue~0.20, alpha out ~0.08.
    base_r, base_g, base_b = 107, 92, 51       # 0.42, 0.36, 0.20 * 255
    max_a = int(0.32 * 255)                    # bumped above 0.08 so the
                                               # texture is visible at the
                                               # caller's 0.35 layer-opacity.
    for y in range(size):
        for x in range(size):
            n = rng.random() * 0.6 + rng.random() * 0.4
            a = int(max_a * n)
            px[x, y] = (base_r, base_g, base_b, a)
    out.parent.mkdir(parents=True, exist_ok=True)
    img.save(out, format="PNG")
    print(f"wrote {out.relative_to(REPO)}  {size}x{size}")


# ---------------------------------------------------------------------------
# Brand icons (wheat sheaf SVG -> PNG via svglib + reportlab)
# ---------------------------------------------------------------------------
#
# Phase B note: cairosvg was the original choice but its libcairo runtime
# isn't bundled on stock Windows Python installs. Switched to svglib +
# reportlab (pure-Python). svglib doesn't render <linearGradient>, so the
# script preprocesses the SVG to substitute the wheat-amber gradient with
# a solid mid-tone (#c8973f) before parsing.

def regen_icons(force_install: bool = False) -> None:
    try:
        from svglib.svglib import svg2rlg  # noqa: F401
        from reportlab.graphics import renderPM  # noqa: F401
    except ImportError:
        print("svglib + reportlab not installed. Install with:")
        print("  python -m pip install svglib reportlab")
        if not force_install:
            sys.exit(2)
        os.system(
            f'"{sys.executable}" -m pip install svglib reportlab'
        )
        from svglib.svglib import svg2rlg  # noqa: F401,F811
        from reportlab.graphics import renderPM  # noqa: F401,F811

    # Force the native C-extension backend; rlPyCairo (the 4.x default)
    # requires libcairo at runtime which is unreliable on Windows.
    from reportlab import rl_config
    rl_config.renderPMBackend = "_renderPM"

    from svglib.svglib import svg2rlg
    from reportlab.graphics import renderPM
    from PIL import Image
    from io import BytesIO
    import tempfile

    src_svg = REPO / "assets/illustrations/wheat_sheaf.svg"
    if not src_svg.exists():
        sys.exit(f"missing {src_svg}")
    svg_text = src_svg.read_text(encoding="utf-8")

    # svglib doesn't support <linearGradient> — replace fill="url(#grain)"
    # with the wheat-amber midpoint between #e8b860 (top) and #a8761e (bottom).
    # Average lands near #c8973f.
    flattened = svg_text.replace('fill="url(#grain)"', 'fill="#c8973f"')
    tmp = tempfile.NamedTemporaryFile(
        delete=False, suffix=".svg", mode="w", encoding="utf-8"
    )
    tmp.write(flattened)
    tmp.close()

    # Field green from the Earthy palette (matches AppTheme primary).
    GREEN = (0x2F, 0x5D, 0x3A, 255)
    PAPER = (0xF6, 0xEF, 0xE2, 255)

    def render_sheaf(target_px: int, scale: float) -> Image.Image:
        """Render wheat_sheaf.svg into a target_px square, sheaf occupies
        roughly `scale` of the canvas, centered."""
        sheaf_px = int(target_px * scale)
        drawing = svg2rlg(tmp.name)
        # Scale the drawing — its native size is 72x84.
        sx = (sheaf_px * 4) / drawing.width
        sy = sx
        drawing.width *= sx
        drawing.height *= sy
        drawing.scale(sx, sy)
        png_bytes = renderPM.drawToString(drawing, fmt="PNG")
        sheaf = Image.open(BytesIO(png_bytes)).convert("RGBA")
        # _renderPM fills the bounding box with opaque white. Strip that:
        # pixels with R,G,B all >=248 become transparent so we get a clean
        # sheaf silhouette with anti-aliased edges preserved.
        px = sheaf.load()
        for yy in range(sheaf.height):
            for xx in range(sheaf.width):
                r, g, b, a = px[xx, yy]
                if r >= 248 and g >= 248 and b >= 248:
                    px[xx, yy] = (r, g, b, 0)
        sheaf = sheaf.resize(
            (sheaf_px, int(sheaf.height * (sheaf_px / sheaf.width))),
            Image.LANCZOS,
        )
        canvas = Image.new("RGBA", (target_px, target_px), (0, 0, 0, 0))
        x = (target_px - sheaf.width) // 2
        y = (target_px - sheaf.height) // 2
        canvas.alpha_composite(sheaf, (x, y))
        return canvas

    icon_dir = REPO / "assets/store/icon"
    icon_dir.mkdir(parents=True, exist_ok=True)

    # 1) icon.png: wheat sheaf on paper background, 1024x1024
    paper_canvas = Image.new("RGBA", (1024, 1024), PAPER)
    paper_canvas.alpha_composite(render_sheaf(1024, 0.62))
    paper_canvas.save(icon_dir / "icon.png")
    print("wrote assets/store/icon/icon.png  1024x1024 (paper bg)")

    # 2) icon_foreground.png: wheat sheaf on transparent, 1024x1024
    fg = Image.new("RGBA", (1024, 1024), (0, 0, 0, 0))
    fg.alpha_composite(render_sheaf(1024, 0.66))
    fg.save(icon_dir / "icon_foreground.png")
    print("wrote assets/store/icon/icon_foreground.png  1024x1024 (transparent)")

    # 3) icon_background.png: solid green 1024x1024
    bg = Image.new("RGBA", (1024, 1024), GREEN)
    bg.save(icon_dir / "icon_background.png")
    print("wrote assets/store/icon/icon_background.png  1024x1024 (#2F5D3A)")

    # 4) splash.png: wheat sheaf on green, 1024x1024 — sheaf re-colored white
    splash = Image.new("RGBA", (1024, 1024), GREEN)
    sheaf = render_sheaf(1024, 0.55)
    px = sheaf.load()
    for y in range(sheaf.height):
        for x in range(sheaf.width):
            r, g, b, a = px[x, y]
            if a > 8:
                px[x, y] = (255, 255, 255, a)
    splash.alpha_composite(sheaf)
    splash.save(icon_dir / "splash.png")
    print("wrote assets/store/icon/splash.png  1024x1024 (green bg + white sheaf)")


# ---------------------------------------------------------------------------
# Per-crop emblem SVGs (Phase 17C)
# ---------------------------------------------------------------------------
#
# Each emblem is a 64x64 viewBox SVG with solid fills (no gradients) so it
# renders cleanly through flutter_svg. Markup mirrors the design bundle's
# `screens/primitives.jsx` `CropEmblem` component.

CROP_COLORS = {
    "wheat":      {"base": "#d99a3a", "dark": "#8a5a18", "leaf": "#6b8a52"},
    "rice":       {"base": "#c0b07a", "dark": "#7a6932", "leaf": "#6b8a52"},
    "maize":      {"base": "#e8b860", "dark": "#9a6a18", "leaf": "#558a3e"},
    "barley":     {"base": "#cda561", "dark": "#85631b", "leaf": "#7a9a55"},
    "cotton":     {"base": "#f3e9d6", "dark": "#a99875", "leaf": "#6b8a52"},
    "potato":     {"base": "#a87a4a", "dark": "#5a3a18", "leaf": "#558a3e"},
    "onion":      {"base": "#c8755a", "dark": "#7a3a22", "leaf": "#558a3e"},
    "tomato":     {"base": "#b65a2e", "dark": "#7a3018", "leaf": "#558a3e"},
    "soybean":    {"base": "#9aa055", "dark": "#525a25", "leaf": "#3f5d2a"},
    "mung":       {"base": "#7a8a3a", "dark": "#3f4a18", "leaf": "#3f5d2a"},
    "sesame":     {"base": "#cdb585", "dark": "#8a6a32", "leaf": "#6b8a52"},
    "saffron":    {"base": "#b65a8e", "dark": "#5a1838", "leaf": "#6b8a52"},
    "grape":      {"base": "#6e3a6a", "dark": "#3f1a3a", "leaf": "#558a3e"},
    "apple":      {"base": "#9b3a2a", "dark": "#5a1810", "leaf": "#558a3e"},
    "pomegranate":{"base": "#a13a32", "dark": "#5a1818", "leaf": "#558a3e"},
    "almond":     {"base": "#c8b585", "dark": "#7a623a", "leaf": "#6b8a52"},
    "alfalfa":    {"base": "#6b8a52", "dark": "#3f5d2a", "leaf": "#3f5d2a"},
    "cumin":      {"base": "#a87a3a", "dark": "#5a3a18", "leaf": "#7a9a55"},
    "asafoetida": {"base": "#b89055", "dark": "#6a4a18", "leaf": "#7a9a55"},
    "sugarcane":  {"base": "#9bb05a", "dark": "#5a6a25", "leaf": "#3f5d2a"},
}


def _wheat_glyph(c):
    rows = "\n  ".join(
        f'<g transform="translate(0 {y})">\n'
        f'    <ellipse cx="26" cy="0" rx="5" ry="3.5" fill="{c["base"]}"/>\n'
        f'    <ellipse cx="38" cy="0" rx="5" ry="3.5" fill="{c["base"]}"/>\n'
        f'    <path d="M22 -4 L18 -8 M42 -4 L46 -8" stroke="{c["dark"]}" '
        f'stroke-width="1.2" stroke-linecap="round"/>\n'
        f'  </g>'
        for y in (14, 23, 32, 41)
    )
    return (
        f'<path d="M32 8v50" stroke="{c["dark"]}" stroke-width="2"/>\n  '
        + rows
    )


def _rice_glyph(c):
    grains = []
    for y in (16, 24, 32, 40, 48):
        dx = (56 - y) * 0.3
        cxL, cxR = 32 - dx, 32 + dx
        grains.append(
            f'  <ellipse cx="{cxL:g}" cy="{y}" rx="2.5" ry="1.4" '
            f'fill="{c["base"]}" transform="rotate(-12 {cxL:g} {y})"/>\n'
            f'  <ellipse cx="{cxR:g}" cy="{y}" rx="2.5" ry="1.4" '
            f'fill="{c["base"]}" transform="rotate(12 {cxR:g} {y})"/>'
        )
    grains_block = "\n".join(grains)
    return (
        f'<path d="M12 56C20 30 28 20 32 12 36 20 44 30 52 56" fill="none" '
        f'stroke="{c["leaf"]}" stroke-width="2.4" stroke-linecap="round"/>\n'
        + grains_block
    )


def _maize_glyph(c):
    husk = (
        f'<path d="M32 8C24 10 22 28 24 50C28 52 36 52 40 50C42 28 40 10 32 8Z" '
        f'fill="{c["base"]}"/>'
    )
    kernels = []
    for r in range(6):
        for i in range(4):
            kernels.append(
                f'  <circle cx="{26 + i*4}" cy="{16 + r*6}" r="1.6" '
                f'fill="{c["dark"]}" opacity="0.55"/>'
            )
    leaves = (
        f'<path d="M22 14 L10 4 M42 14 L54 4" stroke="{c["leaf"]}" '
        f'stroke-width="3" stroke-linecap="round" fill="none"/>'
    )
    return husk + "\n" + "\n".join(kernels) + "\n  " + leaves


def _cotton_glyph(c):
    return (
        f'<circle cx="32" cy="32" r="14" fill="{c["base"]}"/>\n'
        f'  <circle cx="22" cy="26" r="9" fill="{c["base"]}"/>\n'
        f'  <circle cx="42" cy="26" r="9" fill="{c["base"]}"/>\n'
        f'  <circle cx="32" cy="20" r="9" fill="{c["base"]}"/>\n'
        f'  <path d="M28 38 L20 50 M36 38 L44 50 M32 40 V54" '
        f'stroke="{c["dark"]}" stroke-width="1.5" stroke-linecap="round"/>\n'
        f'  <path d="M22 50 Q24 46 26 50 M42 50 Q40 46 38 50" '
        f'fill="{c["leaf"]}"/>'
    )


def _round_fruit_glyph(c, with_seeds=False):
    body = (
        f'<circle cx="32" cy="36" r="20" fill="{c["base"]}"/>\n'
        f'  <path d="M32 16 Q26 10 22 12 Q28 14 30 18 Q26 14 22 18 Q30 16 '
        f'32 20 Q34 16 42 18 Q38 14 34 18 Q36 14 42 12 Q38 10 32 16Z" '
        f'fill="{c["leaf"]}"/>'
    )
    if with_seeds:
        seeds = (
            f'\n  <g fill="{c["dark"]}" opacity="0.4">\n'
            f'    <circle cx="28" cy="34" r="1.6"/>\n'
            f'    <circle cx="34" cy="32" r="1.6"/>\n'
            f'    <circle cx="38" cy="38" r="1.6"/>\n'
            f'    <circle cx="30" cy="42" r="1.6"/>\n'
            f'  </g>'
        )
        return body + seeds
    return body


def _grape_glyph(c):
    coords = [(26,28),(34,28),(42,28),(22,36),(30,36),(38,36),
              (26,44),(34,44),(30,52)]
    grapes = "\n".join(
        f'  <circle cx="{x}" cy="{y}" r="5" fill="{c["base"]}" '
        f'stroke="{c["dark"]}" stroke-width="0.7"/>'
        for x, y in coords
    )
    leaf = (
        f'  <path d="M26 22 Q14 14 12 8 Q22 12 30 22" fill="{c["leaf"]}"/>'
    )
    return grapes + "\n" + leaf


def _potato_glyph(c):
    body = f'<ellipse cx="32" cy="38" rx="18" ry="14" fill="{c["base"]}"/>'
    dots = (
        f'\n  <g fill="{c["dark"]}" opacity="0.45">\n'
        f'    <circle cx="24" cy="34" r="1.4"/>\n'
        f'    <circle cx="36" cy="36" r="1.4"/>\n'
        f'    <circle cx="30" cy="42" r="1.4"/>\n'
        f'    <circle cx="40" cy="32" r="1.4"/>\n'
        f'  </g>'
    )
    return body + dots


def _onion_glyph(c):
    return (
        f'<ellipse cx="32" cy="38" rx="18" ry="14" fill="{c["base"]}"/>\n'
        f'  <path d="M22 30 Q32 22 42 30" stroke="{c["dark"]}" '
        f'fill="none" stroke-width="1"/>\n'
        f'  <path d="M28 32 Q32 18 36 32" stroke="{c["leaf"]}" '
        f'stroke-width="2" fill="none"/>'
    )


def _bean_glyph(c):
    return (
        f'<ellipse cx="22" cy="36" rx="9" ry="6" fill="{c["base"]}" '
        f'transform="rotate(-20 22 36)"/>\n'
        f'  <ellipse cx="36" cy="40" rx="9" ry="6" fill="{c["base"]}" '
        f'transform="rotate(15 36 40)"/>\n'
        f'  <ellipse cx="42" cy="26" rx="9" ry="6" fill="{c["base"]}" '
        f'transform="rotate(-30 42 26)"/>\n'
        f'  <path d="M14 40 L8 50 M44 32 L50 22" stroke="{c["leaf"]}" '
        f'stroke-width="2" stroke-linecap="round"/>'
    )


def _sesame_glyph(c):
    rows = "\n  ".join(
        f'<g><ellipse cx="22" cy="{y}" rx="6" ry="2.6" fill="{c["base"]}"/>'
        f'<ellipse cx="42" cy="{y}" rx="6" ry="2.6" fill="{c["base"]}"/></g>'
        for y in (16, 22, 28, 34, 40, 46)
    )
    return (
        f'<path d="M32 56V14" stroke="{c["dark"]}" stroke-width="2"/>\n  '
        + rows
        + f'\n  <circle cx="32" cy="12" r="3" fill="{c["dark"]}"/>'
    )


def _saffron_glyph(c):
    return (
        f'<path d="M20 50 Q32 20 44 50" fill="{c["base"]}"/>\n'
        f'  <path d="M26 30 L20 14 M32 26 V10 M38 30 L44 14" '
        f'stroke="{c["dark"]}" stroke-width="2.4" stroke-linecap="round"/>'
    )


def _almond_glyph(c):
    return (
        f'<ellipse cx="32" cy="34" rx="14" ry="20" fill="{c["base"]}"/>\n'
        f'  <path d="M32 16 Q24 30 32 50 Q40 30 32 16Z" '
        f'fill="{c["dark"]}" opacity="0.25"/>'
    )


def _alfalfa_glyph(c):
    parts = []
    for x, y in [(20,30),(32,22),(44,30),(24,42),(40,42),(32,50)]:
        parts.append(
            f'  <g>\n'
            f'    <circle cx="{x-3}" cy="{y}" r="3.5" fill="{c["base"]}"/>\n'
            f'    <circle cx="{x+3}" cy="{y}" r="3.5" fill="{c["base"]}"/>\n'
            f'    <circle cx="{x}" cy="{y-3}" r="3.5" fill="{c["base"]}"/>\n'
            f'  </g>'
        )
    return "\n".join(parts)


def _sugarcane_glyph(c):
    bars = "\n  ".join(
        f'<rect x="{x}" y="8" width="6" height="48" fill="{c["base"]}"/>'
        for x in (20, 28, 36)
    )
    bands = "\n  ".join(
        f'<line x1="18" y1="{y}" x2="44" y2="{y}" stroke="{c["dark"]}" '
        f'stroke-width="1.2"/>'
        for y in (14, 22, 30, 38, 46)
    )
    return bars + "\n  " + bands


def _asafoetida_glyph(c):
    spokes = []
    for i in range(5):
        a = (i - 2) * 22
        spokes.append(
            f'  <g transform="translate(32 20) rotate({a})">\n'
            f'    <line x1="0" y1="0" x2="0" y2="-12" stroke="{c["dark"]}" '
            f'stroke-width="1.2"/>\n'
            f'    <circle cx="0" cy="-13" r="3" fill="{c["base"]}"/>\n'
            f'  </g>'
        )
    return (
        f'<path d="M32 56 V20" stroke="{c["dark"]}" stroke-width="2"/>\n'
        + "\n".join(spokes)
    )


GLYPH_BUILDERS = {
    "wheat":      _wheat_glyph,
    "barley":     _wheat_glyph,
    "rice":       _rice_glyph,
    "maize":      _maize_glyph,
    "cotton":     _cotton_glyph,
    "tomato":     lambda c: _round_fruit_glyph(c, with_seeds=False),
    "apple":      lambda c: _round_fruit_glyph(c, with_seeds=False),
    "pomegranate":lambda c: _round_fruit_glyph(c, with_seeds=True),
    "grape":      _grape_glyph,
    "potato":     _potato_glyph,
    "onion":      _onion_glyph,
    "soybean":    _bean_glyph,
    "mung":       _bean_glyph,
    "sesame":     _sesame_glyph,
    "cumin":      _sesame_glyph,
    "saffron":    _saffron_glyph,
    "almond":     _almond_glyph,
    "alfalfa":    _alfalfa_glyph,
    "sugarcane":  _sugarcane_glyph,
    "asafoetida": _asafoetida_glyph,
}


def regen_crop_emblems() -> None:
    out_dir = REPO / "assets/illustrations/crops"
    out_dir.mkdir(parents=True, exist_ok=True)
    for name, build in GLYPH_BUILDERS.items():
        c = CROP_COLORS[name]
        glyph = build(c)
        svg = (
            '<?xml version="1.0" encoding="UTF-8"?>\n'
            '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64">\n'
            f'  {glyph}\n'
            '</svg>\n'
        )
        path = out_dir / f"{name}.svg"
        path.write_text(svg, encoding="utf-8")
        print(f"wrote {path.relative_to(REPO)}")


# ---------------------------------------------------------------------------
# Fertilizer bag + seed-field SVGs (Phase D)
# ---------------------------------------------------------------------------
#
# All SVGs use solid white fills so Flutter's ColorFilter.mode(tint,
# BlendMode.srcIn) can recolor every non-transparent pixel at runtime.
# The bag silhouette (32×56 viewBox) matches the UreaBag JSX in
# screens/plan.jsx lines 222-240.  urea_bag / dap_bag / compost_bag share
# the same geometry; color is applied at the Flutter layer.
# seed_field (92×68 viewBox) mirrors the inline SVG at plan.jsx:329-338.

def _bag_svg() -> str:
    """Return the shared bag SVG markup (white fill, 32x56 viewBox)."""
    return (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 34 56">\n'
        '  <!-- bag body -->\n'
        '  <path d="M6 6 Q6 0 12 0 H22 Q28 0 28 6 V50 Q28 56 24 56 H10 Q6 56 6 50 Z"\n'
        '        fill="#ffffff"/>\n'
        '  <!-- label band -->\n'
        '  <rect x="8" y="14" width="18" height="8" rx="2" fill="#ffffff" opacity="0.5"/>\n'
        '</svg>\n'
    )


def _seed_field_svg() -> str:
    """Return the seed-field SVG markup (white fill, 92x68 viewBox)."""
    row_lines = "\n".join(
        f'  <line x1="6" y1="{10 + r * 9}" x2="86" y2="{10 + r * 9}"'
        f' stroke="#ffffff" stroke-width="1" opacity="0.6"/>'
        for r in range(6)
    )
    seed_dots = "\n".join(
        f'  <circle cx="{x}" cy="{y}" r="1.4" fill="#ffffff" opacity="0.9"/>'
        for x in (8, 16, 24, 32, 40, 48, 56, 64, 72, 80)
        for y in (10, 19, 28, 37, 46, 55)
    )
    return (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 92 68">\n'
        '  <!-- field outline -->\n'
        '  <rect x="2" y="2" width="88" height="64" rx="4"'
        ' fill="#ffffff" opacity="0.15" stroke="#ffffff" stroke-width="1.5"/>\n'
        + row_lines + "\n"
        + seed_dots + "\n"
        '</svg>\n'
    )


def regen_fertilizer_assets() -> None:
    """Write urea_bag.svg, dap_bag.svg, compost_bag.svg, seed_field.svg."""
    out_dir = REPO / "assets/illustrations/fertilizer"
    out_dir.mkdir(parents=True, exist_ok=True)

    bag_content = _bag_svg()
    for name in ("urea_bag", "dap_bag", "compost_bag"):
        path = out_dir / f"{name}.svg"
        path.write_text(bag_content, encoding="utf-8")
        print(f"wrote {path.relative_to(REPO)}")

    field_path = out_dir / "seed_field.svg"
    field_path.write_text(_seed_field_svg(), encoding="utf-8")
    print(f"wrote {field_path.relative_to(REPO)}")


# ---------------------------------------------------------------------------
# Afghanistan outline (Phase F)
# ---------------------------------------------------------------------------
#
# Stylized country blob — single quadratic-bezier closed path, 320x140
# viewBox. Mirrors the inline SVG at farms_knowledge.jsx:228-243. Used by
# `ProvinceMap` as a paper-toned backdrop for province dots; the dots are
# overlaid in Flutter using normalized coordinates.

def _afghanistan_outline_svg() -> str:
    return (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 320 140">\n'
        '  <path d="M30 90 Q60 30 120 40 Q200 20 250 50 Q300 80 290 110 '
        'Q220 130 160 120 Q80 130 30 90Z"\n'
        '        fill="#EDE1C9" stroke="#E2D3B3" stroke-width="1.5"/>\n'
        '</svg>\n'
    )


def regen_afghanistan_outline() -> None:
    out = REPO / "assets/illustrations/afghanistan_outline.svg"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(_afghanistan_outline_svg(), encoding="utf-8")
    print(f"wrote {out.relative_to(REPO)}")


def main():
    p = argparse.ArgumentParser()
    p.add_argument("kind", choices=["paper_grain", "icons", "crops", "fertilizer", "afghanistan", "all"])
    p.add_argument("--install-cairosvg", action="store_true",
                   help="auto-install cairosvg if missing")
    args = p.parse_args()
    if args.kind in ("paper_grain", "all"):
        regen_paper_grain()
    if args.kind in ("icons", "all"):
        regen_icons(force_install=args.install_cairosvg)
    if args.kind in ("crops", "all"):
        regen_crop_emblems()
    if args.kind in ("fertilizer", "all"):
        regen_fertilizer_assets()
    if args.kind in ("afghanistan", "all"):
        regen_afghanistan_outline()


if __name__ == "__main__":
    main()
