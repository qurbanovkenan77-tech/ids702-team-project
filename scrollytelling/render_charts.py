"""Convert R-created chart PDFs to PNG; no analysis or plotting is done here."""
from pathlib import Path
import os
import shutil
import subprocess
import tempfile

root = Path(__file__).resolve().parents[1]
assets = root / "docs" / "assets"
poppler = shutil.which("pdftoppm")
if not poppler:
    raise SystemExit("Poppler pdftoppm is required; install Poppler first.")
env = os.environ.copy()
# Provide a portable cache location when Fontconfig has not been configured.
with tempfile.TemporaryDirectory(prefix="story-fonts-") as tmp:
    config = Path(tmp) / "fonts.conf"
    config.write_text('<?xml version="1.0"?><!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd"><fontconfig><dir>/System/Library/Fonts</dir><dir>/Library/Fonts</dir><dir>/usr/share/fonts</dir><cachedir>' + tmp + '/cache</cachedir></fontconfig>')
    env.setdefault("FONTCONFIG_FILE", str(config))
    for source in sorted(assets.glob("*.pdf")):
        subprocess.run([poppler, "-scale-to", "1400", "-singlefile", "-png",
                        str(source), str(source.with_suffix(""))],
                       env=env, check=True)
print("Updated browser chart images.")
