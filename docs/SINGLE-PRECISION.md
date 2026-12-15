# Single precision

The signal classes listed below are compiled in single precision (`float`): `scripts/to_single.py` makes their
`double` arithmetic, double libm calls and double constants float. On a Cortex-M4 (OWL1, OWL2), which has no
double-precision FPU, each double operation is a software call; on a Cortex-M7 (OWL3) a double one is slower than a
float one. Pd computes these classes in double, so upstream ELSE is the reference.

## How a class is judged

`scripts/single/compare.sh` compiles every suite patch (`tests/suite/patches/else`) with pdlang and renders it
natively, 2 s at 48 kHz, with the suite's events where a patch has them. Each patch is linked once with the double
library and once with the single one. A pair that is not bit-identical is judged by `scripts/single/judge.py` with
pdlang's `harness/inexact/tolerance.py`. It passes when:

- the magnitude-spectrum SER of its worst 4096-sample window is at least 60 dB;
- the third-octave bands are within 0.5 dB;
- the print trace is the same, its numbers within a relative 1e-4.

A pair whose largest sample difference is at most 2^-24 (one step of a 24-bit converter) passes on its trace alone:
the SER of a near-silent output measures rounding, not audio. Only `pel_s_moog` passes by this floor: its double
output is at -125.6 dBFS RMS, the difference at -190.4 dBFS RMS and -177.2 dBFS peak (magnitude SER 27.4 dB).

A class stays float only when it has at least one test and every test that uses it passes
(`scripts/single/attribute.py`). The tests are the suite patches and, for the classes no suite patch uses, the precision
probes in `tests/single` (`scripts/single/probes.py` writes them; run `compare.sh` with `ELSE_SUITE=tests/single`).
A probe drives each signal inlet of its class with a tone, noise, a gate, a step or a slow sweep, sets the class up with
its messages at load, and prints its control outlets, and its double render must not be silent.

## Result (pdlang 8a107d34)

- 88 classes are float and 36 mixed precision (below); every one of them has a test that uses it.
- Of the 358 suite patches that compile, 275 render bit-identically and 83 within the limits; of the 55 probes, 48
  bit-identically and 7 within them.
- The closest are `bl.saw2~` (65 dB), `lop2~` and `pm~` (70 dB); the largest band difference is 0.07 dB (`tri~`
  with arguments).
- In an M4 build, the software double calls of the converted classes go from 7,080 to 406: defines and shared
  headers keep some double constants.

## Kept in double

These classes were converted, failed a suite patch, and are compiled as upstream, or in mixed precision (below). Each row names one failing patch:

| Class | Failing patch | Sample SER (dB) | Worst magnitude SER (dB) | Band difference (dB) |
|---|---|---|---|---|
| `allpass.2nd~` | `pel_s_allpass_2nd` | 10.0 | 6.83 | 2.14 |
| `allpass.filt~` | `pel_s_allpass_filt` | 8.9 | -1.14 | 10.48 |
| `bandpass~` | `pel_s_bandpass` | 10.3 | 6.30 | 1.95 |
| `bandstop~` | `pel_s_bandstop` | 10.0 | 6.85 | 2.10 |
| `bl.imp2~` | `pel_s_bl_imp2` | 52.5 | 48.64 | 0.24 |
| `bl.imp~` | `pel_s_bl_imp` | 49.8 | 45.82 | 0.11 |
| `comb.rev~` | `pel_s_comb_rev` | 44.9 | 24.10 | 3.77 |
| `crackle~` | `pel_s_crackle` | 2.5 | 8.20 | 0.77 |
| `cusp~` | `pel_s_cusp` | -2.6 | 0.70 | 1.23 |
| `downsample~` | `pel_s_downsample` | 31.7 | 25.52 | 0.00 |
| `eq~` | `pel_s_eq` | -36.7 | -47.06 | 60.58 |
| `fbdelay2~` | `pel_s_fbdelay2` | 61.9 | 42.99 | 7.92 |
| `fbdelay~` | `pel_s_fbdelay` | silent | - | - |
| `fbsine2~` | `pel_s_fbsine2` | 5.5 | 12.40 | 0.11 |
| `fbsine~` | `pel_s_fbsine` | 2.2 | 3.92 | 1.40 |
| `fm~` | `pel_s_fm` | 48.4 | 42.40 | 40.34 |
| `formlet~` | `pel_s_formlet` | 14.3 | 14.22 | 1.87 |
| `gbman~` | `pel_s_gbman` | -1.3 | 1.04 | 0.55 |
| `gendyn~` | `pel_l_vosim_gendyn` | 10.5 | 17.26 | 0.04 |
| `henon~` | `pel_s_henon` | -1.9 | 2.05 | 0.88 |
| `highpass~` | `pel_s_highpass` | 10.0 | 6.85 | 2.10 |
| `highshelf~` | `pel_s_highshelf` | 18.0 | 11.75 | 2.12 |
| `hip2~` | `pel_s_hip2` | 12.3 | 4.68 | 2.29 |
| `ikeda~` | `pel_s_ikeda` | -2.9 | -3.22 | 1.38 |
| `impulse~` | `pel_s_impulse_ctor` | 5.2 | 7.92 | 0.03 |
| `latoocarfian~` | `pel_s_latoocarfian` | -2.7 | 0.93 | 0.85 |
| `lfnoise~` | `pel_s_lfnoise` | 30.8 | 28.12 | 0.01 |
| `lin2db~` | `pel_s_lin2db` | silent | - | - |
| `lincong~` | `pel_s_lincong` | -1.2 | 3.84 | 0.18 |
| `logistic~` | `pel_s_logistic` | -2.9 | -0.95 | 1.10 |
| `lop3~` | `pel_s_lop3` | 0.0 | 0.00 | 0.00 |
| `lorenz~` | `pel_s_lorenz` | 1.9 | -3.02 | 0.38 |
| `lowpass~` | `pel_s_lowpass` | 10.9 | 7.00 | 1.82 |
| `lowshelf~` | `pel_s_lowshelf` | 11.7 | 4.95 | 0.83 |
| `pm2~` | `pel_s_pm2` | 39.2 | 32.67 | 39.40 |
| `pm4~` | `pel_s_pm4` | 39.3 | 35.45 | 38.47 |
| `power~` | `pel_s_power` | non-finite | - | - |
| `pulse~` | `pel_s_pulse_ctor` | 28.6 | 34.12 | 0.06 |
| `quad~` | `pel_s_quad` | 4.4 | 5.65 | 0.46 |
| `randpulse~` | `pel_s_randpulse` | 19.8 | 3.95 | 0.13 |
| `ratio2cents~` | `pel_s_ratio2cents` | non-finite | - | - |
| `resonant~` | `pel_s_resonant` | 10.3 | 6.31 | 1.94 |
| `resonator2~` | `pel_s_resonator2` | silent | - | - |
| `saw~` | `pel_s_saw_ctor` | 26.5 | 26.95 | 0.14 |
| `sine~` | `pel_m_sine_sync_float` | 45.6 | 25.65 | 0.02 |
| `square~` | `pel_s_square_ctor` | 25.5 | 30.37 | 0.06 |
| `standard~` | `pel_s_standard` | -2.3 | -1.92 | 8.32 |
| `stepnoise~` | `pel_s_stepnoise` | 25.2 | 22.55 | 0.07 |
| `vosim~` | `pel_l_vosim_gendyn` | 10.5 | 17.26 | 0.04 |
| `vsaw~` | `pel_s_vsaw_switch` | 49.2 | 43.79 | 0.01 |


They fall into a few groups:

- **Chaotic generators** (`logistic~`, `henon~`, `lorenz~`, `cusp~` and the like): their output diverges from the
  double build at once.
- **Filters near DC or with high Q** (`lowpass~`, `highpass~`, `bandpass~`, `eq~`, the shelves, `allpass.*~`): the
  suite sweeps their cutoff through 0 Hz.
- **Phase accumulators with arguments** (`saw~`, `square~`, `pulse~`, `impulse~`, `sine~` in one test): they drift.
- **Noise and random classes** (`lfnoise~`, `stepnoise~`, `randpulse~`, `crackle~`): their sequences differ.
- **Non-finite outputs**: `power~`, `ratio2cents~`, `lin2db~`, `resonator2~` and `fbdelay~`, where the double or the
  single render is silent or non-finite.

## Back to double: no test

A first round made 62 classes float that no suite patch uses. They have probes now; these 16 went back to double:

- `adsr~`, `asr~`, `envgen~`, `susloop~` (they send messages from their perform routine), `ffdelay~`, `ramp~` (a clock
  and a signal inlet): pdlang refuses them, so their precision never matters to a pdlang build.
- `function~` (its function is set by a message into its signal inlet, which pdlang refuses), `biquads~` (its
  coefficient list is dropped, the heap full, in both builds), `mix~`, `mtx~`, `mtx.mc~`, `xgate.mc~`, `xselect.mc~`
  (silent without a multichannel input): the probes cannot exercise them.
- `randpulse2~` (29 dB) failed; `impulse2~` (14 dB) and `velvet~` (10 dB) failed float and are mixed precision now.

## Mixed precision

Each of the 50 classes above is searched for the part that needs double (`scripts/single/mixed.py`). The search starts
from the class's double source and tries, one at a time, to make float each unit of its per-sample code. A unit is
a struct field, a local of a perform function or of a function it calls, the buffers (every double pointer), the
libm calls, or the constants. A unit becomes float when every suite patch that uses the class stays within the
limits above. Each float unit is then put back to double where that lowers the per-sample double work, since a
float / double conversion is a call of its own on the M4. A class stays double when nothing is saved. The measure is
the software double calls (`__aeabi_d*`) and double libm calls in an M4 build's perform functions
(`scripts/single/perf_double.py`), as call sites, not as a count per sample.

36 classes are mixed (34 of the 50, `impulse2~` and `velvet~`). Over the 50, the per-sample double calls go from 1533 to 1160, and the whole suite (343 patches)
stays within the limits: 262 bit-identical and 80 within them.

| Class | Per-sample double calls, double | Mixed | Stays double |
|---|---|---|---|
| `impulse2~` | 49 | 37 | `x_sr_rec`, `step`, buffers |
| `velvet~` | 24 | 12 | `x_sr_rec`, `step`, buffers |
| `pm4~` | 191 | 118 | `pm4_wrap_phase`, buffers |
| `formlet~` | 88 | 49 | libm calls, `a` |
| `pm2~` | 95 | 58 | `pm2_wrap_phase`, buffers |
| `vsaw~` | 47 | 19 | `vsaw_wrap_phase`, buffers |
| `gendyn~` | 35 | 17 | `x_i_sr` |
| `allpass.filt~` | 27 | 14 | libm calls, `x_a0`, `x_a1`, `x_b1`, `x_b2`, `alphaQ`, `cos_w`, `b0`, `xn`, `xnm1`, `xnm2`, `ynm1`, `ynm2`, buffers |
| `fbsine~` | 55 | 42 | `x_sr_rec`, `fbsine_wrap_phase`, `phase_step`, `ph`, buffers |
| `saw~` | 32 | 19 | `saw_wrap_phase`, buffers |
| `sine~` | 32 | 19 | `sine_wrap_phase`, buffers |
| `impulse~` | 40 | 28 | `x_sr_rec`, `step`, buffers |
| `comb.rev~` | 17 | 6 | `comb_read_delay`, `rh` |
| `pulse~` | 40 | 30 | `x_sr_rec`, `step`, buffers |
| `square~` | 40 | 30 | `x_sr_rec`, `step`, buffers |
| `hip2~` | 9 | 0 | libm calls, `cosw` |
| `lop3~` | 9 | 0 | libm calls, `cosw` |
| `vosim~` | 20 | 11 | - |
| `fbdelay2~` | 23 | 16 | `rp` |
| `gbman~` | 21 | 15 | libm calls, buffers |
| `logistic~` | 18 | 13 | `x_init_ynm1`, buffers |
| `bl.imp2~` | 21 | 17 | `x_sr_rec`, `step` |
| `bl.imp~` | 20 | 16 | `x_sr_rec`, `step` |
| `downsample~` | 18 | 14 | buffers |
| `fm~` | 36 | 32 | `fm_wrap_phase`, buffers |
| `cusp~` | 13 | 10 | libm calls, `x_b`, `a`, buffers |
| `fbdelay~` | 31 | 28 | constants, libm calls, `y_n`, `rp`, `((double)x->x_sz - (del + 1))`, `a`, `b`, `c`, `d`, `output`, buffers |
| `henon~` | 20 | 17 | `x_a`, `x_b`, `a`, `b`, buffers |
| `lfnoise~` | 16 | 13 | buffers |
| `ikeda~` | 32 | 30 | constants, libm calls, buffers |
| `lincong~` | 16 | 14 | libm calls, `x_a`, `x_c`, `a`, `c`, buffers |
| `standard~` | 21 | 19 | libm calls, buffers |
| `eq~` | 30 | 29 | libm calls, `x_a0`, `x_a1`, `x_a2`, `x_b1`, `x_b2`, `alphaQ`, `cos_w`, `b0`, `xn`, buffers |
| `highshelf~` | 32 | 31 | libm calls, `x_a0`, `x_a1`, `x_a2`, `x_b1`, `x_b2`, `amp`, `cos_w`, `b0`, `xn`, buffers |
| `lorenz~` | 91 | 90 | `x_init_xn`, `x_b`, `x_h`, `b`, `h`, `k1x`, buffers |
| `lowshelf~` | 32 | 31 | libm calls, `x_a0`, `x_a1`, `x_a2`, `x_b1`, `x_b2`, `cos_w`, `b0`, `xn`, buffers |

The rest stay double: no float part of their per-sample code keeps them within the limits and saves double work.

| Class | Per-sample double calls | The part that needs double |
|---|---|---|
| `allpass.2nd~` | 24 | libm calls, `x_a0`, `x_a1`, `x_b1`, `x_b2`, `alphaQ`, `cos_w`, `b0`, `xn`, buffers |
| `bandpass~` | 24 | libm calls, `x_b1`, `x_b2`, `alphaQ`, `b0`, `xn`, buffers |
| `bandstop~` | 25 | libm calls, `x_a0`, `x_a1`, `x_a2`, `x_b1`, `x_b2`, `alphaQ`, `b0`, `xn`, buffers |
| `crackle~` | 6 | libm calls, `y_nm1` |
| `fbsine2~` | 17 | libm calls, `x_init_yn`, `x_a`, `a`, buffers |
| `highpass~` | 25 | libm calls, `x_a0`, `x_b1`, `x_b2`, `alphaQ`, `cos_w`, `b0`, `xn`, buffers |
| `latoocarfian~` | 24 | libm calls, buffers |
| `lin2db~` | 4 | libm calls |
| `lowpass~` | 25 | libm calls, `x_b1`, `x_b2`, `alphaQ`, `cos_w`, `b0`, `xn`, buffers |
| `power~` | 7 | libm calls |
| `quad~` | 15 | buffers |
| `randpulse~` | 13 | buffers |
| `ratio2cents~` | 5 | libm calls |
| `resonant~` | 25 | libm calls, `x_b1`, `x_b2`, `alphaQ`, `b0`, `xn`, buffers |
| `resonator2~` | 20 | libm calls, `x_convert`, `t60`, `rad`, `c`, `ar`, `ai`, `re`, `im`, buffers |
| `stepnoise~` | 6 | buffers |

What needs double, by kind of class:

- **Phase accumulators** (`saw~`, `sine~`, `vsaw~`, `pm2~`, `pm4~`, `fm~`, `pulse~`, `square~`, `impulse~`, `bl.imp~`):
  the phase and its step (`hz * x_sr_rec`), and the wrap function.
- **Delays** (`comb.rev~`, `fbdelay~`, `fbdelay2~`): the fractional read position, a sample index.
- **Biquads** (`lowpass~`, `highpass~`, `bandpass~`, `bandstop~`, `eq~`, the shelves, `allpass.2nd~`, `resonant~`):
  the recursion itself, meaning the feedback coefficients from `cos` / `sin(omega)` and the state, as the suite sweeps
  their cutoff through 0 Hz. `hip2~` and `lop3~` need only their `cos(omega)`.
- **Chaotic maps and random generators**: the iterated state.

## Single (88 classes)

`allpass.rev~`, `autofade.mc~`, `autofade2.mc~`, `autofade2~`, `autofade~`, `balance~`, `bl.saw2~`, `bl.saw~`, `bl.square~`, `bl.tri~`, `bl.vsaw~`, `car2pol~`, `ceil~`, `comb.filt~`, `cosine~`, `crossover~`, `db2lin~`, `dbgain~`, `dcblock~`, `decay~`, `drive~`, `dust2~`, `dust~`, `fader~`, `filterdelay~`, `floor~`, `follow~`, `formant~`, `freq.shift~`, `gatedelay~`, `gaussian~`, `giga.rev~`, `glide2~`, `glide~`, `group~`, `lag2~`, `lag~`, `limit~`, `lop2~`, `moog~`, `mov.avg~`, `mov.rms~`, `op~`, `paf~`, `pan.stereo~`, `pan2~`, `pan4~`, `pan~`, `parabolic~`, `peak~`, `phaseseq~`, `pimpmul~`, `pimp~`, `pluck~`, `pm~`, `pulsediv~`, `quantizer~`, `rampnoise~`, `rand.f~`, `rand.i~`, `rescale~`, `resonator~`, `rint~`, `rms~`, `rotate.mc~`, `rotate~`, `saw2~`, `sig2float~`, `sin~`, `smooth2~`, `smooth~`, `spread~`, `svfilter2~`, `svfilter~`, `tempo~`, `timed.gate~`, `toggleff~`, `trig.delay~`, `tri~`, `trunc~`, `vu~`, `wrap2~`, `xfade.mc~`, `xfade~`, `xgate2~`, `xmod2~`, `xselect2.mc~`, `xselect2~`
