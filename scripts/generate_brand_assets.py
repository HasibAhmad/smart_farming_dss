"""Generate placeholder brand assets for the Smart Farming DSS APK.

Outputs:
  assets/store/icon/icon.png            — 1024x1024 brand icon (full bleed)
  assets/store/icon/icon_foreground.png — 1024x1024 transparent foreground
                                          for Android adaptive icons
  assets/store/icon/icon_background.png — 1024x1024 solid brand-green
  assets/store/icon/splash.png          — 1024x1024 splash glyph (white
                                          on transparent)

Run with:
  "C:/Users/hasib/Desktop/Odoo/python/python.exe" \
      scripts/generate_brand_assets.py

Brand seed: #2E7D32 (Greenwave 700, matches lib/app/theme/app_theme.dart).
"""

from PIL import Image, ImageDraw
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
OUT = REPO / "assets" / "store" / "icon"
OUT.mkdir(parents=True, exist_ok=True)

SIZE = 1024
GREEN = (46, 125, 50, 255)        # 0xFF2E7D32
WHITE = (255, 255, 255, 255)
TRANSPARENT = (0, 0, 0, 0)


def draw_wheat(draw: ImageDraw.ImageDraw, color, scale: float = 1.0,
               cx: int = SIZE // 2, cy: int = SIZE // 2):
    """Draw a stylised wheat-stalk glyph (centred at cx, cy)."""
    # Vertical stem
    stem_w = int(28 * scale)
    stem_top = cy - int(380 * scale)
    stem_bot = cy + int(380 * scale)
    draw.rounded_rectangle(
        [cx - stem_w // 2, stem_top, cx + stem_w // 2, stem_bot],
        radius=stem_w // 2, fill=color,
    )

    # Six pairs of grain ovals along the stem
    n_pairs = 6
    grain_w = int(180 * scale)
    grain_h = int(80 * scale)
    spacing = int(110 * scale)
    start_y = cy - int(290 * scale)
    for i in range(n_pairs):
        y = start_y + i * spacing
        # Right grain (rotated by drawing an ellipse offset)
        draw.ellipse(
            [cx - 10, y - grain_h // 2,
             cx + grain_w, y + grain_h // 2],
            fill=color,
        )
        # Left grain (mirror)
        draw.ellipse(
            [cx - grain_w, y - grain_h // 2,
             cx + 10, y + grain_h // 2],
            fill=color,
        )

    # Crown grain at top
    draw.ellipse(
        [cx - grain_w // 2, stem_top - int(40 * scale),
         cx + grain_w // 2, stem_top + int(60 * scale)],
        fill=color,
    )


def make_icon():
    """Full-bleed launcher icon: green background, white wheat glyph."""
    img = Image.new("RGBA", (SIZE, SIZE), GREEN)
    draw = ImageDraw.Draw(img)
    draw_wheat(draw, WHITE, scale=0.85)
    img.save(OUT / "icon.png", "PNG")
    print(f"wrote {OUT / 'icon.png'}")


def make_adaptive_foreground():
    """Adaptive-icon foreground: transparent bg, white wheat glyph,
    smaller (66% safe-zone) so it survives Android's circular/rounded
    masking."""
    img = Image.new("RGBA", (SIZE, SIZE), TRANSPARENT)
    draw = ImageDraw.Draw(img)
    draw_wheat(draw, WHITE, scale=0.55)
    img.save(OUT / "icon_foreground.png", "PNG")
    print(f"wrote {OUT / 'icon_foreground.png'}")


def make_adaptive_background():
    """Adaptive-icon background: solid brand green."""
    img = Image.new("RGBA", (SIZE, SIZE), GREEN)
    img.save(OUT / "icon_background.png", "PNG")
    print(f"wrote {OUT / 'icon_background.png'}")


def make_splash():
    """Splash glyph: transparent bg, green wheat (the splash background
    is configured to brand-green via flutter_native_splash)."""
    img = Image.new("RGBA", (SIZE, SIZE), TRANSPARENT)
    draw = ImageDraw.Draw(img)
    draw_wheat(draw, WHITE, scale=0.7)
    img.save(OUT / "splash.png", "PNG")
    print(f"wrote {OUT / 'splash.png'}")


if __name__ == "__main__":
    make_icon()
    make_adaptive_foreground()
    make_adaptive_background()
    make_splash()
    print("done.")
