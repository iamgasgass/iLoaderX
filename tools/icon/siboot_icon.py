"""The siboot X app icon's default look from its dark one (Settings › App
Icon › siboot X): only the dot pattern changes colour (background -> black,
dots -> siboot X's red, as siboot X's own icon has them); the L, the arrow,
their glow and their shadow stay as they are."""
import sys
import numpy as np
from PIL import Image
from scipy import ndimage

# python3 tools/icon/siboot_icon.py tools/icon/siboot-icon/dark.png tools/icon/siboot-icon/light.png
# (numpy, scipy, Pillow)
src, out = sys.argv[1], sys.argv[2]
a = np.asarray(Image.open(src).convert("RGB")).astype(np.float64)
lum = a @ [0.2126, 0.7152, 0.0722]
r, g, b = a[..., 0], a[..., 1], a[..., 2]

# The pattern's two colours, measured: background and dot.
BG_OLD = np.array([5.0, 10.0, 15.0])
DOT_OLD = np.array([47.0, 52.0, 60.0])
BG_NEW = np.array([0.0, 0.0, 0.0])        # siboot X's icon: black
DOT_NEW = np.array([255.0, 0.0, 48.0])    # and its red dots (SibootLogo)
bgL, dotL = BG_OLD @ [0.2126, 0.7152, 0.0722], DOT_OLD @ [0.2126, 0.7152, 0.0722]

# Foreground: anything brighter than a dot, or warmer than the cool grey
# pattern (the L is pink to crimson; the pattern's red is below its blue).
fg = (lum > dotL + 18) | (r - b > 12)
fg = ndimage.binary_opening(fg, iterations=1) | (lum > 120)

# The pattern's "how much dot" (t) where it shows; under a shadow a dot is
# dimmer, so a lower t: a dimmer red dot.
# The source's compression noise (a level or two either way) is no dot:
# smoothed a pixel's width, and a little dead zone above the background.
t = np.clip((ndimage.median_filter(lum, size=3) - bgL - 2.0) / (dotL - bgL - 2.0), 0.0, 1.0)

# Along the foreground's edge (2 px), the pixel mixes the foreground with
# the pattern under it: the pattern there is the nearest clear pattern's,
# and how much of the pixel is foreground is read along the line between
# that pattern colour and the nearest foreground colour.
band = ndimage.binary_dilation(fg, iterations=2) & ~fg
clear = ~(fg | band)
_, (iy, ix) = ndimage.distance_transform_edt(~clear, return_indices=True)
t_under = np.where(clear, t, t[iy, ix])
_, (fy, fx) = ndimage.distance_transform_edt(~fg, return_indices=True)
fcol = a[fy, fx]

p_old = BG_OLD + t_under[..., None] * (DOT_OLD - BG_OLD)
p_new = BG_NEW + t_under[..., None] * (DOT_NEW - BG_NEW)

d_f = fcol - p_old
den = np.maximum((d_f * d_f).sum(-1), 1e-6)
alpha = np.clip(((a - p_old) * d_f).sum(-1) / den, 0.0, 1.0)

res = a.copy()
# Clear pattern: recoloured outright, its shading kept through t.
res[clear] = (BG_NEW + t[..., None] * (DOT_NEW - BG_NEW))[clear]
# The edge: the foreground's share kept, the pattern's share swapped.
edge = band
res[edge] = (a + (1.0 - alpha)[..., None] * (p_new - p_old))[edge]
# fg: untouched.
Image.fromarray(np.clip(np.rint(res), 0, 255).astype(np.uint8), "RGB").save(out)
print("fg %.1f%%  band %.1f%%  clear %.1f%%" % (fg.mean() * 100, band.mean() * 100, clear.mean() * 100))
