"""Generate the Play Store icon and feature graphic for ZehnRahh.

Mark: a sun rising over an ordered sequence of bars — the day being put back
in order, which is what the app is about. Palette matches the app's violet.
"""
from PIL import Image, ImageDraw, ImageFont
import subprocess, math, os

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)))
os.makedirs(OUT, exist_ok=True)

V_LIGHT = (110, 75, 255)
V_MID   = (91, 61, 245)
V_DARK  = (58, 33, 199)
WHITE   = (255, 255, 255)


def find_font(*names):
    out = subprocess.run(["fc-list"], capture_output=True, text=True).stdout
    for want in names:
        for line in out.splitlines():
            p = line.split(":")[0]
            if want.lower() in os.path.basename(p).lower():
                return p
    return None


def diagonal_gradient(size, c0, c1, c2):
    """Three-stop gradient running top-left to bottom-right."""
    w, h = size
    img = Image.new("RGB", size)
    px = img.load()
    for y in range(h):
        for x in range(w):
            t = (x / w + y / h) / 2
            if t < 0.45:
                k = t / 0.45
                a, b = c0, c1
            else:
                k = (t - 0.45) / 0.55
                a, b = c1, c2
            px[x, y] = (
                int(a[0] + (b[0] - a[0]) * k),
                int(a[1] + (b[1] - a[1]) * k),
                int(a[2] + (b[2] - a[2]) * k),
            )
    return img


def draw_mark(img, cx, cy, scale, ring_alpha=46):
    """Sun with rays above four ascending bars, drawn on an RGBA overlay."""
    ov = Image.new("RGBA", img.size, (0, 0, 0, 0))
    d = ImageDraw.Draw(ov)

    # soft halo
    halo = int(150 * scale)
    d.ellipse([cx - halo, cy - halo, cx + halo, cy + halo],
              fill=(255, 255, 255, ring_alpha))

    # sun
    r = int(52 * scale)
    sun_y = cy - int(42 * scale)
    d.ellipse([cx - r, sun_y - r, cx + r, sun_y + r], fill=WHITE + (255,))

    # rays
    ray_in, ray_out = int(70 * scale), int(104 * scale)
    width = max(2, int(13 * scale))
    for ang in range(-170, 11, 36):
        a = math.radians(ang)
        d.line(
            [cx + ray_in * math.cos(a), sun_y + ray_in * math.sin(a),
             cx + ray_out * math.cos(a), sun_y + ray_out * math.sin(a)],
            fill=WHITE + (255,), width=width,
        )

    # four ascending bars: the sequence, in order
    bw, gap = int(40 * scale), int(20 * scale)
    heights = [int(h * scale) for h in (40, 66, 92, 118)]
    total = bw * 4 + gap * 3
    x = cx - total // 2
    base = cy + int(142 * scale)
    for i, bh in enumerate(heights):
        alpha = 150 + i * 35
        d.rounded_rectangle([x, base - bh, x + bw, base],
                            radius=int(13 * scale), fill=WHITE + (min(alpha, 255),))
        x += bw + gap

    img.paste(ov, (0, 0), ov)


# ---------- 512x512 app icon ----------
icon = diagonal_gradient((512, 512), V_LIGHT, V_MID, V_DARK)
draw_mark(icon, 256, 232, 0.92)
icon.save(f"{OUT}/icon-512.png", "PNG")

# Adaptive-icon foreground: transparent, mark inset to the safe zone
fg = Image.new("RGBA", (512, 512), (0, 0, 0, 0))
draw_mark(fg, 256, 246, 0.62, ring_alpha=0)
fg.save(f"{OUT}/icon-foreground-512.png", "PNG")

# ---------- 1024x500 feature graphic ----------
fg_img = diagonal_gradient((1024, 500), V_LIGHT, V_MID, V_DARK)
draw_mark(fg_img, 210, 228, 0.78)

d = ImageDraw.Draw(fg_img)
bold = find_font("PlusJakartaSans-Bold", "DejaVuSans-Bold", "LiberationSans-Bold")
reg = find_font("PlusJakartaSans-Regular", "DejaVuSans.ttf", "LiberationSans-Regular")
f_title = ImageFont.truetype(bold, 76) if bold else ImageFont.load_default()
f_sub = ImageFont.truetype(reg, 35) if reg else ImageFont.load_default()

d.text((430, 186), "ZehnRahh", font=f_title, fill=WHITE)
d.text((436, 292), "Everyday activities for", font=f_sub, fill=(232, 226, 255))
d.text((436, 338), "everyday thinking", font=f_sub, fill=(232, 226, 255))

fg_img.save(f"{OUT}/feature-graphic-1024x500.png", "PNG")

for f in sorted(os.listdir(OUT)):
    p = os.path.join(OUT, f)
    print(f, Image.open(p).size, f"{os.path.getsize(p)//1024} KB")
