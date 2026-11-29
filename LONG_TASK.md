# Long task protocol

For units that take many sessions. A session can be cut off without warning; the files are the memory.

1. **Pick.** If a folder `state/tasks/<id>/` has `STATUS.md` whose first line is `ACTIVE`, continue it. Otherwise take the first entry in `state/LONG_QUEUE.md` that is still needed and that `bash scripts/claim.sh <worker-name> <id>` grants.
2. **Re-check at the start of every session** (and about hourly) that the unit is still needed. If not: first line of `STATUS.md` becomes `STOPPED: <reason>`, drop the claim, mark it in the queue, pick the next.
3. **Keep in `state/tasks/<id>/`:**
   - `STATUS.md`: first line `ACTIVE`, `DONE: <delivery reference>` or `STOPPED: <reason>`; then the plan as a numbered list of steps each marked todo / done / stuck; then a dated log, newest first, of what each session did and what failed.
   - Work products that already pass partial checks.
4. **Checkpoint after every completed step**, before starting the next. A session that ends without updating `STATUS.md` has wasted its work.
5. **Finish** through `scripts/check.sh` and `scripts/deliver.sh` exactly as in `WORKER_BRIEF.md`, then mark `DONE`.
6. **Give up** only with a concrete reason written in `STATUS.md`.

## Session report
Task id, what moved this session, what is left, estimated sessions remaining, delivery reference if finished.
