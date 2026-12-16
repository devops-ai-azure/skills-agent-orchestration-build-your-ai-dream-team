$ErrorActionPreference = 'Stop'

. "$PSScriptRoot\write-hook-payload.ps1"
$payload = [Console]::In.ReadToEnd()
$event = $payload | ConvertFrom-Json
$toolName = if ($null -ne $event.toolName) { $event.toolName } else { $event.tool_name }
if ($toolName -isnot [string] -or [string]::IsNullOrWhiteSpace($toolName)) {
    throw 'postToolUse event must include a tool name.'
}
$encodedToolName = ConvertTo-Json -InputObject $toolName -Compress
Write-HookPayload -EventName 'postToolUse' -Payload $payload

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$logDirectory = Join-Path $repositoryRoot 'logs'
$logPath = Join-Path $logDirectory 'session.log'

New-Item -ItemType Directory -Force -Path $logDirectory | Out-Null
Add-Content -LiteralPath $logPath -Value "postToolUse: $(Get-Date -Format o) toolName=$encodedToolName"
'{}'
