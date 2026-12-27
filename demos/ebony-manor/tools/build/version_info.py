"""Stamp the copied game launcher, preserving the Godot license and credits."""
import sys
from pathlib import Path

from PyInstaller.utils.win32 import versioninfo


def stamp(path: Path, version: str) -> None:
    if path.name != "EbonyManor.exe" or not path.with_suffix(".pck").is_file():
        raise ValueError("Expected a game build next to its PCK")
    path = str(path.resolve(strict=True))
    info = versioninfo.read_version_info_from_executable(path)
    major, minor, patch = map(int, version.split("."))
    info.ffi.fileVersionMS = info.ffi.productVersionMS = (major << 16) | minor
    info.ffi.fileVersionLS = info.ffi.productVersionLS = patch << 16
    fields = {
        "FileDescription": "Ebony Manor | Echoes in the Snow and The Ninth Bell",
        "ProductName": "Ebony Manor",
        "FileVersion": version,
        "ProductVersion": version,
    }
    for entry in info.kids[0].kids[0].kids:
        if entry.name in fields:
            entry.val = fields[entry.name]
    # The 4.5.1 Win64 release template has RT_VERSION/1 in language 1033.
    # Replace that resource instead of adding a shadow copy in LANG_NEUTRAL.
    api = versioninfo.win32api
    handle = api.BeginUpdateResource(path, False)
    try:
        api.UpdateResource(handle, 16, 1, info.toRaw(), 1033)
    except Exception:
        api.EndUpdateResource(handle, True)
        raise
    api.EndUpdateResource(handle, False)
    actual = versioninfo.read_version_info_from_executable(path)
    strings = {entry.name: entry.val for entry in actual.kids[0].kids[0].kids}
    if any(strings.get(key) != value for key, value in fields.items()):
        raise ValueError("Version resource readback failed")


if __name__ == "__main__":
    stamp(Path(sys.argv[1]), sys.argv[2])
