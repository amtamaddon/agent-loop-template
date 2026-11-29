# Example: Left to Solve (Nov 2026)

How the math project in the project's `.oma/` folder maps onto this template. It was built before the template, so its file names differ.

| Template slot | Math project |
|---|---|
| Goal | Lean-checked first solves on lefttosolve.com credited to the owner's GitHub account |
| Unit | One problem id (e.g. `mo-361305`, `oeis-a223240`) |
| `find_work.sh` | `refresh_new.py`: statements in upstream `main` with no merged proof and no open pull request |
| `next_batch.py` | Same job, split into `_A` / `_B` lists |
| `check.sh` | `rcheck.sh`: copies the proof to an AWS server and runs the site's own checker; passes on `VERDICT accepted` |
| `deliver.sh` | `submit.sh`: opens the pull request from a separate git worktree |
| Status of deliveries | `gh pr list --author <owner>` plus the site's API for who is credited |
| Health check | `ssh` to the Lean server, shutdown cap still set |
| `LOOP.md` | `CYCLE.md` |
| `WORKER_BRIEF.md` | `AGENT_BRIEF.md` + `CYCLE_AGENT.md` |
| `LONG_TASK.md` | `LONGHAUL.md`, queue `LONG_CANDIDATES.md`, folders `long/<id>/` |
| Slots | 1 sweep + 1 long-haul, 2 agents total |
| Heartbeat | Session-only, every 2 hours at :17 |

## Lessons that shaped the template
- The site's own "is it free?" signal was hours stale; 23 of 41 early submissions lost to proofs already queued elsewhere. Check the real source of truth right before working and again right before delivering.
- A one-hour cap per unit discarded the most valuable work (provable but long). Hence a separate long-task slot with no time limit and checkpoint files.
- Four agents exhausted the plan's 5-hour allowance in under two hours; a weekly per-model limit idled everything for eight. Caps belong in `PROJECT.md`.
- Workers sometimes chained "check for rivals" and "submit" in one command and submitted anyway. Deliver only through a script that refuses without a recorded check pass.
