"""Assemble the static Pages site after building demos/mist-harbor with npm."""

import argparse
import hashlib
import json
import shutil
import subprocess
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
HARBOR = Path("demos/mist-harbor")
DIST = ROOT / HARBOR / "dist"
WEB = {
    ".css", ".js", ".html", ".jpg", ".jpeg", ".png", ".svg", ".webp",
    ".ogg", ".woff2", ".mesh", ".glb",
}


def web_files(directory):
    for path in directory.rglob("*"):
        if any(part.startswith(".") or part == "node_modules" for part in path.relative_to(directory).parts):
            continue
        if path.suffix.lower() in WEB or path.name.endswith("-LICENSE.txt"):
            yield path


def collect():
    # Deliberately omit the benchmark, source projects and offline installers.
    files = {Path(name): ROOT / name for name in (
        "index.html", "world.js", "method.js", "results.js", "model/stage.js",
        "demo/index.html", "cases/mist-harbor/index.html", "cases/ebony-manor/index.html",
    )}
    for path in ROOT.glob("[!.]*.css"):
        files[path.relative_to(ROOT)] = path
    for directory in ("assets", "cases"):
        for path in web_files(ROOT / directory):
            files[path.relative_to(ROOT)] = path

    files[HARBOR / "index.html"] = DIST / "index.html"
    for directory in ("assets", "maps", "models"):
        entries = list(web_files(DIST / directory))
        if not entries:
            raise SystemExit(f"Missing {DIST / directory}. Run npm run build in {HARBOR} first.")
        for path in entries:
            files[HARBOR / path.relative_to(DIST)] = path
    for path in files.values():
        if not path.is_file() or path.resolve() != path:
            raise SystemExit(f"Missing or linked input: {path}")
    return files


def has_release():
    result = subprocess.run(
        ["gh", "release", "view", "ebony-manor-v3.1.1",
         "--repo", "HCPLab-SYSU/WorldAgent-Benchmark", "--json", "assets,isDraft"],
        capture_output=True, text=True, check=False,
    )
    if result.returncode:
        print("Release unavailable. Publishing the web preview without download buttons.")
        return False
    release = json.loads(result.stdout)
    files = {asset["name"]: asset["size"] for asset in release["assets"] if asset["state"].lower() == "uploaded"}
    name = "EbonyManor-Native-v3.1.1-Win64.zip"
    return not release["isDraft"] and files.get(name) == 346609972 and files.get(name + ".sha256", 0) > 0


def build(output, pending=False):
    output = output.resolve()
    if ROOT.is_relative_to(output) or any(
        output.is_relative_to(ROOT / d) for d in ("assets", "cases", "demos", "demo", "model", "results")
    ):
        raise SystemExit(f"Choose an output directory separate from the site inputs: {output}")
    files = collect()
    output.mkdir(parents=True, exist_ok=True)
    # Only refresh our own files. Never recursively clear a user-specified path.
    manifest = output / ".worldagent-pages.json"
    previous = json.loads(manifest.read_text(encoding="utf-8")) if manifest.is_file() else {}
    stale = []
    for path in output.rglob("*"):
        if path.is_symlink() or path.resolve() != path or (path.is_file() and path.stat().st_nlink > 1):
            raise SystemExit(f"Linked output: {path}")
        if path.is_file() and path != manifest:
            name = path.relative_to(output)
            if previous.get(name.as_posix()) != hashlib.sha256(path.read_bytes()).hexdigest():
                raise SystemExit(f"Unmanaged or edited output: {path}. Choose an empty directory.")
            if name not in files:
                stale.append(path)
    hashes = {}
    for name, src in files.items():
        target = output / name
        target.parent.mkdir(parents=True, exist_ok=True)
        if pending and name.as_posix() == "cases/ebony-manor/index.html":
            text = src.read_text(encoding="utf-8")
            section = text.index('<section id="download">')
            start = text.index("</h2>", section) + len("</h2>")
            end = text.index("</div>", text.index('<div class="download-links">', start))
            text = (text[:start] +
                    '<p data-zh="Windows 安装包尚未发布，可先在网页上调查大厅座钟。">'
                    'The Windows download is pending. Try the hall clock investigation in your browser.</p></div>'
                    '<div class="download-links">'
                    '<a class="primary" href="#manor" data-zh="在线查案">Play in the browser</a>'
                    '<a href="https://github.com/HCPLab-SYSU/WorldAgent-Benchmark/releases" '
                    'data-zh="查看发布记录">View releases</a>' + text[end:])
            target.write_text(text, encoding="utf-8")
        else:
            shutil.copyfile(src, target)
        hashes[name.as_posix()] = hashlib.sha256(target.read_bytes()).hexdigest()
    for path in stale:
        path.unlink()
    manifest.write_text(json.dumps(hashes, sort_keys=True, indent=2) + "\n", encoding="utf-8")
    print(f"Built {len(files)} public files in {output}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, default=ROOT / "_site")
    parser.add_argument("--check-release", action="store_true", help="Use gh to check the published assets")
    args = parser.parse_args()
    build(args.output, pending=args.check_release and not has_release())
