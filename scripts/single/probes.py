"""scripts/single/probes.py [OUTDIR]: the precision probes, tests/single/pel_x_<class>.pd by default: one precision probe per class, pel_x_<class>.pd, from SPEC: class -> (creation args, {inlet: source},
[load messages to inlet 0], metro (ms, message) or None)
sources: osc F [A [O]] | phasor F | noise A | sig V | gate F (0/1 square at F Hz) | step (220/440 Hz steps, 2 Hz)"""
import os, sys
SPEC = {
 'autofade~': ('100', {0: 'osc 220 0.5', 1: 'gate 1.5'}, [], None),
 'autofade2~': ('50 150', {0: 'osc 220 0.5', 1: 'gate 1.5'}, [], None),
 'autofade.mc~': ('100', {0: 'osc 220 0.5', 1: 'gate 1.5'}, [], None),
 'autofade2.mc~': ('50 150', {0: 'osc 220 0.5', 1: 'gate 1.5'}, [], None),
 'biquads~': ('', {0: 'noise 0.3'}, ['list 0.0675 0.135 0.0675 -1.143 0.413'], None),
 'ceil~': ('', {0: 'osc 3 4'}, [], None), 'floor~': ('', {0: 'osc 3 4'}, [], None),
 'rint~': ('', {0: 'osc 3 4'}, [], None), 'trunc~': ('', {0: 'osc 3 4'}, [], None),
 'comb.filt~': ('5 0.9', {0: 'noise 0.2'}, [], None),
 'crossover~': ('1000', {0: 'noise 0.3'}, [], None),
 'drive~': ('0.7', {0: 'osc 110 0.8'}, [], None),
 'dust~': ('200', {}, [], None), 'dust2~': ('200', {0: 'sig 200'}, [], None),
 'fader~': ('', {0: 'phasor 0.5'}, [], None),
 'gatedelay~': ('100', {0: 'gate 2'}, [], None),
 'glide~': ('50', {0: 'step'}, [], None), 'glide2~': ('20 80', {0: 'step'}, [], None),
 'group~': ('', {0: 'osc 220 0.5'}, [], None),
 'impulse2~': ('220', {}, [], None),
 'limit~': ('', {0: 'osc 220 2'}, [], None),
 'mix~': ('2', {0: 'osc 220 0.5', 1: 'osc 330 0.5'}, ['gain 1 1', 'pan 0.2 0.8'], None),
 'moog~': ('900 0.8', {0: 'noise 0.3', 1: 'osc 0.5 700 900'}, ['drive 0.5'], None),
 'mov.avg~': ('100', {0: 'noise 0.5'}, [], None), 'mov.rms~': ('100', {0: 'noise 0.5'}, [], None),
 'mtx~': ('2 2', {0: 'osc 220 0.5', 1: 'osc 330 0.5'}, ['list 0 0 1', 'list 1 1 1', 'list 0 1 0.5', 'list 1 0 0.5'], None),
 'mtx.mc~': ('2 2', {0: 'osc 220 0.5'}, ['list 0 0 1', 'list 1 1 1', 'list 0 1 0.5', 'list 1 0 0.5'], None),
 'op~': ('', {0: 'osc 220', 1: 'osc 3'}, ['<'], None),
 'pan~': ('2', {0: 'osc 220 0.5', 1: 'phasor 0.5'}, [], None),
 'pan.stereo~': ('', {0: 'osc 220 0.5', 1: 'osc 0.5'}, [], None),
 'peak~': ('', {0: 'osc 3 0.9'}, [], None),
 'phaseseq~': ('0 0.25 0.5 0.75', {0: 'phasor 2'}, [], None),
 'pimpmul~': ('4', {0: 'phasor 3'}, [], None),
 'pulsediv~': ('3', {0: 'gate 20'}, [], None),
 'quantizer~': ('0.1', {0: 'osc 3 0.9'}, [], None),
 'rand.f~': ('-1 1', {0: 'gate 30'}, [], None), 'rand.i~': ('0 10', {0: 'gate 30'}, [], None),
 'randpulse2~': ('50', {}, [], None),
 'rescale~': ('-1 1 100 1000', {0: 'osc 3'}, [], None),
 'rotate.mc~': ('', {0: 'osc 220 0.5', 1: 'phasor 0.5'}, [], None),
 'sig2float~': ('50', {0: 'osc 3'}, [], None),
 'smooth~': ('100', {0: 'step'}, [], None), 'smooth2~': ('50 200', {0: 'step'}, [], None),
 'spread~': ('', {0: 'osc 220 0.5', 1: 'osc 330 0.5'}, [], None),
 'svfilter2~': ('1000 5', {0: 'noise 0.3', 1: 'osc 0.5 500 1000'}, [], None),
 'timed.gate~': ('100', {0: 'gate 3'}, [], None),
 'toggleff~': ('', {0: 'gate 5'}, [], None),
 'trig.delay~': ('50', {0: 'gate 3'}, [], None),
 'velvet~': ('1000', {0: 'sig 1000', 1: 'sig 0.5', 2: 'sig 0.5'}, [], None),
 'wrap2~': ('-0.5 0.5', {0: 'osc 3 2', 1: 'sig -0.5', 2: 'sig 0.5'}, [], None),
 'xgate.mc~': ('2', {0: 'osc 220 0.5'}, [], None),
 'xgate2~': ('2', {0: 'osc 220 0.5', 1: 'phasor 0.5'}, [], None),
 'xselect.mc~': ('2', {0: 'osc 220 0.5'}, [], None),
 'xselect2.mc~': ('2', {0: 'osc 220 0.5', 1: 'phasor 0.5'}, [], None),
 'xselect2~': ('2', {0: 'osc 220 0.5', 1: 'osc 330 0.5', 2: 'phasor 0.5'}, [], None),
}
def source(spec, objs, cons):
    k = spec.split(); t = k[0]; a = [float(x) for x in k[1:]]
    def add(o): objs.append(o); return len(objs) - 1
    if t in ('osc', 'phasor'):
        i = add('obj 20 %d %s~ %g' % (40 * len(objs), t, a[0]))
        if len(a) > 1: j = add('obj 20 0 *~ %g' % a[1]); cons.append((i, 0, j, 0)); i = j
        if len(a) > 2: j = add('obj 20 0 +~ %g' % a[2]); cons.append((i, 0, j, 0)); i = j
        return i
    if t == 'noise':
        i = add('obj 20 0 noise~'); j = add('obj 20 0 *~ %g' % a[0]); cons.append((i, 0, j, 0)); return j
    if t == 'sig': return add('obj 20 0 sig~ %g' % a[0])
    if t == 'gate':  # osc~ F, hard-clipped to 0 / 1
        i = add('obj 20 0 osc~ %g' % a[0]); j = add('obj 20 0 *~ 1000'); k2 = add('obj 20 0 clip~ 0 1')
        cons += [(i, 0, j, 0), (j, 0, k2, 0)]; return k2
    if t == 'step':  # 220 + 220 * gate 2 Hz
        g = source('gate 2', objs, cons); m = add('obj 20 0 *~ 220'); p = add('obj 20 0 +~ 220')
        cons += [(g, 0, m, 0), (m, 0, p, 0)]; return p
    raise ValueError(spec)
def patch(cls, args, ins, msgs, metro, outs):
    objs, cons = [], []
    box = len(objs); objs.append('obj 300 200 %s%s' % (cls, (' ' + args) if args else ''))
    for inlet, spec in sorted(ins.items()):
        s = source(spec, objs, cons); cons.append((s, 0, box, inlet))
    if msgs:
        lb = len(objs); objs.append('obj 500 20 loadbang')
        for m in msgs:
            i = len(objs); objs.append('msg 500 60 ' + m.replace(',', ' \\,')); cons += [(lb, 0, i, 0), (i, 0, box, 0)]
    if metro:
        lb = len(objs); objs.append('obj 600 20 loadbang'); mt = len(objs); objs.append('obj 600 50 metro %d' % metro[0])
        i = len(objs); objs.append('msg 600 80 ' + metro[1]); cons += [(lb, 0, mt, 0), (mt, 0, i, 0), (i, 0, box, 0)]
    dac = len(objs); objs.append('obj 300 400 dac~ 1 2')
    sig = [k for k, o in enumerate(outs) if o == 's']; ctl = [k for k, o in enumerate(outs) if o != 's']
    for n, k in enumerate(sig[:2]): cons.append((box, k, dac, n))
    if len(sig) == 1: cons.append((box, sig[0], dac, 1))
    for k in ctl:
        pr = len(objs); objs.append('obj 400 400 print out%d' % k); cons.append((box, k, pr, 0))
    return '#N canvas 0 50 700 500 12;\n' + ''.join('#X %s;\n' % o for o in objs) + ''.join('#X connect %d %d %d %d;\n' % c for c in cons)
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..')
D = os.path.join(ROOT, 'descriptors')
OUT = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, 'tests', 'single')
os.makedirs(OUT, exist_ok=True)
for cls, (args, ins, msgs, metro) in SPEC.items():
    outs = []
    for l in open(os.path.join(D, cls + '.desc')):
        if l.startswith('outlets'):
            outs = ['s' if t == 's' else 'c' for t in l.split()[1:]]
    name = 'pel_x_' + cls.replace('~', '').replace('.', '_')
    open(os.path.join(OUT, name + '.pd'), 'w').write(patch(cls, args, ins, msgs, metro, outs))
print(len(SPEC), 'probes')
