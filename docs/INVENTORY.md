# The inventory of ELSE's compiled classes

Every class ELSE's C makes (`class_new` with a name, or a second name by `class_addcreator`), at pd-else
ea4610c, with what this repository does with it. `census/inventory.tsv` has one row per class (its source, setup
function, role and outcome); this page is its summary, written by `python3 census/inventory.py doc` (README.md,
"The inventory"). No ELSE patch or box text is read: the table comes from ELSE's C and the descriptor generator.

## Outcomes

| Outcome | Classes |
|---|---:|
| described | 117 |
| lowered by pdlang | 1 |
| refused | 266 |
| not tried | 24 |
| all | 408 |

By role: 388 box classes, 1 alias (a second name of a class), 19 internal classes (proxies and helper classes
with no box of their own).

## Described classes

Each has its row in `manifest.txt` and its descriptor in `descriptors/`:

`add~`, `adsr~`, `asr~`, `atan2~`, `biquads~`, `bitnormal~`, `car2pol~`, `cartopol~`, `ceil~`, `cents2ratio~`, `changed2~`, `changed~`, `crackle~`, `crossover~`, `db2lin~`, `dbgain~`, `dcblock~`, `decay~`, `downsample~`, `floor~`, `fold~`, `follow~`, `freq.shift~`, `gatedelay~`, `get~`, `glide2~`, `group~`, `hip2~`, `lag2~`, `lag~`, `lastvalue~`, `limit~`, `lin2db~`, `lop2~`, `lop3~`, `mtx.mc~`, `mtx~`, `peak~`, `pick~`, `pimpmul~`, `pol2car~`, `poltocar~`, `pulsecount~`, `pulsediv~`, `quantizer~`, `ramp~`, `range~`, `ratio2cents~`, `repeat~`, `rescale~`, `resonator2~`, `resonator~`, `rint~`, `rms~`, `schmitt~`, `select~`, `sh~`, `sig2float~`, `s2f~`, `sign~`, `slew2~`, `slew~`, `slice~`, `smooth2~`, `status~`, `sum~`, `susloop~`, `svfilter2~`, `svfilter~`, `tanh~`, `timed.gate~`, `toggleff~`, `trig.delay~`, `trighold~`, `trunc~`, `unmerge~`, `vu~`, `wrap2~`, `xmod2~`, `zerocross~`, `bicoeff2`, `break`, `car2pol`, `cartopol`, `ceil`, `cents2ratio`, `delace`, `elapsed`, `factor`, `float2bits`, `floor`, `fold`, `gcd`, `hz2rad`, `loop`, `noteinfo`, `order`, `panic`, `pol2car`, `poltocar`, `quantizer`, `rad2hz`, `ratio2cents`, `rescale`, `rint`, `robin`, `routeall`, `router`, `separate`, `shift`, `sign`, `symbol2any`, `tanh`, `trunc`, `unmerge`, `wrap2`, `trig.delay2~`

## Refusals

The generator's reasons, grouped (a compile error by the header it lacks), most common first:

| Reason | Classes | Examples |
|---|---:|---|
| does not compile: needs m_imp.h | 75 | `allpass.2nd~`, `allpass.filt~`, `bandpass~`, `bandstop~` |
| does not compile: needs g_canvas.h | 68 | `blocksize~`, `brown~`, `del.in~`, `del.out~` |
| calls init_sine_table (Source/Shared/buffer.c) | 22 | `balance~`, `fm~`, `pan.mc~`, `pan4~` |
| calls free | 14 | `allpass.rev~`, `chance~`, `comb.rev~`, `fbdelay~` |
| calls get_seed (Source/Shared/random.c) | 12 | `dust2~`, `gray~`, `pink~`, `rand.f~` |
| calls pd_bind | 9 | `nchs~`, `bend.in`, `ctl.in`, `keycode` |
| a list outlet whose length is not one constant | 7 | `osc.route`, `route2`, `slice`, `sort` |
| calls init_fade_tables (Source/Shared/buffer.c) | 7 | `autofade.mc~`, `autofade2.mc~`, `autofade2~`, `autofade~` |
| calls malloc | 6 | `above~`, `detect~`, `gate2imp~`, `impseq~` |
| does not compile: needs s_stuff.h | 6 | `bend.out`, `ctl.out`, `note.out`, `pgm.out` |
| crashed under the shim (exit -11) | 4 | `listspread`, `op`, `pack2`, `selector` |
| does not compile: needs libavcodec/avcodec.h | 4 | `play.file~`, `streamin~`, `sfinfo`, `sfload` |
| calls atom_string | 3 | `format`, `osc.format`, `pipe2` |
| calls buffer_checkdsp | 3 | `conv.filt~`, `shaper~`, `tabreader~` |
| constructor failed | 3 | `comb.filt~`, `giga.rev~`, `changed` |
| dsp method failed | 3 | `delace~`, `lace~`, `merge~` |
| calls class_addpointer | 2 | `hot`, `routetype` |
| calls gettimeofday | 2 | `datetime`, `osc.parse` |
| calls interp_spline (Source/Shared/buffer.c) | 2 | `fbdelay2~`, `filterdelay~` |
| signal inlet 1: with 1 creation arguments its scalar is 3.5, not 0.0 | 2 | `glide~`, `smooth~` |
| signal inlet 1: with 1 creation arguments its scalar is 3.5, not 1.0 | 2 | `drive~`, `power~` |
| calls __fprintf_chk | 1 | `rec` |
| calls binbuf_add | 1 | `midi` |
| calls buffer_free | 1 | `tabreader` |
| calls read_sintab (Source/Shared/buffer.c) | 1 | `xmod~` |
| calls realloc | 1 | `limit` |
| calls value_get | 1 | `var` |
| does not compile: needs aubio/src/aubio.h | 1 | `beat~` |
| does not compile: needs fftease/fftease.h | 1 | `pvretune~` |
| does not compile: needs kiss_fft/kiss_fft.h | 1 | `conv~` |
| does not compile: pdlink.c:20:5: error: unknown type name ‘t_link_handle’ | 1 | `pdlink` |

Reading them:

- `m_imp.h`, `g_canvas.h`, `s_stuff.h` are Pd's internal headers (object and canvas internals, the MIDI and
  scheduler internals). pdlang's `externals/include` holds `m_pd.h` only and its shim defines none of their
  functions. Most `m_imp.h` refusals come through `Source/Shared/magic.h`, ELSE's test of whether a signal inlet is
  connected (`obj_findsignalscalar`); a `g_canvas.h` one comes through `nlist.h` or `dict.h` (the row's reason
  names the file) or from the class's own source, for its canvas calls (its `$0`, its owning patch).
- A call into `Source/Shared` (the file is named in the row) is a function the class's source does not define. A
  manifest row has one source, and a second one would not admit these classes as the shim stands:
  `Source/Shared/buffer.c` also calls Pd's array functions (`garray_*`), which the shim does not define, and
  `Source/Shared/random.c`'s `get_seed` reads the wall clock (`time`).
- `calls free`, `malloc`, `realloc`: memory outside Pd's `getbytes`, which the shim meters.
- The rest are the generator's own measurements: a crash or a failed constructor or `dsp` method under the shim with
  no creation argument, a list outlet of several lengths, a signal inlet's scalar it cannot explain.

## Not tried

| Reason | Classes |
|---|---:|
| an internal class (no box of its own) | 19 |
| a sub-project (C++ or many files with their own libraries) | 4 |
| a second name of del~, made by its setup | 1 |

## The tests

`scripts/gen_probes.py` writes one test patch per class from its descriptor's lets, and `scripts/gen_suite.py` makes
them the `else` family of pdlang's compliance suite (`tests/suite/`; README.md, "The tests"): each row's `-libpd` and
`-pdlang` builds are judged exact, audio and trace, against vanilla Pd running the class's C.

Of the 117 described classes, 108 have a row; the family has 108 rows (with `tests/lib`'s). The manifest's kind of a
class whose row is in the family is the one pdlang derives from its descriptor: 72 `signal`, 5 `mixed`, 30 `control`; the class of a row held out
and a class with no row are `described`.

Rows held out of the family (`scripts/gen_suite.py` `HELD_OUT`):

| Row | Why |
|---|---|
| `pel_c_separate` | separate's float method posts `pd_error(x, "[separate] needs a symbol input")`, which Pd prints as `error: [separate] needs a symbol input`; pdlang's shim (externals/shim/pdshim.c `pd_error`) posts the line without Pd's `error: ` prefix: trace line 1, pdlang 6.000 '[separate] needs a symbol input' / pd 6.000 'error: [separate] needs a symbol input' |

Rows whose trace check leaves out a post (`TRACE_EXCEPT`, a `trace-except` line of `tests/suite/deviations.tsv`;
their audio is exact):

| Row | Post left out | Why |
|---|---|---|
| `pel_s_trig_delay2` | `is deprecated` | Pd posts trig.delay2~'s creation-time `error: [trig.delay2]: is deprecated, use just [trig.delay~] now`; pdlang's build of the class posts nothing |

The classes with no row (`scripts/gen_probes.py` `NO_ROW`), with pdlang's error for the patch:

| Classes | pdlang's error |
|---|---|
| `adsr~`, `asr~`, `susloop~` | sends a message from its perform routine, which is not lowered |
| `ramp~` | has a clock and a signal outlet, which is not lowered |
| `robin` | a message into a C external other than a bang, a float, a list of floats or a message of one of its methods with float arguments (a symbol, `anything` or a run-time symbol: not lowered yet) is not lowered in libpd / pdlang mode (its only methods are `anything` and `set`: a float reaches it as `anything`) |
| `router` | a message into a C external other than a bang, a float, a list of floats or a message of one of its methods with float arguments (a symbol, `anything` or a run-time symbol: not lowered yet) is not lowered in libpd / pdlang mode (its only method is `anything`: a float reaches it as `anything`) |
| `factor`, `float2bits`, `symbol2any` | a connection from an outlet of a C external that does not send a float is not lowered in libpd / pdlang mode (its only outlet sends `anything`) |

Worker hours (wall time): 0.45 for the library's first part, 0.40 for the tests, 1.20 for pdlang's generic fixes and their rows; 2.05 of the 10 the ELSE work has.
