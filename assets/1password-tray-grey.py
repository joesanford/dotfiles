#!/usr/bin/env python3
# Recolor 1Password's tray icons to white, in place in app.asar.
# Usage: python3 1password-tray-grey.py [app.asar]   (run as root; pacman hook reapplies)
import hashlib, io, json, struct, sys
from PIL import Image
from PIL.PngImagePlugin import PngInfo

asar = sys.argv[1] if len(sys.argv) > 1 else "/opt/1Password/resources/app.asar"
MARK = "tray-grey"

with open(asar, "r+b") as f:
    head = f.read(16)
    hsize = struct.unpack("<I", head[4:8])[0]
    jlen = struct.unpack("<I", head[12:16])[0]
    raw = f.read(jlen)
    images = json.loads(raw)["files"]["images"]["files"]
    base = 8 + hsize
    for name, ent in images.items():
        if not (name.startswith("tray_") and name.endswith(".png")):
            continue
        f.seek(base + int(ent["offset"]))
        data = f.read(ent["size"])
        im = Image.open(io.BytesIO(data))
        if im.text.get(MARK):
            print(f"{name}: already done")
            continue
        im = im.convert("RGBA")
        px = im.load()
        for y in range(im.height):
            for x in range(im.width):
                r, g, b, a = px[x, y]
                sat = max(r, g, b) - min(r, g, b)
                lum = (r * 299 + g * 587 + b * 114) // 1000
                k = min(1, max(sat / 90, (170 - lum) / 80, 0))  # keep ring/keyhole, drop pale fill
                px[x, y] = (252, 252, 252, int(a * k))
        info = PngInfo()
        info.add_text(MARK, "1")
        buf = io.BytesIO()
        im.save(buf, "PNG", optimize=True, pnginfo=info)
        new = buf.getvalue()
        if len(new) > len(data):
            print(f"{name}: recolored PNG is larger than the original, skipped")
            continue
        new += b"\0" * (len(data) - len(new))  # same size keeps every offset valid
        f.seek(base + int(ent["offset"]))
        f.write(new)
        # same-length hash strings, so the header can be patched in place
        integ = ent.get("integrity")
        if integ:
            bs = integ["blockSize"]
            blocks = [hashlib.sha256(new[i:i + bs]).hexdigest() for i in range(0, len(new), bs)]
            old = [integ["hash"], *integ["blocks"]]
            fresh = [hashlib.sha256(new).hexdigest(), *blocks]
            pos = raw.index(f'"{name}":{{'.encode())  # only touch this entry
            for o, n in zip(old, fresh):
                pos = raw.index(o.encode(), pos)
                raw = raw[:pos] + n.encode() + raw[pos + len(o):]
                pos += len(n)
        print(f"{name}: recolored")
    f.seek(16)
    f.write(raw)
