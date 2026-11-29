# One prompt to start a self-running agent

Paste the block below into a new Claude Code session, replacing the template path and the three lines in angle brackets. Everything else (copying the template, writing the scripts, a supervised first cycle, the heartbeat) follows from it.

```
Set up a self-running agent loop for this goal, using the template in <path to this template folder> (read its README.md first).

Goal: <what done looks like, in one or two sentences>
Checker: <how a result is objectively verified: tests, row counts against the source, a proof checker, a reproducer>
Approved: <what it may do without asking: e.g. open PRs under account X, write to staging table Y, spend up to $N/day on existing servers>

Steps:
1. Copy the template to a new sibling folder named <short-name> and fill PROJECT.md from the goal, checker and approvals above. If the checker is vague, propose a concrete one and ask me before going further; a loop without an objective checker must not run unattended.
2. Write scripts/find_work.sh, scripts/check.sh and scripts/deliver.sh. Test each by hand on one real unit and show me the output.
3. Run one full cycle of LOOP.md yourself, with at most one worker, and show me the summary and the log lines.
4. When I say go, schedule the heartbeat as SCHEDULE.md describes and tell me how to stop it.

Anything outside the approvals (money, contacting people, deleting data, creating cloud resources) stops and asks me.
```

## Why it is a prompt plus files, not a prompt alone
The prompt starts the loop; the files keep it alive. Every wake-up of the heartbeat is a fresh read of `LOOP.md` and `PROJECT.md`, and every worker reads its brief from disk. A single prompt held only in a conversation would be lost when the session ends, its context fills, or a usage limit cuts it off, and it could not be shared by several workers.
