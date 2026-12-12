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

A class stays float only when every suite patch that uses it passes (`scripts/single/attribute.py`).

## Result (pdlang ce6fbe9c)

- Of the 343 suite patches that compile, 289 render bit-identically and 54 within the limits.
- The closest are `bl.saw2~` (65 dB), `lop2~` and `pm~` (70 dB); the largest band difference is 0.07 dB (`tri~`
  with arguments).
- In an M4 build, the software double calls of the converted classes go from 7,080 to 406: defines and shared
  headers keep some double constants.

## Kept in double

These classes were converted, failed a suite patch, and are compiled as upstream. Each row names one failing patch:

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

## Single (104 classes)

`adsr~`, `allpass.rev~`, `asr~`, `autofade.mc~`, `autofade2.mc~`, `autofade2~`, `autofade~`, `balance~`, `biquads~`, `bl.saw2~`, `bl.saw~`, `bl.square~`, `bl.tri~`, `bl.vsaw~`, `car2pol~`, `ceil~`, `comb.filt~`, `cosine~`, `crossover~`, `db2lin~`, `dbgain~`, `dcblock~`, `decay~`, `drive~`, `dust2~`, `dust~`, `envgen~`, `fader~`, `ffdelay~`, `filterdelay~`, `floor~`, `follow~`, `formant~`, `freq.shift~`, `function~`, `gatedelay~`, `gaussian~`, `giga.rev~`, `glide2~`, `glide~`, `group~`, `impulse2~`, `lag2~`, `lag~`, `limit~`, `lop2~`, `mix~`, `moog~`, `mov.avg~`, `mov.rms~`, `mtx.mc~`, `mtx~`, `op~`, `paf~`, `pan.stereo~`, `pan2~`, `pan4~`, `pan~`, `parabolic~`, `peak~`, `phaseseq~`, `pimpmul~`, `pimp~`, `pluck~`, `pm~`, `pulsediv~`, `quantizer~`, `rampnoise~`, `ramp~`, `rand.f~`, `rand.i~`, `randpulse2~`, `rescale~`, `resonator~`, `rint~`, `rms~`, `rotate.mc~`, `rotate~`, `saw2~`, `sig2float~`, `sin~`, `smooth2~`, `smooth~`, `spread~`, `susloop~`, `svfilter2~`, `svfilter~`, `tempo~`, `timed.gate~`, `toggleff~`, `trig.delay~`, `tri~`, `trunc~`, `velvet~`, `vu~`, `wrap2~`, `xfade.mc~`, `xfade~`, `xgate.mc~`, `xgate2~`, `xmod2~`, `xselect.mc~`, `xselect2.mc~`, `xselect2~`
