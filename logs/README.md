# gh600-agent-lab

## Copilot hooks

The [hook configuration](.github/hooks/project-hooks.json) runs PowerShell
scripts at these points in a Copilot session:

| Event | When it runs |
| --- | --- |
| `sessionStart` | A session starts or resumes. |
| `userPromptSubmitted` | A user submits a prompt. |
| `preToolUse` | Before a tool runs. |
| `postToolUse` | After a tool succeeds. |
| `sessionEnd` | A session ends. |

Copilot sends each event as JSON on standard input. The scripts append the
event to the logs described below and return `{}` to Copilot, without changing
the prompt or making a tool permission decision. The tool hooks accept both
`toolName` and `tool_name`. Failed tool calls are not logged by `postToolUse`;
there is no failure hook configured.

The configuration specifies Windows PowerShell commands only. Open this
repository in a trusted VS Code workspace with Copilot hooks enabled, then
start a Copilot session and use a tool to generate events. Organization
policies may restrict hooks. A session-end event depends on the runtime
actually ending the session and invoking the hook.

## Logs

Both files are relative to the repository root and are appended to; there is
no automatic rotation or deletion.

- [`logs/session.log`](logs/session.log) is a short, human-readable event
  history with timestamps. Tool events also include the tool name. This file
  is **tracked by Git**, so its changes can be committed.
- `logs/hook-payloads.jsonl` contains the complete input supplied to each
  configured hook. Each line is a JSON object with `event`, `timestamp`,
  and `payload`. The `payload` is the original JSON input stored as a string,
  so parse it separately to inspect its fields. This file is Git-ignored.
  Concurrent hook writes are serialized.

For example, from PowerShell in the repository root:

```powershell
# View recent event summaries.
Get-Content .\logs\session.log -Tail 10

# Decode the most recent full payload.
$record = Get-Content .\logs\hook-payloads.jsonl -Tail 1 | ConvertFrom-Json
$record | Select-Object event, timestamp
$record.payload | ConvertFrom-Json | Format-List *
```

**Privacy:** Full payloads can contain prompts, tool arguments and results,
source code, credentials, or other sensitive information. Git-ignored does not
mean encrypted or private from other users of the machine. Protect the file,
avoid sharing it, and delete it when testing is finished:

```powershell
Remove-Item -LiteralPath .\logs\hook-payloads.jsonl
```

Future events recreate the file. Reading a log through a Copilot tool can
itself put its contents into the payload log and make the log grow quickly.

## Limitations

Hook payloads show only what Copilot passes to each configured hook. They do
not include the complete model context, private reasoning, final assistant
responses, or token usage. A tool result is limited to the result supplied to
the hook, which may not represent every underlying operation.

See the [GitHub Copilot hooks reference](https://docs.github.com/en/copilot/reference/hooks-reference)
for the event payloads, lifecycle, error behavior, and configuration options.