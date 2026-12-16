$ErrorActionPreference = 'Stop'

. "$PSScriptRoot\write-hook-payload.ps1"
$payload = [Console]::In.ReadToEnd()
Write-HookPayload -EventName 'userPromptSubmitted' -Payload $payload

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$logDirectory = Join-Path $repositoryRoot 'logs'
$logPath = Join-Path $logDirectory 'session.log'

New-Item -ItemType Directory -Force -Path $logDirectory | Out-Null
Add-Content -LiteralPath $logPath -Value "userPromptSubmitted: $(Get-Date -Format o)"
'{}'
