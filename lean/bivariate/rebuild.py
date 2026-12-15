"""Build each project module from its source, ignoring the Lake build
directory for project modules.  The stamp includes the dependency stamps.
Run with lake env python3 rebuild.py after fetching the dependencies.
Set EP634_JOBS to adjust parallelism.  Use verify.py for a mandatory clean run."""
import hashlib, os, pathlib, subprocess as sp, concurrent.futures as cf, re, sys, time
P = pathlib.Path
root = P(__file__).resolve().parent
os.chdir(root)
out = P(os.environ.get('EP634_BUILD', root / 'replay-build'))
(out/'EP634').mkdir(parents=True, exist_ok=True)
paths = [P(p).resolve() for p in os.environ['LEAN_PATH'].split(os.pathsep) if p]
os.environ['LEAN_PATH'] = os.pathsep.join(map(str, [out]+[p for p in paths if p!=(root/'.lake/build/lib/lean').resolve() and not (p/'EP634').exists()]))
ver = sp.check_output(['lean','--version'])
print(ver.decode().strip(), flush=True)
def mod(p): return '.'.join(p.with_suffix('').parts)
sources = sorted(P('EP634').glob('*.lean'))+[P('EP634.lean')]
src = {mod(p):p for p in sources}
deps = {n:re.findall(r'^import (EP634[\w.]*)',p.read_text(),re.M) for n,p in src.items()}
seen = {}
def build(n):
    p = src[n]
    o = (out/p).with_suffix('.olean')
    stamp = o.with_suffix('.sha')
    data = p.read_bytes()
    h = hashlib.sha256(ver+data+b''.join(seen[d] for d in deps[n])).hexdigest().encode()
    if o.exists() and stamp.exists() and stamp.read_bytes()==h:
        return h
    t = time.monotonic()
    pr = sp.run(['lean','-j2','-o',str(o),str(p)],stdout=sp.PIPE,stderr=sp.STDOUT)
    o.with_suffix('.log').write_bytes(pr.stdout)
    if pr.returncode:
        print('FAIL', n, pr.stdout.decode()[:1800],flush=True)
        raise SystemExit(1)
    if p.read_bytes() != data: raise RuntimeError(n)
    stamp.write_bytes(h)
    print('PASS', n, '%.2fs'%(time.monotonic()-t), flush=True)
    return h
todo = set(sys.argv[1:] or src)
def include(n):
    for d in deps[n]:
        if d not in todo:
            todo.add(d)
            include(d)
for n in list(todo): include(n)
running = {}
jobs = int(os.getenv('EP634_JOBS','4'))
with cf.ThreadPoolExecutor(jobs) as pool:
    while todo or running:
        for n in sorted(todo):
            if len(running)>=jobs: break
            if all(d in seen for d in deps[n]):
                running[pool.submit(build,n)] = n
                todo.remove(n)
        if not running: raise SystemExit(f'cycle: {todo}')
        for task in cf.wait(running, return_when=cf.FIRST_COMPLETED).done:
            seen[running.pop(task)] = task.result()
print('OK',len(seen),'modules',flush=True)

