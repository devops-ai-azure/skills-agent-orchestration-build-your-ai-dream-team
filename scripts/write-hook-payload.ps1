function Write-HookPayload {
    param(
        [Parameter(Mandatory = $true)][string]$EventName,
        [Parameter(Mandatory = $true)][string]$Payload
    )

    $logDirectory = Join-Path (Split-Path -Parent $PSScriptRoot) 'logs'
    $logPath = Join-Path $logDirectory 'hook-payloads.jsonl'
    New-Item -ItemType Directory -Force -Path $logDirectory | Out-Null

    $record = [ordered]@{
        event = $EventName
        timestamp = (Get-Date -Format o)
        payload = $Payload
    } | ConvertTo-Json -Compress

    $sha = [System.Security.Cryptography.SHA256]::Create()
    try {
        $hash = [BitConverter]::ToString($sha.ComputeHash(
            [System.Text.Encoding]::UTF8.GetBytes($logPath.ToLowerInvariant())
        )).Replace('-', '')
    } finally {
        $sha.Dispose()
    }

    $mutex = [System.Threading.Mutex]::new($false, "CopilotHookPayload-$hash")
    try {
        if (-not $mutex.WaitOne(8000)) {
            throw 'Timed out waiting to write the hook payload log.'
        }
        try {
            [System.IO.File]::AppendAllText(
                $logPath, "$record`n", [System.Text.UTF8Encoding]::new($false)
            )
        } finally {
            $mutex.ReleaseMutex()
        }
    } finally {
        $mutex.Dispose()
    }
}
