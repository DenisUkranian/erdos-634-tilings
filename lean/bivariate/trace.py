"""Read the direct-dependency map emitted by Replay.lean.
Print a shortest dependency path, or verify the entire classification closure.
Examples: python3 trace.py EP634.Code.exists_seven
          python3 trace.py EP634.Box.index_ge EP634.positive_case
"""
from collections import deque
from pathlib import Path
import argparse, csv

p = argparse.ArgumentParser(description=__doc__)
p.add_argument("target", nargs="?")
p.add_argument("source", nargs="?", default="EP634.Structure.classification")
p.add_argument("--map", default=str(Path(__file__).resolve().parent / "logs/dependencies.tsv"))
args = p.parse_args()
with open(args.map,encoding="utf-8") as f:
    rows = list(csv.DictReader(f,delimiter="\t"))
deps = {row["declaration"]: row["direct_project_dependencies"].split() for row in rows}
if len(rows) != len(deps): raise SystemExit("Duplicate declarations")
def closure(start):
    if start not in deps: raise SystemExit("Unknown declaration: "+start)
    todo = deque([start])
    parent = {start:None}
    while todo:
        n = todo.popleft()
        for m in deps[n]:
            if m not in parent:
                parent[m] = n
                todo.append(m)
    return parent
root = "EP634.Structure.classification"
marked = {row["declaration"] for row in rows if row["classification"]=="yes"}
if set(closure(root)) != marked: raise SystemExit("Closure mismatch")
print(f"Direct dependencies match all {len(marked)} marked declarations of {root}.")
if args.target:
    found = closure(args.source)
    t = args.target
    if t not in found: raise SystemExit(f"No path from {args.source} to {t}")
    path = []
    while t is not None:
        path.append(t)
        t=found[t]
    for i,name in enumerate(reversed(path)): print(f"{i:>2}  {name}")

