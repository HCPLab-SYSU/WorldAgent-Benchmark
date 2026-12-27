"""Input and review roots are required outside the game repository."""

from pathlib import Path
import os

BASE = Path(__file__).resolve().parents[3]
CACHE = Path(os.environ["EBONY_SOURCES"]).resolve()
WORK = Path(os.environ["EBONY_FITTINGS"]).resolve() / "cache"
if CACHE.is_relative_to(BASE) or WORK.is_relative_to(BASE):
    raise ValueError("Choose source and fitting folders outside the game repository")
WORK.mkdir(parents=True, exist_ok=True)
MINT = CACHE / "candidates"
