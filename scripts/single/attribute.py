"""attribute.py: converted classes used by failing suite patches (to revert to double)"""
import re, os, math
R = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'); S = os.path.join(R, 'tests/suite/patches/else')
cls = {}
for l in open(os.path.join(R, 'manifest.txt')):
    f = [x.strip() for x in l.split('|')]
    if len(f) > 3 and f[2].startswith('src/'): cls[f[0]] = f[2]
conv = {c: p for c, p in cls.items() if 'PL_REAL' in open(os.path.join(R, p)).read()}
def classes(pd, seen=None):
    out = set()
    for l in open(pd, errors='replace'):
        m = re.match(r'#X obj -?\d+ -?\d+ (\S+)', l)
        if m:
            n = m.group(1).rstrip(';').split('/')[-1]
            if n in conv: out.add(n)
    return out
bad_classes, bad = {}, []
for l in open('results.tsv'):
    f = l.rstrip('\n').split('\t'); n, v = f[0], f[1]
    if v != 'differs': continue
    kv = dict(x.split('=', 1) for x in f[2:])
    def num(x):
        try: return float(x)
        except: return float('nan')
    ok = num(kv['magser']) >= 60 and num(kv['band']) <= 0.5 and (kv['trace'] == 'same' or (kv['trace'].startswith('rel') and num(kv['trace'][3:]) < 1e-4))
    if kv['magser'] == '-' and num(kv['ser']) >= 60: ok = kv['trace'] == 'same' or kv['trace'].startswith('rel')
    # a difference below one 24-bit step (2^-24) is below what any converter outputs: it passes
    if num(kv['maxabs']) <= 2 ** -24: ok = kv['trace'] == 'same' or (kv['trace'].startswith('rel') and num(kv['trace'][3:]) < 1e-4)
    if not ok:
        bad.append(n)
        for c in classes(os.path.join(S, n + '.pd')): bad_classes.setdefault(c, []).append(n)
print(len(bad), 'failing patches;', len(bad_classes), 'classes to revert;', len(conv), 'converted')
for c in sorted(bad_classes): print(c, conv[c], ' '.join(bad_classes[c]))
open('revert.txt', 'w').write('\n'.join(conv[c] for c in sorted(bad_classes)) + '\n')
unattributed = [n for n in bad if not classes(os.path.join(S, n + '.pd'))]
print('failing with no converted class:', unattributed)
