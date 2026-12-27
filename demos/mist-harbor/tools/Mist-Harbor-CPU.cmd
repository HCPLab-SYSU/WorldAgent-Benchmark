@echo off
setlocal
set "browser=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%browser%" set "browser=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if not exist "%browser%" set "browser=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%browser%" (
  echo Chrome or Edge is required.
  pause
  exit /b 1
)
set "page=%~dp0Mist-Harbor.html"
if not exist "%page%" (
  echo Keep this launcher next to Mist-Harbor.html.
  pause
  exit /b 1
)
start "" /belownormal "%browser%" --user-data-dir="%LOCALAPPDATA%\AstraMistHarbor\SoftwareViewer" --no-first-run --no-default-browser-check --disable-extensions --disable-background-networking --disable-sync --disable-gpu --disable-accelerated-2d-canvas --use-gl=angle --use-angle=swiftshader --disable-gpu-compositing --disable-gpu-rasterization --disable-accelerated-video-decode --disable-accelerated-video-encode --app="file:///%page:\=/%?renderer=cpu&study=gouache&mode=walk"
