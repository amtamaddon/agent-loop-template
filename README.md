# Agent loop template

A self-running agent loop for Claude Code: a heartbeat wakes a session, the session reads one runbook, does one cycle, hands units of work to worker agents, accepts results only when an outside checker passes, and writes everything down so the next cycle (or a replacement agent) can continue.

Proven on the Left to Solve math project (Nov 2026): about 24 hours unattended, 43 checked submissions, 20 credited.

## Files

| File | Role | Edit per project? |
|---|---|---|
| `LOOP.md` | What one cycle does. The heartbeat prompt points here. | No |
| `PROJECT.md` | Goal, approvals, limits, work source, checker, scripts. | **Yes: fill every slot** |
| `WORKER_BRIEF.md` | What a worker agent does with one batch of units. | Lightly |
| `LONG_TASK.md` | Protocol for units that take many sessions (checkpointing). | No |
| `SCHEDULE.md` | How to start, stop and move the heartbeat. | No |
| `scripts/claim.sh` | Shared claims log so two agents never take the same unit. | No |
| `scripts/next_batch.py` | Turns a list of candidate ids into a fresh batch file, skipping seen or claimed ones. | No |
| `scripts/find_work.sh` | Prints candidate unit ids, one per line. | **Yes: write it** |
| `scripts/check.sh` | The checker: exit 0 only if a unit's result is correct. | **Yes: write it** |
| `scripts/deliver.sh` | The one side effect that makes a result count (PR, load to production, send to a queue). | **Yes: write it** |
| `state/` | Logs, batches, per-unit task folders. Never edit by hand while agents run. | No |
| `examples/left-to-solve.md` | How the math project filled the slots. | Reference |

## Start a new project
Fastest: paste the prompt in `START_PROMPT.md` into a new Claude Code session. By hand:
1. Copy this folder: `cp -r agent-loop-template <new-project>`.
2. Fill `PROJECT.md`. If you cannot name the checker in one sentence, stop: the loop is not safe to leave alone without one.
3. Write `scripts/find_work.sh`, `scripts/check.sh` and `scripts/deliver.sh`. Test each by hand on one unit.
4. Run one cycle by hand: tell Claude Code "Read <path>/LOOP.md and do one cycle." Read the summary and the logs.
5. Only then start the heartbeat (`SCHEDULE.md`).

## Rules that make it safe unattended
- Nothing counts until `check.sh` passes. Workers never decide that their own work is good.
- Every side effect goes through one script. Workers never improvise git, API, database or email calls.
- Limits and owner approvals live in `PROJECT.md`, not in anyone's memory.
- Anything involving money, outside contact or deletion stops and waits for the owner.
- Size the number of agents to the plan's usage limit, not to the amount of work.
