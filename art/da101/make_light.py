# DA-101 light, smoke and fire sprites. Original art, computed from scratch.
# Soft shapes made for LightEmission and Bloom.
# Run: blender -b --factory-startup -P make_light.py   (any Python with numpy also works)
import os, struct, zlib
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
S = 1024
yy, xx = np.mgrid[0:S, 0:S]
X = (xx + .5) / S * 2 - 1
Y = 1 - (yy + .5) / S * 2
RR = np.hypot(X, Y)


def step(a, b, v):
    t = np.clip((v - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def write_png(name, rgba):
    h, w = rgba.shape[:2]
    raw = b"".join(b"\0" + rgba[y].tobytes() for y in range(h))

    def chunk(t, d):
        return struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d))
    path = os.path.join(HERE, "light", name + ".png")
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 6, 0, 0, 0))
                + chunk(b"IDAT", zlib.compress(raw, 9)) + chunk(b"IEND", b""))
    print("WROTE", name, w, h)


def save_white(name, a, size):
    k = S // size
    a = np.clip(a, 0, 1).reshape(size, k, size, k).mean((1, 3))
    out = np.full((size, size, 4), 255, np.uint8)
    out[..., 3] = (a * 255 + .5).astype(np.uint8)
    write_png(name, out)


def blur(a, r):
    k = np.exp(-(np.arange(-3 * r, 3 * r + 1) / r) ** 2 / 2)
    k /= k.sum()
    for ax in (0, 1):
        a = np.apply_along_axis(lambda v: np.convolve(np.pad(v, 3 * r, mode="edge"), k, "valid"), ax, a)
    return a


# ---------- light ----------
def glow():
    save_white("glow_soft", (np.exp(-(RR / .30) ** 2) * .75 + np.exp(-RR / .20) * .45) * (1 - step(.7, .98, RR)), 512)


def streak():  # hair-thin, bright head at the top, for VelocityParallel particles
    u = (Y + 1) / 2
    w = .010 + .030 * u ** 2
    body = np.exp(-(X / w) ** 2) * u ** 1.6 * (1 - step(.93, .985, u))
    halo = np.exp(-(X / (w * 4)) ** 2) * u ** 3 * .28 * (1 - step(.90, .985, u))
    save_white("streak_thin", np.maximum(body, halo), 512)


def flare():  # contact flash: hot core, long horizontal and shorter vertical spikes
    ax, ay = np.abs(X), np.abs(Y)
    h = np.exp(-(ay / (.022 * (1.02 - ax))) ** 1.2) * (1 - ax) ** 1.3
    v = np.exp(-(ax / (.018 * (1.02 - ay))) ** 1.2) * (1 - ay) ** 2.4
    core = np.exp(-(RR / .13) ** 2) + .35 * np.exp(-RR / .12)
    save_white("flare_cross", np.maximum(np.maximum(h, v), core) * (1 - step(.86, .985, np.maximum(ax, ay))), 512)


def ember():
    save_white("ember", np.exp(-(RR / .22) ** 4) + .4 * np.exp(-RR / .16) * (1 - step(.6, .95, RR)), 128)


# ---------- smoke and fire flipbooks ----------
def volume(seed, n=256, depth=32, power=2.6):  # smooth 3D noise that wraps
    f = np.fft.fftn(np.random.default_rng(seed).standard_normal((depth, n, n)))
    q = np.fft.fftfreq(n) * n
    kz, ky, kx = np.meshgrid(np.fft.fftfreq(depth) * depth * 2, q, q, indexing="ij")
    k = np.sqrt(kx ** 2 + ky ** 2 + kz ** 2)
    k[0, 0, 0] = 1
    amp = k ** -power * np.exp(-(k / 70) ** 2)
    amp[k < 1.5] = 0
    v = np.fft.ifftn(f * amp).real
    return v / v.std()


def sample(vol, z, x, y):
    d, n, _ = vol.shape
    z = z % d
    z0 = int(z)
    s = vol[z0] * (1 - z + z0) + vol[(z0 + 1) % d] * (z - z0)
    x, y = (x % 1) * n, (y % 1) * n
    xi, yi = x.astype(int) % n, y.astype(int) % n
    fx, fy = x % 1, y % 1
    x1, y1 = (xi + 1) % n, (yi + 1) % n
    return (s[yi, xi] * (1 - fx) + s[yi, x1] * fx) * (1 - fy) + (s[y1, xi] * (1 - fx) + s[y1, x1] * fx) * fy


def burst(name, seed, fire):  # 4 x 4 frames, left to right then down
    T, K = 256, 2
    m = T * K
    g = (np.arange(m) + .5) / m * 2 - 1
    x, y = np.meshgrid(g, -g)
    r = np.hypot(x, y)
    vol, warp = volume(seed), volume(seed + 1)
    sheet = np.zeros((4 * T, 4 * T, 4))
    stops = [0, .16, .34, .56, .80, 1]
    ramp = np.array([[58, 40, 52], [122, 44, 34], [226, 78, 22], [255, 160, 40], [255, 226, 130], [255, 252, 232]]) / 255
    for i in range(16):
        q = i / 15
        R0 = .36 + .42 * (1 - (1 - q) ** 2.6)
        z = .42 * .55 / R0
        dx = sample(warp, i * .5, x * z + .2, y * z)
        dy = sample(warp, i * .5 + 9, x * z, y * z + .4)
        n = sample(vol, i * .5, x * z + .5 + dx * .03, y * z + .5 + dy * .03)
        d = 1 - (r / R0) ** 2 + n * (.22 + .20 * q) - .95 * q ** 2.2
        a = step(.0, (.30 if fire else .55) + .25 * q, d) * (1 - step(.82, .97, r)) * (1 - .5 * q ** 3)
        gy, gx = np.gradient(blur(np.clip(d + n * .25, -.2, 1.6), 4 if fire else 13), 2 / m)
        light = np.clip(.55 + (gx * .5 + gy * .8) * (.10 if fire else .13), 0, 1)  # lit from the upper left
        if fire:
            heat = np.clip((d * .62 + .34 + n * .13) * (1.2 - 1.12 * q ** .8), 0, 1)
            rgb = np.stack([np.interp(heat, stops, ramp[:, c]) for c in range(3)], -1)
            rgb = rgb * (1 - .5 * min(1, q * 1.6) * (1 - light))[..., None]
        else:
            rgb = np.repeat((.45 + .55 * light)[..., None], 3, -1)
        aa = a.reshape(T, K, T, K).mean((1, 3))
        c = (rgb * a[..., None]).reshape(T, K, T, K, 3).mean((1, 3)) / np.maximum(aa, 1e-6)[..., None]
        c = np.where(aa[..., None] > 1e-3, c, [1, .6, .2] if fire else [.8, .8, .8])
        r0, c0 = i // 4 * T, i % 4 * T
        sheet[r0:r0 + T, c0:c0 + T, :3] = c
        sheet[r0:r0 + T, c0:c0 + T, 3] = aa
    write_png(name, np.clip(sheet * 255 + .5, 0, 255).astype(np.uint8).copy())


glow()
streak()
flare()
ember()
burst("smoke_flipbook_4x4", 31, False)
burst("fireball_flipbook_4x4", 57, True)
