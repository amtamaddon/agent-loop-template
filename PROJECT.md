# Project: <name>

Fill every `<...>`. A loop with an empty slot here is not ready to run unattended.

## Goal
<One or two sentences: what done looks like and who benefits.>

## Owner approvals (dated)
- <e.g. 2026-11-28: may open public pull requests under GitHub account X>
- <e.g. may spend up to $N/day on AWS, existing servers only>
- Everything not listed here needs the owner's yes first.

## Unit of work
<What one unit is (a file, a payer, a problem, a ticket) and how its id is written.>

## Work source
`scripts/find_work.sh` prints candidate ids. Source: <where they come from>. Already-done ids are filtered by `next_batch.py` using `state/seen.txt` and the claims log.

## Checker
`scripts/check.sh <id>` exits 0 only if the result for that unit is correct. It checks: <list the concrete checks, e.g. row counts match source, schema valid, 20 sampled values match raw file, Lean kernel accepts proof>.
The checker must not depend on the worker's own judgment.

## Delivery
`scripts/deliver.sh <id> "<one-line summary>"` performs the single side effect that makes a result count: <e.g. promote staging table to production / open a pull request / write to outbox for the owner>. It refuses unless `check.sh <id>` passed.

## Status of earlier deliveries
Command: <e.g. gh pr list ... / SQL query on load log>. Accepted means: <...>.

## Health checks
- <e.g. ssh -i ~/.ssh/key host uptime>
- <e.g. disk below 80%>

## Slots and caps
- Short-unit workers: at most <1> at a time.
- Long-unit workers: at most <1> at a time.
- Total agents across slots: at most <2> (the Claude plan's usage limit is the real ceiling).
- Worker time budget: <60> minutes for short units; long units have no limit but checkpoint after every step.

## Stop and ask the owner
- <anything client-facing, anything that deletes data, any spend outside the approval, any new kind of action>

## Infrastructure notes
<servers, paths, credentials location (never the credential itself), shutdown caps, IP allowlists>
