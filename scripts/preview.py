"""Serve a built site at the project URL, with optional, verified local release files."""
import argparse
import hashlib
import io
from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
from urllib.parse import parse_qs, urlsplit

ROOT = Path(__file__).resolve().parents[1]
SITE = ROOT / "_site"
BASE = "/WorldAgent-Benchmark/"
TAG = "ebony-manor-v3.1.1"
BUNDLE = "EbonyManor-Native-v3.1.1-Win64.zip"
SHA256 = "fc5dab47fa10e0996a193d4d23a587ff871c5a22a408680f629db3eed2fad762"
REMOTE = f"https://github.com/HCPLab-SYSU/WorldAgent-Benchmark/releases/download/{TAG}/"
DOWNLOAD = BASE + "downloads/"


class PreviewServer(ThreadingHTTPServer):
    request_queue_size = 64


class Handler(SimpleHTTPRequestHandler):
    def list_directory(self, path):
        self.send_error(404)

    def send_head(self):
        request = urlsplit(self.path)
        path = request.path
        if path in ("/", BASE[:-1]):
            self.send_response(302)
            lang = "zh" if parse_qs(request.query).get("lang") == ["zh"] else "en"
            self.send_header("Location", BASE + "?lang=" + lang)
            self.end_headers()
            return
        if not path.startswith(BASE):
            self.send_error(404)
            return
        if path in (DOWNLOAD + BUNDLE, DOWNLOAD + BUNDLE + ".sha256") and self.server.release:
            self.directory = str(self.server.release)
            self.path = "/" + path.split("/")[-1]
        elif self.server.release and path in (BASE+"cases/ebony-manor/", BASE+"cases/ebony-manor/index.html"):
            data = (SITE / "cases/ebony-manor/index.html").read_bytes().replace(REMOTE.encode(), DOWNLOAD.encode())
            self.send_response(200)
            self.send_header("Content-Type", "text/html; charset=utf-8")
            self.send_header("Content-Length", str(len(data)))
            self.end_headers()
            return io.BytesIO(data)
        else:
            self.path = self.path[len(BASE)-1:]
        return super().send_head()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--port", type=int, default=18764)
    parser.add_argument("--open", action="store_true", help="Open the preview in the default browser")
    parser.add_argument("--release", type=Path, help="Folder containing the Win64 ZIP and .sha256")
    args = parser.parse_args()
    if not (SITE / "index.html").is_file():
        parser.error("Build the site first with python scripts/build_pages.py")
    if args.release:
        with (args.release / BUNDLE).open("rb") as archive:
            digest = hashlib.file_digest(archive, "sha256").hexdigest()
        if digest != SHA256 or (args.release / (BUNDLE + ".sha256")).read_text().split()[0] != digest:
            parser.error("Release checksum mismatch")
    with PreviewServer(("127.0.0.1", args.port), partial(Handler, directory=str(SITE))) as server:
        server.release = args.release
        home = f"http://127.0.0.1:{args.port}{BASE}?lang=en"
        print(home, flush=True)
        if args.open:
            import webbrowser
            webbrowser.open(home)
        server.serve_forever()


if __name__ == "__main__":
    main()
