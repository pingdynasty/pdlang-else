"""judge.py NAME: compare NAME-d / NAME-s renders (interleaved stereo float32) and traces; one TSV line"""
import os, sys, math, struct, subprocess, re
n = sys.argv[1]
def read(p):
    b = open(p, 'rb').read(); return struct.unpack('<%df' % (len(b) // 4), b)
d, s = read(n + '-d.f32'), read(n + '-s.f32')
sig = sum(x * x for x in d); err = sum((x - y) ** 2 for x, y in zip(d, s))
ser = 999.0 if err == 0 else (10 * math.log10(sig / err) if sig > 0 else -999.0)
maxabs = max((abs(x - y) for x, y in zip(d, s)), default=0)
# channel-major single block for tolerance.py
for k, x in (('d', d), ('s', s)):
    L, R = x[0::2], x[1::2]
    open(n + '-' + k + '.cm', 'wb').write(struct.pack('<%df' % len(x), *(L + R)))
band = mag = '-'
if sig > 0 and err > 0:
    out = subprocess.run(['python3', os.environ['PDLANG'] + '/harness/inexact/tolerance.py', n + '-d.cm', n + '-s.cm',
                          '--geom', '48000:%d:1' % (len(d) // 2), '--channels', '2'], capture_output=True, text=True).stdout
    b = re.findall(r'band diff max/rms=([\d.]+)/', out); band = max(b) if b else '-'
    m = re.findall(r'worst ([\d.inf-]+) dB', out); mag = min(m, key=lambda v: float(v)) if m else '-'
# traces: the printed numbers within a relative 1e-4
def nums(p):
    t = open(p).read(); return t, [float(v) for v in re.findall(r'-?\d+\.?\d*(?:e[-+]?\d+)?', t)]
td, nd = nums(n + '-d.trace'); ts, ns = nums(n + '-s.trace')
if td == ts: tr = 'same'
elif len(nd) != len(ns) or re.sub(r'-?\d+\.?\d*(?:e[-+]?\d+)?', '#', td) != re.sub(r'-?\d+\.?\d*(?:e[-+]?\d+)?', '#', ts): tr = 'differs'
else:
    rel = max((abs(a - b) / max(abs(a), 1e-9) for a, b in zip(nd, ns)), default=0); tr = 'rel%.1e' % rel
print('%s\tdiffers\tser=%.1f\tmaxabs=%.2e\tband=%s\tmagser=%s\ttrace=%s\trms=%.4f' % (n, ser, maxabs, band, mag, tr, math.sqrt(sig / max(len(d), 1))))
