# The inventory of ELSE's compiled classes

Every class ELSE's C makes (`class_new` with a name, or a second name by `class_addcreator`), at pd-else
ea4610c, with what this repository does with it. `census/inventory.tsv` has one row per class (its source, setup
function, role and outcome); this page is its summary, written by `python3 census/inventory.py doc` (README.md,
"The inventory"). No ELSE patch or box text is read: the table comes from ELSE's C and the descriptor generator.

## Outcomes

| Outcome | Classes |
|---|---:|
| described | 179 |
| lowered by pdlang | 1 |
| refused | 203 |
| not tried | 25 |
| all | 408 |

By role: 388 box classes, 1 alias (a second name of a class), 19 internal classes (proxies and helper classes
with no box of their own).

## Described classes

Each has its row in `manifest.txt` and its descriptor in `descriptors/`:

`above~`, `add~`, `adsr~`, `allpass.rev~`, `asr~`, `atan2~`, `autofade.mc~`, `autofade2.mc~`, `autofade2~`, `autofade~`, `balance~`, `biquads~`, `bitnormal~`, `car2pol~`, `cartopol~`, `ceil~`, `cents2ratio~`, `chance~`, `changed2~`, `changed~`, `comb.filt~`, `comb.rev~`, `crackle~`, `crossover~`, `db2lin~`, `dbgain~`, `dcblock~`, `decay~`, `detect~`, `downsample~`, `drive~`, `dust2~`, `envgen~`, `fader~`, `fbdelay2~`, `fbdelay~`, `filterdelay~`, `floor~`, `fm~`, `fold~`, `follow~`, `freq.shift~`, `function~`, `gate2imp~`, `gatedelay~`, `get~`, `giga.rev~`, `glide2~`, `glide~`, `gray~`, `group~`, `hip2~`, `impseq~`, `lag2~`, `lag~`, `lastvalue~`, `limit~`, `lin2db~`, `lop2~`, `lop3~`, `match~`, `median~`, `mov.avg~`, `mov.rms~`, `mtx.mc~`, `mtx~`, `pan4~`, `peak~`, `phaseseq~`, `pick~`, `pimpmul~`, `pink~`, `pm2~`, `pm4~`, `pm~`, `pol2car~`, `poltocar~`, `power~`, `pulsecount~`, `pulsediv~`, `quantizer~`, `ramp~`, `rand.f~`, `rand.i~`, `range~`, `ratio2cents~`, `repeat~`, `rescale~`, `resonator2~`, `resonator~`, `rint~`, `rms~`, `rotate.mc~`, `rotate~`, `schmitt~`, `select~`, `sequencer~`, `sh~`, `sig2float~`, `s2f~`, `sign~`, `sin~`, `slew2~`, `slew~`, `slice~`, `smooth2~`, `smooth~`, `spread~`, `status~`, `sum~`, `susloop~`, `svfilter2~`, `svfilter~`, `tanh~`, `timed.gate~`, `toggleff~`, `trig.delay~`, `trighold~`, `trunc~`, `unmerge~`, `velvet~`, `vu~`, `white~`, `wrap2~`, `xfade.mc~`, `xfade~`, `xgate.mc~`, `xgate2~`, `xmod2~`, `xselect.mc~`, `xselect2.mc~`, `xselect2~`, `zerocross~`, `bicoeff2`, `break`, `car2pol`, `cartopol`, `ceil`, `cents2ratio`, `chance`, `delace`, `elapsed`, `factor`, `float2bits`, `floor`, `fold`, `gcd`, `hz2rad`, `limit`, `listspread`, `loop`, `noteinfo`, `order`, `panic`, `pol2car`, `poltocar`, `quantizer`, `rad2hz`, `rand.f`, `rand.hist`, `rand.i`, `rand.u`, `ratio2cents`, `rescale`, `rint`, `robin`, `routeall`, `router`, `separate`, `shift`, `sign`, `suspedal`, `symbol2any`, `tanh`, `tempo`, `trunc`, `unmerge`, `wrap2`, `trig.delay2~`

## Refusals

The generator's reasons, grouped (a compile error by the header it lacks), most common first:

| Reason | Classes | Examples |
|---|---:|---|
| does not compile: needs m_imp.h | 75 | `allpass.2nd~`, `allpass.filt~`, `bandpass~`, `bandstop~` |
| does not compile: needs g_canvas.h | 68 | `blocksize~`, `brown~`, `del.in~`, `del.out~` |
| calls pd_bind | 9 | `nchs~`, `bend.in`, `ctl.in`, `keycode` |
| a list outlet whose length is not one constant | 7 | `osc.route`, `route2`, `slice`, `sort` |
| does not compile: needs s_stuff.h | 6 | `bend.out`, `ctl.out`, `note.out`, `pgm.out` |
| dsp method failed | 6 | `delace~`, `lace~`, `merge~`, `pan.mc~` |
| inlet_new to another object | 6 | `changed`, `lace`, `merge`, `op` |
| calls garray_class | 4 | `conv.filt~`, `shaper~`, `tabreader~`, `tabreader` |
| does not compile: needs libavcodec/avcodec.h | 4 | `play.file~`, `streamin~`, `sfinfo`, `sfload` |
| calls atom_string | 3 | `format`, `osc.format`, `pipe2` |
| a list outlet on a class whose lets the `sends` measurement does not cover | 2 | `xgate~`, `xselect~` |
| calls class_addpointer | 2 | `hot`, `routetype` |
| calls gettimeofday | 2 | `datetime`, `osc.parse` |
| calls __fprintf_chk | 1 | `rec` |
| calls binbuf_add | 1 | `midi` |
| calls value_get | 1 | `var` |
| constructor failed | 1 | `fdn.rev~` |
| crashed under the shim (exit -11) | 1 | `xmod~` |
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
  no creation argument, a list outlet of several lengths, a signal inlet's scalar it cannot explain. Four of them,
  read in their sources:
  - `fdn.rev~`'s constructor mallocs a buffer of 2^size floats, `-size 23` by default (32 MiB), past the shim's
    8 MiB heap, and uses it unchecked; `-size 16` (256 KiB) would fit, but a symbol creation argument (`-size`) is
    not lowered in libpd / pdlang mode.
  - `xmod~`'s perform routine reads Source/Shared/buffer.c's sine table (`read_sintab`), which its setup never
    makes (`init_sine_table`, which `fm~`, `pm~`, `rotate~` and others call in theirs): the table is NULL, and in
    Pd too (ELSE's shared library holds one table) the class reads it only when another such class was set up
    first, so its output depends on Pd's load order.
  - `xgate~` and `xselect~` send their status list (2 floats, `outlet_list`) from their perform routine when a
    channel's fade ends, which the generator's constant inputs never cause, so it cannot measure the list; and
    pdlang lowers no message sent from a perform routine (`adsr~` and the other NO_ROW classes below), so a
    descriptor would give no row either.

## Not tried

| Reason | Classes |
|---|---:|
| an internal class (no box of its own) | 19 |
| a sub-project (C++ or many files with their own libraries) | 4 |
| a second name of del~, made by its setup | 1 |
| described by the probe run, its manifest row not checked yet | 1 |

## The tests

`scripts/gen_probes.py` writes one test patch per class from its descriptor's lets, and `scripts/gen_suite.py` makes
them the `else` family of pdlang's compliance suite (`tests/suite/`; README.md, "The tests"): each row's `-libpd` and
`-pdlang` builds are judged exact, audio and trace, against vanilla Pd running the class's C.

Of the 179 described classes, 168 have a row; the family has 180 rows (with `tests/lib`'s). The manifest's kind of a
class whose row is in the family is the one pdlang derives from its descriptor: 122 `signal`, 5 `mixed`, 39 `control`; the class of a row held out
and a class with no row are `described`.

The family's rows beside the classes' own are the method rows (`scripts/gen_probes.py` `METHOD_ROWS`), which drive
a signal class's message inlets: `pel_m_follow_reset_loadbang`, `pel_m_follow_reset_metro`, `pel_m_follow_times`, `pel_m_lastvalue_float`, `pel_m_xfade_ctor_float`, `pel_m_xfade_ctor_metro`.

The ctor rows (`scripts/gen_probes.py` `CTOR_ROWS`) give a class whose descriptor records an inlet's scalar as the
constructor's own (`<inlet>=ctor`: a value the generator cannot compute from the creation arguments, which pdlang's
shim supplies to the inlet when nothing reaches it) creation arguments that set it, and leave that inlet unconnected: `pel_s_rand_f_ctor` (`rand.f~ -3.7 5.5`), `pel_s_rand_i_ctor` (`rand.i~ -3.7 5.5`), `pel_s_rotate_ctor` (`rotate~ 2 0.3`), `pel_s_spread_ctor` (`spread~ 2 2 0.4`), `pel_s_xfade_ctor` (`xfade~ 1 0.3`), `pel_s_xselect2_ctor` (`xselect2~ 2 0.6`).

Rows held out of the family (`scripts/gen_suite.py` `HELD_OUT`):

| Row | Why |
|---|---|
| `pel_s_rotate_mc` | rotate.mc~'s perform routine clears its output before it reads its position input, so where the host's output buffer is the position's, the position reads 0: vanilla Pd's output is its input (a position of 0), pdlang's is not (from frame 1, max \|diff\| 0.414) |
| `pel_s_xselect2_mc` | xselect2.mc~'s perform routine adds into its output without clearing it, so its result is what the host's output buffer held plus the selection: 1.0 in vanilla Pd, 2.0 in pdlang from frame 0 |

Rows whose trace check leaves out a post (`TRACE_EXCEPT`, a `trace-except` line of `tests/suite/deviations.tsv`;
their audio is exact):

| Row | Post left out | Why |
|---|---|---|
| `pel_s_trig_delay2` | `is deprecated` | Pd posts trig.delay2~'s creation-time `error: [trig.delay2]: is deprecated, use just [trig.delay~] now`; pdlang's build of the class posts nothing |

The classes with no row (`scripts/gen_probes.py` `NO_ROW`), with pdlang's error for the patch:

| Classes | pdlang's error |
|---|---|
| `adsr~`, `asr~`, `susloop~`, `envgen~` | sends a message from its perform routine, which is not lowered |
| `ramp~` | has a clock and a signal outlet, which is not lowered |
| `robin` | a message into a C external other than a bang, a float, a list of floats or a message of one of its methods with float arguments (a symbol, `anything` or a run-time symbol: not lowered yet) is not lowered in libpd / pdlang mode (its only methods are `anything` and `set`: a float reaches it as `anything`) |
| `router` | a message into a C external other than a bang, a float, a list of floats or a message of one of its methods with float arguments (a symbol, `anything` or a run-time symbol: not lowered yet) is not lowered in libpd / pdlang mode (its only method is `anything`: a float reaches it as `anything`) |
| `factor`, `float2bits`, `symbol2any` | a connection from an outlet of a C external that sends neither a float, a bang nor a list of floats is not lowered in libpd / pdlang mode (its only outlet sends `anything`) |
| `listspread` | a connection from an outlet of a C external that sends neither a float, a bang nor a list of floats is not lowered in libpd / pdlang mode (its outlets send `anything`) |

Worker hours (wall time): 0.45 for the library's first part, 0.40 for the tests, 1.20 for pdlang's generic fixes and their rows, 0.50 for the shim's error prefix, separate's row and the method rows, 1.00 for the last-argument inlet scalar, the shim's allocator and further objects, and their 17 rows, 2.40 for pdlang's shared sources (a manifest's `shared` lines, followed per section by the generator), the shim's setup pool, its `time` that reads 0 and its 4 MiB heap and 1 MiB object pool, ext_pool_check's per-class known lines, 37 classes described and 3 rows, 0.75 for the compliance suite's shared sources of a row's classes (`ORACLE_SHARED`) and the 29 rows of the classes that call them, a random one seeded by its `seed` method, and a tests/lib row linking them, 0.70 for pdlang's inlet scalar the constructor alone knows (`<inlet>=ctor`, filled by the shim) and the 6 classes it describes, with their 12 rows, 0.90 for a float into that inlet (the shim's write of its scalar) and its 2 rows, the shim's 8 MiB heap and filterdelay~ it describes, and the four classes that stay refused, 0.50 for pdlang's bang outlet of a C external (`c:bang`, sent as a bang on the queue), the rows of chance and tempo it lets through and rand.u's and rand.hist's bang outlets printed, 0.35 for rand.hist's row (a histogram set at load and drawn by bangs, both outlets printed), the result written for the operator, and pm6~ left out: its 9 signal lets are past the arm shim's 8 and else-ext measures every manifest class on arm; 9.15 of the 10 the ELSE work has.
