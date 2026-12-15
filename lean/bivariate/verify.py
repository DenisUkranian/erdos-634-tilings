"""Rebuild in a temporary folder, then audit and replay exactly those objects."""
from pathlib import Path
import os, re, subprocess as sp, sys, tempfile, hashlib

root = Path(__file__).resolve().parent
os.chdir(root)
records = Path(sys.argv[1] if len(sys.argv) == 2 else "verification")
records.mkdir(exist_ok=True)
files = sorted(Path("EP634").glob("*.lean")) + [Path("EP634.lean")]
mods = {'.'.join(p.with_suffix('').parts): p for p in files}
seen = set()
def visit(name):
    if name in seen: return
    seen.add(name)
    s = mods[name].read_text()
    if re.search(r'\b(axiom|sorry|admit|native_decide|unsafe|implemented_by|run_tac|extern|partial|sorryAx)\b',s):
        raise RuntimeError('source review required for '+name)
    for dep in re.findall(r'^import (EP634\.\w+)',s,re.M): visit(dep)
visit('EP634')
if set(mods) != seen: raise RuntimeError('unimported source')
def digest():
    return ''.join(hashlib.sha256(p.read_bytes()).hexdigest()+'  '+str(p)+'\n'
        for p in files+[Path("Audit.lean"),Path("Replay.lean")])
before = digest()
def execute(args, name):
    print('Running',' '.join(args),flush=True)
    p=sp.run(args,stdout=sp.PIPE,stderr=sp.STDOUT,text=True)
    s=p.stdout
    if name == 'replay' and 'DEPENDENCIES BEGIN\n' in s and 'DEPENDENCIES END\n' in s:
        a,b=s.split('DEPENDENCIES BEGIN\n')
        deps,c=b.split('DEPENDENCIES END\n')
        (records/'dependencies.tsv').write_text(deps)
        s=a+c
    (records/(name+'.log')).write_text(s)
    if p.returncode or re.search(r'error:|warning:|PANIC|sorryAx|uncaught exception',s):
        print(s[-2500:])
        raise SystemExit(f'{name} failed with status {p.returncode}')
    return s
with tempfile.TemporaryDirectory(prefix='ep634-') as tmp:
    out = Path(tmp).resolve()
    os.environ['EP634_BUILD'] = str(out)
    paths = [Path(p).resolve() for p in os.environ['LEAN_PATH'].split(os.pathsep) if p]
    paths = [p for p in paths if (p != (root/'.lake/build/lib/lean').resolve()
              and not (p/'EP634').exists() and not (p/'EP634.olean').exists())]
    os.environ['LEAN_PATH'] = os.pathsep.join(map(str,paths))
    b = execute([sys.executable, 'rebuild.py'],'build')
    if b.count('PASS EP634') != len(mods) or f'OK {len(mods)} modules' not in b:
        raise RuntimeError('incomplete build')
    for f in out.rglob('*.log'):
        if f.read_text().strip(): raise RuntimeError(f.read_text()[:2000])
    print(b.splitlines()[0], b.splitlines()[-1],flush=True)
    os.environ['LEAN_PATH'] = os.pathsep.join(map(str,[out]+paths))
    a = execute(['lean','-j2','Audit.lean'],'audit')
    expected = set(re.findall(r'^#print axioms (\S+)',Path('Audit.lean').read_text(),re.M))
    found = set(re.findall(r"^'([^']+)' (?:depends on axioms|does not depend on any axioms)",a,re.M))
    if found != expected: raise RuntimeError(f'axiom audit mismatch {expected ^ found}')
    print('Axiom queries passed',len(found),flush=True)
    r = execute(['lean','--run','Replay.lean'],'replay')
    for check in ['ALL SAFE DECLARATIONS PASS','AXIOM CLOSURE PASS','REPLAY PASS  EP634.Structure.classification',
        'REPLAY PASS  EP634.positive_case',f'Project modules {len(mods)},']:
        if check not in r: raise RuntimeError('replay output missing '+check)
    print('\n'.join(r.splitlines()[:4]),flush=True)
    decls = int(re.search(r'logical declarations (\d+)', r).group(1))
    if len((records/'dependencies.tsv').read_text().splitlines()) != decls + 1:
        raise RuntimeError('incomplete dependency map')
    if before != digest(): raise RuntimeError('source changed during verification')
    (records/'sources.sha256').write_text(before)
print(execute([sys.executable, 'examples/fingerprint.py'],'fingerprint').strip())
print(execute([sys.executable, '-B', 'examples/decode.py'],'decode').strip())
print(execute([sys.executable,'trace.py','--map',str(records/'dependencies.tsv')],'trace').strip())
print(execute([sys.executable,'-B','examples/ordered.py'],'ordered').strip())
print('All checks passed.')

