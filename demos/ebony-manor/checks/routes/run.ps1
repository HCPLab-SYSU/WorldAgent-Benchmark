[CmdletBinding()]
param(
    [Parameter(Mandatory)] [string] $Godot,
    [Parameter(Mandatory)] [string] $Output,
    [string] $Python = 'python',
    [switch] $PlanOnly
)
$ErrorActionPreference = 'Stop'
$stage = & (Join-Path $PSScriptRoot 'capture.ps1') -Godot $Godot -Output $Output | Select-Object -Last 1
function Invoke-RouteProjection([string]$Tool) {
    & $Python -X utf8 -B (Join-Path $PSScriptRoot ($Tool+'.py')) $stage | Tee-Object -FilePath (Join-Path $stage ($Tool+'.log'))
    if($LASTEXITCODE -ne 0){throw "Measurement $Tool failed in $stage"}
}
Invoke-RouteProjection 'audit'
if ($PlanOnly){return}
Invoke-RouteProjection 'times'
$log=Join-Path $stage 'poses.log'
& $Godot --headless --audio-driver Dummy --path $stage --script res://poses.gd --quit-after 8 --log-file $log
if($LASTEXITCODE -ne 0 -or !(Select-String -LiteralPath $log -Pattern '^Captured ' -Quiet) -or (Select-String -LiteralPath $log -Pattern 'SCRIPT ERROR|^ERROR:' -Quiet)){throw "Pose capture failed. See $log"}
Invoke-RouteProjection 'skin'
Invoke-RouteProjection 'leaves'
Invoke-RouteProjection 'passing'
$impact=Get-Content -LiteralPath (Join-Path $stage 'impacts.json') -Raw -Encoding utf8 | ConvertFrom-Json
if($impact){throw "Check the mesh contacts reported in $stage/impacts.json"}
if(Test-Path -LiteralPath (Join-Path $stage 'leaf_candidates.json')){throw "Review the possible door contacts in $stage/leaf_candidates.json"}
Write-Output "Route review clean. Evidence $stage"

