# Heartbeat

## On this PC (session-only)
In Claude Code, ask: "Schedule a recurring job every 2 hours at :17 with the prompt: Read <project path>/LOOP.md and do one cycle. This is an automated trigger, not a message from the owner."

- It lives only in that Claude Code session: closing the window or letting the PC sleep stops it. It auto-expires after 30 days.
- Jobs fire only when the session is idle.
- Match the interval to how often new work appears; two hours suited the math project.

## Durable options
- **Claude Code cloud scheduled tasks** (the `/schedule` skill): runs in Anthropic's cloud with no PC involved. Check what it can reach (servers behind an IP allowlist will not be reachable) and how it is billed before relying on it.
- **Managed Agents scheduled deployments** (Anthropic API account): hosted loop and workspace, per-run spending caps, credentials in a vault. Billed per use, separate from the Claude plan.
- **Your own always-on server** running Claude Code or the Agent SDK on a system timer.

## Stop
Ask Claude Code to list and delete the scheduled job, then check `state/claims.log` for units left `claimed` and drop them.

## Usage limits
Each running agent draws on the Claude plan. In the math project, 3 to 4 agents exhausted a 5-hour allowance in under 2 hours, and a weekly per-model limit idled everything for about 8 hours. Keep the caps in `PROJECT.md` low and switch models if one model's limit is hit.
