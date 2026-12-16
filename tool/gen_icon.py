"""Genera las piezas del icono de MyShadow a partir de las lunas del proyecto."""

import math
import random

from PIL import Image, ImageDraw

S = 1024
NIGHT = (0x13, 0x10, 0x1C)
INDIGO = (0x2B, 0x23, 0x42)
LINEN = (0xF6, 0xF0, 0xE7)
MOONLT = (0xF1, 0xEC, 0xFA)

BASE = "/Users/saracouso/Flutter/myshadow/my_shadow"


def degradado(c_centro, c_borde, n=256):
    """Radial suave. Se dibuja pequeño y se amplía: un degradado no
    pierde nada al escalar, y así son 65.000 cuentas en vez de un millón."""
    img = Image.new("RGB", (n, n), c_borde)
    px = img.load()
    cx, cy, r = n * 0.5, n * 0.42, n * 0.78

    for y in range(n):
        for x in range(n):
            d = min(1.0, math.hypot(x - cx, y - cy) / r)
            t = d * d  # cae despacio en el centro
            px[x, y] = tuple(
                round(a + (b - a) * t) for a, b in zip(c_centro, c_borde)
            )

    return img.resize((S, S), Image.BICUBIC)


def estrellas(img, n=46, despejar=240):
    """La zona en sombra de la luna es semitransparente, así que una
    estrella detrás se ve a través y la luna parece de cristal. Dejamos
    libre el círculo que va a ocupar."""
    d = ImageDraw.Draw(img, "RGBA")
    rnd = random.Random(7)  # la misma semilla que la splash
    cx, cy = S * 0.51, S * 0.48

    puestas = 0
    while puestas < n:
        x, y = rnd.uniform(0, S), rnd.uniform(0, S)
        if math.hypot(x - cx, y - cy) < despejar:
            continue

        r = S * (0.0018 + rnd.random() * 0.0032)
        a = round(255 * (0.18 + rnd.random() * 0.5))
        d.ellipse([x - r, y - r, x + r, y + r], fill=MOONLT + (a,))
        puestas += 1

    return img


def pegar_luna(fondo, ruta, escala):
    luna = Image.open(f"{BASE}/{ruta}").convert("RGBA")
    lado = round(S * escala)
    luna = luna.resize((lado, lado), Image.LANCZOS)

    fondo = fondo.convert("RGBA")
    fondo.alpha_composite(luna, ((S - lado) // 2, (S - lado) // 2))
    return fondo


def guardar(img, nombre):
    img.save(f"{BASE}/assets/icon/{nombre}")
    print("  ", nombre)


print("generando:")

# El principal: fondo noche con estrellas.
oscuro = estrellas(degradado(INDIGO, NIGHT))
oscuro = pegar_luna(oscuro, "assets/images/moon.png", 0.60)
guardar(oscuro.convert("RGB"), "icon.png")

# El claro, para iOS cuando el sistema está en claro.
claro = Image.new("RGB", (S, S), LINEN)
claro = pegar_luna(claro, "assets/images/moon-light.png", 0.60)
guardar(claro.convert("RGB"), "icon-light.png")

# iOS 18 en oscuro quiere el icono con fondo transparente: el sistema
# le pone detrás su propio fondo oscuro. Si le diéramos el cielo
# estrellado, saldría un cuadrado pegado dentro del icono.
ios_oscuro = pegar_luna(Image.new("RGBA", (S, S), (0, 0, 0, 0)),
                        "assets/images/moon.png", 0.60)
guardar(ios_oscuro, "icon-ios-dark.png")

# Primer plano de Android: la zona segura es el 66% central, así que
# la luna va más pequeña o el recorte se la come por los lados.
fg = pegar_luna(Image.new("RGBA", (S, S), (0, 0, 0, 0)),
                "assets/images/moon.png", 0.46)
guardar(fg, "icon-foreground.png")

# Capa monocroma: la silueta sale del canal alfa de la propia luna.
alfa = Image.open(f"{BASE}/assets/images/moon.png").convert("RGBA").split()[3]
lado = round(S * 0.46)
alfa = alfa.resize((lado, lado), Image.LANCZOS)

mono = Image.new("RGBA", (S, S), (0, 0, 0, 0))
mono.paste(Image.new("RGBA", (lado, lado), (255, 255, 255, 255)),
           ((S - lado) // 2, (S - lado) // 2), alfa)
guardar(mono, "icon-monochrome.png")
