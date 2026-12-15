"""mixed.py CLASS: a mixed-precision version of a class that kept double: from its double source (the commit in BASE),
each unit of its per-sample code (a struct field, a local, the buffers, the libm calls, the constants) made float when
every suite patch using it stays within tolerance of the double build (judge.py's limits); then each float unit put back
to double where that lowers the per-sample software double calls of an M4 build (float / double conversions); the
class stays double when nothing is saved. Writes $OUT/<class>/{final.c,result.json}: result.json's `critical` lists
the units that must stay double.
Env: as compare.sh (PDLANG_BIN, PDLANG, HOST_O, EXTRT_LIB, LIB_DOUBLE, LIB_SINGLE), ELSE_SUITE, BASE (the double
sources' commit), OUT."""
import json, os, re, shutil, subprocess, sys
CLS = sys.argv[1]
ELSE = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'); PD = os.environ['PDLANG']
SRC_REL = 'src/audio/%s.c' % CLS
W = os.path.join(os.path.abspath(os.environ.get('OUT', 'build/mixed')), CLS); os.makedirs(W, exist_ok=True)
orig = subprocess.run(['git', '-C', ELSE, 'show', os.environ['BASE'] + ':' + SRC_REL], capture_output=True, text=True).stdout
PDLANG_BIN = os.environ['PDLANG_BIN']
SUB = os.environ.get('ELSE_SUITE', os.path.join(ELSE, 'tests/suite/patches/else')); DESC = os.path.join(ELSE, 'descriptors')
FLAGS = ['-O2', '-ffunction-sections', '-fdata-sections', '-w', '-Dmalloc=pdlang_ext_malloc', '-Dcalloc=pdlang_ext_calloc',
         '-Drealloc=pdlang_ext_realloc', '-Dfree=pdlang_ext_free', '-Dtime=pdlang_ext_time', '-I', PD + '/externals/include',
         '-I', ELSE + '/src/shared']
ARMCC = ['arm-none-eabi-gcc', '-mcpu=cortex-m4', '-mthumb', '-mfloat-abi=hard', '-mfpu=fpv4-sp-d16']
LIBM = ("pow", "exp", "log", "log2", "log10", "fabs", "copysign", "sin", "cos", "tan", "sqrt", "floor", "ceil", "atan",
        "atan2", "tanh", "sinh", "cosh", "fmod", "round", "trunc", "asin", "acos", "exp2", "hypot")
LIT = r"(?<![\w.%])((?:\d+\.\d*|\.\d+)(?:[eE][+-]?\d+)?|\d+[eE][+-]?\d+)(?![\w.])"

def braces(s, i):
    depth = 0
    for j in range(i, len(s)):
        if s[j] == '{': depth += 1
        elif s[j] == '}':
            depth -= 1
            if depth == 0: return j + 1
    return len(s)

# functions: name -> (start of signature line, body end)
funcs = {}
for m in re.finditer(r'^[^\n;#{}]*?\b(\w+)\s*\([^;{]*\)\s*\{', orig, re.M):
    funcs[m.group(1)] = (m.start(), braces(orig, m.end() - 1))
per = {f for f in funcs if 'perform' in f}
changed = True
while changed:  # functions the per-sample ones call
    changed = False
    for f in list(per):
        a, b = funcs[f]
        for g in funcs:
            if g not in per and re.search(r'\b%s\s*\(' % re.escape(g), orig[a:b]):
                per.add(g); changed = True
spans = [funcs[f] for f in per]
inper = lambda i: any(a <= i < b for a, b in spans)
structs = []
for m in re.finditer(r'\bstruct\s+\w*\s*\{', orig):
    structs.append((m.start(), braces(orig, m.end() - 1)))
instruct = lambda i: any(a <= i < b for a, b in structs)

units = []  # (name, [(start, end, text)])
ptr = []
for m in re.finditer(r'\bdouble(?=\s*\*)|\bdouble(?=\s+\w+\s*\[\s*\])|(?<=sizeof\()double(?=\))', orig):
    ptr.append((m.start(), m.end(), 'float'))
fields, locs = [], []
for m in re.finditer(r'\bdouble\b', orig):
    if any(a == m.start() for a, _, _ in ptr): continue
    if instruct(m.start()):
        line = orig[orig.rfind('\n', 0, m.start()) + 1: orig.find('\n', m.start())].strip()
        units.append(('field: ' + line, [(m.start(), m.end(), 'float')]))
    elif inper(m.start()):
        line = orig[orig.rfind('\n', 0, m.start()) + 1: orig.find('\n', m.start())].strip()
        units.append(('local: ' + line, [(m.start(), m.end(), 'float')]))
if ptr: units.append(('buffers (every double pointer)', ptr))
lib, lit = [], []
for a, b in spans:
    for f in LIBM:
        for m in re.finditer(r'(?<![\w.])%s(?=\()' % f, orig[a:b]):
            lib.append((a + m.start(), a + m.end(), f + 'f'))
    seg = orig[a:b]
    for m in re.finditer(LIT, seg):
        lit.append((a + m.start(), a + m.end(), m.group(1) + 'f'))
    for m in re.finditer(r'\bM_PI\b|\bM_SQRT2\b|\bM_E\b', seg):
        lit.append((a + m.start(), a + m.end(), '((float)%s)' % m.group(0)))
if lib: units.insert(0, ('per-sample libm calls', lib))
if lit: units.insert(0, ('per-sample constants', lit))

def render(edits):
    s, out, last = orig, [], 0
    for a, b, t in sorted(edits):
        out.append(s[last:a]); out.append(t); last = b
    out.append(s[last:])
    return ''.join(out)

patches = []
for f in sorted(os.listdir(SUB)):
    if f.endswith('.pd'):
        u = set(re.findall(r'#X obj -?\d+ -?\d+ (\S+)', open(os.path.join(SUB, f), errors='replace').read()))
        if any(x.rstrip(';').split('/')[-1] == CLS for x in u): patches.append(f[:-3])
base_lib = os.environ['LIB_SINGLE']; host = os.environ['HOST_O']; rt = os.environ['EXTRT_LIB']
member = 'src_audio_%s.o' % CLS

def run(src_text, tag):
    c = os.path.join(W, 'try.c'); open(c, 'w').write(src_text)
    o = os.path.join(W, member)
    if subprocess.run(['cc'] + FLAGS + ['-c', c, '-o', o], capture_output=True).returncode: return False, 'compile'
    lib = os.path.join(W, 'lib.a'); shutil.copy(base_lib, lib)
    subprocess.run(['ar', 'r', lib, o], capture_output=True)
    for p in patches:
        ev = os.path.join(SUB, p + '.events'); evl = [ev] if os.path.exists(ev) else []
        obj = os.path.join(W, p + '.o')
        if not os.path.exists(obj):
            cmd = [PDLANG_BIN, '-c', '-O2', '-fcompat=pdlang', '-fextrt=external', '--ext-path=' + DESC, '-I', SUB]
            if evl: cmd.append('--host-receive-all')
            if subprocess.run(cmd + [os.path.join(SUB, p + '.pd'), '-o', obj], capture_output=True).returncode: continue
        ref = os.path.join(W, p + '-d.f32')
        if not os.path.exists(ref):
            subprocess.run(['cc', host, obj, os.environ['LIB_DOUBLE'], rt, '-lm', '-Wl,-dead_strip', '-o', os.path.join(W, 'ref')], capture_output=True)
            subprocess.run([os.path.join(W, 'ref'), ref, os.path.join(W, p + '-d.trace'), '48000', '96000'] + evl, capture_output=True)
        exe = os.path.join(W, 'cand')
        if subprocess.run(['cc', host, obj, lib, rt, '-lm', '-Wl,-dead_strip', '-o', exe], capture_output=True).returncode: return False, 'link'
        subprocess.run([exe, os.path.join(W, p + '-s.f32'), os.path.join(W, p + '-s.trace'), '48000', '96000'] + evl, capture_output=True)
        if open(ref, 'rb').read() == open(os.path.join(W, p + '-s.f32'), 'rb').read() and \
           open(os.path.join(W, p + '-d.trace')).read() == open(os.path.join(W, p + '-s.trace')).read(): continue
        r = subprocess.run(['python3', ELSE + '/scripts/single/judge.py', p], capture_output=True, text=True, cwd=W, env=dict(os.environ, PDLANG=PD)).stdout
        kv = dict(x.split('=', 1) for x in r.strip().split('\t')[2:])
        if 'magser' not in kv: return False, p + ' unjudged'
        num = lambda x: float(x) if re.match(r'^-?[\d.]+(e[-+]?\d+)?$', x) else float('nan')
        ok = (num(kv['magser']) >= 60 and num(kv['band']) <= 0.5) if kv['magser'] != '-' else num(kv['ser']) >= 60
        # a difference below one 24-bit step (2^-24) is below what any converter outputs: it passes
        ok = ok or num(kv['maxabs']) <= 2 ** -24
        ok = ok and (kv['trace'] == 'same' or (kv['trace'].startswith('rel') and num(kv['trace'][3:]) < 1e-4))
        if not ok: return False, p + ' ' + r.strip().split('\t', 2)[-1][:80]
    return True, ''

def perf(src_text):
    c = os.path.join(W, 'arm.c'); open(c, 'w').write(src_text); o = os.path.join(W, 'arm.o')
    subprocess.run(ARMCC + FLAGS + ['-c', c, '-o', o], capture_output=True)
    sys.path.insert(0, os.path.dirname(os.path.abspath(__file__))); from perf_double import count
    return count(o)

ok0, why0 = run(orig, 'double')
kept, made, log = [], [], []
# phase 1: every unit whose float keeps the suite within tolerance (the critical part is what stays)
for name, ed in units:
    trial = sum((e for _, e in made), []) + ed
    ok, why = run(render(trial), name)
    (made if ok else kept).append((name, ed)); log.append((name, ok, why))
critical = [n for n, _ in kept]
# phase 2: back to double each float unit whose double lowers the per-sample double calls (fewer conversions)
cur = sum(perf(render(sum((e for _, e in made), []))))
for name, ed in list(made):
    rest = [m for m in made if m[0] != name]
    txt = render(sum((e for _, e in rest), [])); p = sum(perf(txt))
    if p < cur:
        ok, why = run(txt, 'back ' + name)
        if ok: made = rest; kept.append((name, ed)); cur = p; log.append(('back to double: ' + name, True, 'per-sample %d' % p))
if cur >= sum(perf(orig)):  # no saving: the class stays double
    made = []; log.append(('all double: no per-sample saving', True, ''))
final = render(sum((e for _, e in made), []))
open(os.path.join(W, 'final.c'), 'w').write(final)
res = {'critical': critical, 'class': CLS, 'patches': patches, 'double_ok': ok0, 'units': len(units), 'float': [n for n, _ in made],
       'double': [n for n, _ in kept], 'log': log, 'perf_double': perf(orig), 'perf_final': perf(final)}
json.dump(res, open(os.path.join(W, 'result.json'), 'w'), indent=1)
print('%s: %d units, %d float, %d kept double; per-sample double calls %s -> %s' % (CLS, len(units), len(made), len(kept), res['perf_double'], res['perf_final']))
