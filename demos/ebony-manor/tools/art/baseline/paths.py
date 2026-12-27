"""Blender recipe inputs live in the artist's external cache. Baked assets are versioned."""
import os
from pathlib import Path
CACHE=Path(os.environ['EBONY_STUDIO']).resolve()
OUTPUT=Path(os.environ.get('EBONY_DEST', CACHE/'salon-output')).resolve()
OUTPUT.mkdir(exist_ok=True, parents=True)
