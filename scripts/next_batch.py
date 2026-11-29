"""Turn candidate unit ids into a fresh batch file.

Usage (from the project folder):
    bash scripts/find_work.sh | python scripts/next_batch.py [--split N]

Reads ids (one per line) on stdin, drops blanks, ids already in state/seen.txt,
and ids with any line in state/claims.log. Writes the rest to
state/batches/<UTC stamp>[_<k>].txt (split into N files if asked), adds every
input id to state/seen.txt, and prints the batch paths and counts.
"""
import io
import os
import sys
import time

sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')
sys.stdin = io.TextIOWrapper(sys.stdin.buffer, encoding='utf-8')

split = 1
if '--split' in sys.argv:
    split = max(1, int(sys.argv[sys.argv.index('--split') + 1]))

os.makedirs('state/batches', exist_ok=True)
seen_path, claims_path = 'state/seen.txt', 'state/claims.log'
seen = set(open(seen_path, encoding='utf-8').read().split()) if os.path.exists(seen_path) else set()
claimed = set()
if os.path.exists(claims_path):
    for line in open(claims_path, encoding='utf-8'):
        parts = line.split()
        if len(parts) >= 3:
            claimed.add(parts[2])

incoming = [l.strip() for l in sys.stdin if l.strip()]
fresh = [i for i in dict.fromkeys(incoming) if i not in seen and i not in claimed]

if not fresh:
    print('nothing new (%d candidates, all seen or claimed)' % len(incoming))
else:
    stamp = time.strftime('%Y%m%dT%H%MZ', time.gmtime())
    for k in range(split):
        part = fresh[k::split]
        if not part:
            continue
        name = 'state/batches/%s%s.txt' % (stamp, '' if split == 1 else '_%d' % (k + 1))
        open(name, 'w', encoding='utf-8', newline='\n').write('\n'.join(part) + '\n')
        print(name, len(part))

open(seen_path, 'w', encoding='utf-8', newline='\n').write('\n'.join(sorted(seen | set(incoming))) + '\n')
