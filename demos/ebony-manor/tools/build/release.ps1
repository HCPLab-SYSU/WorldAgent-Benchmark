[CmdletBinding()]
param(
  [string]$Engine=$env:GODOT,
  [string]$Template=$env:GODOT_TEMPLATE,
  [switch]$Archive,
  [string]$Python='python',
  [switch]$SkipStamp,
  [string]$Destination,
  [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9._-]*$')][string]$BuildLabel
)
$ErrorActionPreference='Stop'
if(!$Engine -or !$Template){throw "Provide -Engine (4.5.1 console exe) and -Template (windows_release_x86_64.exe)."}
$enginePath=(Resolve-Path -LiteralPath $Engine).Path
$templatePath=(Resolve-Path -LiteralPath $Template).Path
$root=Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
if(!$Destination){$Destination=Join-Path $root 'dist'}
$out=New-Item -ItemType Directory -Path $Destination -Force
if (Get-ChildItem -LiteralPath $out.FullName -Force | Select-Object -First 1) {
  throw 'Choose an empty -Destination for a complete build.'
}
$game=Join-Path $root 'game'
$versionMatch = Select-String -LiteralPath (Join-Path $game 'project.godot') -Pattern '^config/version="(\d+\.\d+\.\d+)"$'
if (!$versionMatch) { throw 'Missing application version in game/project.godot.' }
$version = $versionMatch.Matches[0].Groups[1].Value
if (!$BuildLabel) { $BuildLabel = "v$version" }
if ($BuildLabel -match '^v\d+\.\d+\.\d+$' -and $BuildLabel -ne "v$version") { throw 'Release label and project version disagree.' }
$exe=Join-Path $out.FullName 'EbonyManor.exe'
$pck=Join-Path $out.FullName 'EbonyManor.pck'
$prior,$app,$local=$env:EBONY_OUT,$env:APPDATA,$env:LOCALAPPDATA
$scratch=Join-Path ([IO.Path]::GetTempPath()) ('EbonyPack-'+[guid]::NewGuid().ToString('N'))
try{
  $env:APPDATA=(New-Item -ItemType Directory -Path "$scratch\User" -Force).FullName
  $env:LOCALAPPDATA=(New-Item -ItemType Directory -Path "$scratch\Local" -Force).FullName
  $env:EBONY_OUT=$pck
  & $enginePath --headless --audio-driver Dummy --no-header --path $game --script (Join-Path $PSScriptRoot 'pack.gd')
  if($LASTEXITCODE -ne 0 -or !(Test-Path -LiteralPath $pck)){throw 'Could not create the native pack.'}
}finally{
  $env:EBONY_OUT,$env:APPDATA,$env:LOCALAPPDATA=$prior,$app,$local
  if((Test-Path -LiteralPath $scratch) -and (Resolve-Path -LiteralPath $scratch).Path -eq $scratch){
    Remove-Item -LiteralPath $scratch -Recurse -Force
  }
}
Copy-Item -LiteralPath $templatePath -Destination $exe -Force
if(!$SkipStamp){
  & (Join-Path $PSScriptRoot 'stamp.ps1') -Program $exe -IconFile (Join-Path $game 'art/seal.png')
  & $Python -B -X utf8 (Join-Path $PSScriptRoot 'version_info.py') $exe $version
  if($LASTEXITCODE -ne 0){throw 'The game version resource could not be verified.'}
}
Copy-Item -LiteralPath (Join-Path $root 'licenses') -Destination $out.FullName -Recurse -Force
$readme=Join-Path $out.FullName '开始游戏.txt'
Copy-Item -LiteralPath (Join-Path $PSScriptRoot '开始游戏.txt') -Destination $readme -Force
foreach ($name in 'Start Here.txt','Play Story.cmd','Windowed.cmd','Start Investigation.cmd','播放剧情.cmd','窗口启动.cmd','开始调查.cmd') {
  Copy-Item -LiteralPath (Join-Path $PSScriptRoot $name) -Destination $out.FullName
}
$runtime=Join-Path $out.FullName 'runtime'
& $Python -B -X utf8 (Join-Path $root 'runtime/build_kernel.py') --destination $runtime
if($LASTEXITCODE -ne 0 -or !(Test-Path -LiteralPath "$runtime/ManorKernel.exe")){throw 'Could not build native detective kernel.'}
$kernelVersion = [Diagnostics.FileVersionInfo]::GetVersionInfo((Join-Path $runtime 'ManorKernel.exe')).ProductVersion
if($kernelVersion -ne $version){throw "Companion $kernelVersion does not match game $version."}
if(!(Get-Content -LiteralPath $readme -Encoding UTF8 -TotalCount 1).Contains($version)){throw 'Wrong version in player guide.'}
$hashes=Join-Path $out.FullName 'SHA256SUMS.txt'
$files=@(Get-ChildItem $out.FullName -Recurse -File | Sort-Object FullName)
$manifest=foreach($file in $files){
  $rel=$file.FullName.Substring($out.FullName.Length+1).Replace('\','/')
  if($rel -match '(?i)\.(sqlite3?|key|env|log|js|html|py|pyo|pyc|ts|css|mjs)$'){throw "Unexpected distribution file: $rel"}
  $digest=(Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
  "$digest  $rel"
}
[IO.File]::WriteAllLines($hashes,[string[]]$manifest,[Text.UTF8Encoding]::new($false))
if($Archive){
  $zip=Join-Path $out.FullName "EbonyManor-Native-$BuildLabel-Win64.zip"
  Add-Type -AssemblyName System.IO.Compression.FileSystem
  $entries=@($files)+(Get-Item -LiteralPath $hashes)
  $bundle=[IO.Compression.ZipFile]::Open($zip,[IO.Compression.ZipArchiveMode]::Create)
  try{
    foreach($file in $entries){
      $name='EbonyManor-Native/'+$file.FullName.Substring($out.FullName.Length+1).Replace('\','/')
      [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($bundle,$file.FullName,$name,[IO.Compression.CompressionLevel]::Fastest)
    }
  }finally{$bundle.Dispose()}
  $sum=(Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant()
  "$sum  $(Split-Path -Leaf $zip)" | Set-Content -LiteralPath ($zip+'.sha256') -Encoding ascii
  & $Python -B -X utf8 (Join-Path $root 'checks/distribution/check.py') $zip --bilingual
  if($LASTEXITCODE -ne 0){throw 'Windows archive verification failed.'}
  Get-Content -LiteralPath ($zip+'.sha256')
}
Write-Output "Native distribution: $($out.FullName) ($($files.Count) files plus manifest)"
