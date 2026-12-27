# 完整保留日志，仅允许驱动明确报告的两种标准同步回退。其他警告一律复查。
function Test-EbonyPlaybackIssue([string]$LogText) {
    $fallbacks = @(
        'WARNING: The requested V-Sync mode Mailbox is not available. Falling back to V-Sync mode Enabled.',
        'WARNING: The requested V-Sync mode Disabled is not available. Falling back to V-Sync mode Enabled.'
    )
    foreach($line in $LogText -split '\r?\n'){
        if($line -cin $fallbacks){Write-Host $line; continue}
        if($line -match '^(?:SCRIPT ERROR|ERROR|FAIL |WARNING:)'){return $true}
    }
    return $false
}
