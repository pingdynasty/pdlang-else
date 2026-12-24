# pdlang-else

The [ELSE](https://github.com/porres/pd-else) externals of Pure Data packaged for [pdlang](../pdlang), the
compiler of Pd patches to native, wasm32 and Cortex-M code: the C sources of the classes pdlang's externals runtime can host
(vendored verbatim from pd-else at ea4610c), the descriptor of each class that pdlang reads at compile time, a
Makefile that regenerates the descriptors and builds the library for each target, and the inventory of every class
ELSE compiles, with what became of it here.

A patch that uses a class of this library is compiled with `--ext-path` pointing at `descriptors/`, and the object
pdlang writes, which carries pdlang's externals runtime, is linked with this library.

## Layout

| Path | What it is |
|---|---|
| `manifest.txt` | The library manifest: one row per described class (setup function, source, upstream path, licence, kind, heap cap, the creation-argument vectors the generator probes) and the library-wide values (include directory, the library's name, the classes whose multichannel shapes the generator probes, the classes whose lets a creation value sets, the message methods whose heap it measures). Everything specific to this library is here and in this README. |
| `src/` | The vendored C, laid out as ELSE's `Source/`: `src/audio/` (`Source/Audio`), `src/control/` (`Source/Control`), `src/aliases/` (`Source/Extra/Aliases`), `src/shared/` (the `Source/Shared` headers the sources include). Verbatim copies; never edit them. |
| `descriptors/` | `<class>.desc` for each class of the manifest: what pdlang knows of a class (its lets, methods, sizes, heap). Written by `make descriptors`, committed. |
| `PROVENANCE`, `licenses/` | One line per vendored file (path, upstream path, commit, sha256, licence), and ELSE's licence. |
| `census/inventory.py`, `census/inventory-inputs.tsv`, `census/inventory.tsv`, `docs/INVENTORY.md` | The inventory: what an ELSE checkout and the descriptor generator's run over every class said (the inputs), one row per class ELSE's C makes (its source, setup function, role, and its outcome: described, refused with the generator's reason or pdlang's, lowered by pdlang itself, or not tried and why), and its summary. "The inventory" below. |
| `tests/signal/`, `tests/pd/<row>/`, `tests/lib/` | The test patches: one per class pdlang builds (`pel_s_<name>.pd` for a class with a signal let, `pel_c_<name>/pel_c_<name>.pd` for one without, written by `scripts/gen_probes.py`, with its method rows `pel_m_<row>/pel_m_<row>.pd`), and the patches the suite also links with the library alone (`tests/lib/pel_l_dcblock_phasor.pd`; `tests/lib/pel_l_sin_white.pd`, whose classes call the shared sources; `tests/lib/pel_l_vosim_gendyn.pd`, whose classes call `fmin` and `remainder`; `tests/lib/pel_l_blsaw.pd`, whose `bl.saw~` calls `cexpf` and `__divsc3`, its wasm32 row judged within 1e-6 a sample of the native one (wasi-libc and compiler-rt round them otherwise: `EXT_LIB_WASM32_TOL` in `scripts/gen_suite.py`); `tests/lib/pel_b_lib_comb_filt.pd`, a class whose setup symbol is Pd's hex-escaped `setup_comb0x2efilt_tilde`), and the heap rows, linked with the library alone too (`tests/pd/pel_hp_<row>/`, `tests/pd/pel_hq_<row>/`: a message that resizes a class's heap). "The tests" below. |
| `tests/suite/` | Those patches as the `else` family of pdlang's compliance suite (`cases/else.mk`, `patches/else/` links to them, `deviations.tsv`), written by `scripts/gen_suite.py`; `make suite` runs them. |
| `tests/arm-pools-known.txt` | The pools of pdlang's arm runtime the classes are known to outgrow, with their measured use and why (read by pdlang's `externals/ext_pool_check.sh --known`). |
| `Makefile`, `scripts/check-provenance.sh`, `scripts/check-parse.sh` | The targets below, from the pdlang-cyclone repository's Makefile; a target that reads a script of one library only runs where that script is (`check-census`, `check-inventory`, `check-classes`); `scripts/check-provenance.sh` is `make check-provenance`, `scripts/check-parse.sh` `make check-parse`. |
| `LICENSE` | GPL-3.0-or-later, the licence of this repository's own files (the Makefile, the scripts, the manifest, the inventory, this README). |

## Licences

The vendored files keep their own licences and notices: every file of `src/` and `licenses/` is ELSE's, under the
WTFPL version 2 (`licenses/ELSE-LICENSE.txt`, copyright 2017-2023 Alexandre Torres Porres and others). Some sources say
in a comment that they are based on other code: `src/audio/limit~.c` was adapted from SuperCollider (GPL-3.0-or-later,
noted in its `PROVENANCE` line); `svfilter~`, `bitnormal~` and `shift` name cyclone's classes,
`rms~` and `vu~` MSP's `env~`, `svfilter2~` plaits' filter and `separate` zexy's `symbol2list`. ELSE's
`Source/Shared` third-party code (aubio, ffmpeg, kiss_fft, fftease, ...) is not vendored: no described class uses it.
The repository's own files are GPL-3.0-or-later (`LICENSE`).

## Using the library

Build the library for your target, compile the patch with this repository's descriptors, and link (here natively;
`TARGET=wasm32` and `TARGET=arm` build the other two with the flags pdlang's `externals/build.sh` uses for them):

```sh
make lib TARGET=native PDLANG=/path/to/pdlang O=/tmp/else         # /tmp/else/lib/native/libpdlang_else.a
pdlang -c --ext-path=descriptors my_patch.pd -o my_patch.o
cc -o host host.c my_patch.o /tmp/else/lib/native/libpdlang_else.a -lm
```

The object carries pdlang's externals runtime, which the library's classes call: no runtime library is linked. An
object compiled with `-fextrt=external` imports the runtime instead and also links it, after the library:
`sh /path/to/pdlang/externals/build.sh native /tmp/extrt --extrt-only` writes `/tmp/extrt/libpdlang_extrt.a`. pdlang's `docs/USER-GUIDE.md`
("C externals") describes the host side, and `-emit-header` names the setup symbols the object needs.

Do not compile the library with `-ffast-math` (or `-ffinite-math-only`). ELSE marks a signal inlet's scalar as unset
with a NaN bit pattern (`src/shared/magic.c`), and under finite-math clang folds `else_magic_isnan()`, a test of a
`t_float` argument's bits, to 0. Every class that takes a float on an unconnected signal inlet then reads the
magic NaN as its value: `moog~` outputs NaN or silence, in the unchanged double source as in the single precision one.
`make lib` uses pdlang's flags (`-O2`, IEEE arithmetic), which keep the test. Testing the bits through the scalar's
address (a `const t_float *`) instead of a `t_float` value holds under `-ffast-math` too.

The manifest's kind column says what the tests show of each class (pdlang's `docs/DESIGN-externals.md` 2.10): `signal`
(a unit of pdlang's signal seam: a class with a signal let; `ffdelay~` too, whose clock only re-sorts the DSP graph;
its shapes that Pd makes multichannel, two or more delay times as creation arguments or in a `time` message with no
signal into its right inlet, stay refused by name, as do the other 59 classes' shapes of two or more floats that Pd
makes multichannel (an oscillator's or noise's `list` of frequencies, a filter's `freq` list, `get~ 1 2`), and so do
the 19 classes' shapes whose channel count is one atom's value above 1 or one only the running patch knows
(`white~`'s `ch 2`, `group~`'s `n 2`, `mtx.mc~`'s `outs 2`, `repeat~ 4`), while a value of 1 builds:
docs/INVENTORY.md, "The tests"; the 18 classes whose inlets and outlets a creation value sets, the manifest's
`letvalues` (`xfade~ 2`, `rotate~ 3`, `spread~ 3 2`, `select~ 3`, `autofade~ 10 2`; each descriptor's `letvalues`
line lists the ranges of values that give its lets, `xfade~`'s `arg0=<2`, so `xfade~ 0` and `xfade~ 1.5` build
with those lets), and `limit`, whose second argument's value sets its outlets, build only at the shapes that give the
descriptor's `inlets` / `outlets` lines' lets and stay refused by name at the others; the 5 whose argument count sets
their lets, which the manifest lists under `tablelets` (`chance~ 50 50`, `match~ 1 2`, `chance 1 2 3`, `routeall a b`,
`pack2 5`), build with the lets, heap, proxies and sends of the row of as many arguments in their descriptor's
`variadic table`, up to five arguments (`pack2`: eight), and are refused by name past them (the `tests/pd/p392t_*`
rows); and the 18 classes of one
`letvalues` atom the manifest also lists under `letshapes` (the seven control classes `shift`, `robin`, `router`,
`selector`, `listspread`, `delace` and `unmerge`, and the eleven signal classes `xfade~`, `rotate~`, `select~`,
`unmerge~`, `xgate2~`, `xselect2~`, `pan~`, `autofade~`, `autofade2~`, `xgate~` and `xselect~`), whose descriptors'
`letshapes` line has the lets, heap, inlet scalars, proxies and sends of each other value up to 8, build at those
values too (`router 5`, `selector 6`: the `tests/pd/pel_yl_*` rows; `xfade~ 2`, `xfade~ 2.5`, `select~ 7`: the
`tests/pd/pel_ys_*` rows, each a signal into its last inlet and its last outlet read) and stay refused by name
above 8 (`router 9`, `select~ 9`); `mtx~` and `spread~`, of two atoms, stay refused outside their ranges; the 20
classes the manifest lists under `listsends` (`unmerge`, `delace`, `sort`, `routeall`, `op`, `slice` and 14
one-outlet classes such as `ceil`, `fold` and `quantizer`), whose descriptors' `listsends` line has the rule of what
each outlet sends for a list of every length (`op`'s for a float too: `op + 10 20` given a float sends two;
`slice`'s cut at its count), build a list of two or more floats (the `tests/pd/pel_ll_*` and `tests/pd/pel_sl_*`
rows) unless the length is set at run time (`unmerge`'s group-size inlet, `op`'s right inlet or `slice`'s count
inlet fed; a float into `slice` builds with it fed), which the other class that sends the list it got (`loop`) stays refused for by name;
four classes that split a list, `delace`, `unmerge`, `slice` and `listspread`, which the manifest lists under `symatoms`
too, take one with names in it: each name leaves from the outlet the rule of `delace`'s, `unmerge`'s or `slice`'s
`listsends` line gives its atom, or from the next outlet of `listspread` as a symbol (the `tests/pd/pel_del_*` and
`pel_unm_*` rows, `pel_sl_mix`, `pel_sl_names_neg`, `pel_sl_names_zero`, `pel_sl_one`, `pel_sl_post`, `pel_sl_run`,
`pel_sl_chain` and `pel_sl_rin_sym`, and `pel_lsp_sym`, `pel_lsp_bad`, `pel_lsp_one` and `pel_lsp_run`: a name first,
in the middle, last and alone, a message of another selector into `unmerge`, the messages Pd or the class posts about,
one to eight outlets, floats known only at run time beside the names; a name made at run time refused by name);
a word a class has no method for is Pd's post with names after it too (`foo 1 a` into `delace`, `listspread`, `slice`
and `ceil`: `pel_del_word`, `pel_lsp_word`, `pel_sl_post`, `pel_ceil_word`);
`routeall`, which the manifest lists under `echoparts` and `symatoms` too, sends any message on whole from the outlet
its C picks (the `tests/pd/pel_rta_*` rows: a float and a name as the creation atom, `list`, `symbol`, `bang` and
`float` as one, the index inlet fed, names at every atom, one atom, a bang, each into a `changed`; a name made at run
time refused by name; the `tests/pd/p392t_rta_*` rows: two to five creation atoms);
the four classes the manifest lists under `outshapes` (`float2bits`, `factor`, `listspread`, `symbol2any`), whose descriptor's
`outshapes` line has the messages each outlet sends (`float2bits`' under selectors of its own C: `list` of 32 bits,
or `mantissa`, `exponent` and `sign` after a `split`; `factor`'s float or list of 1 to 24 prime factors, measured
with the manifest's `outprobes` powers of two; a bang, a float or a symbol from each outlet of `listspread`, its
`letshapes` rows each with their own), build with pdlang's queue matching each message's selector and length (the
`tests/pd/pel_fb_*` rows: `split` printed and through a `route mantissa exponent sign`, `set` and a bang, a float
into its right inlet; the `tests/pd/pel_fac_*` rows: 1, primes, 12, 2^16 and 2^24; the `tests/pd/pel_lsp_*` rows:
`listspread 3`, `listspread` and `listspread 1`; `symbol2any`'s bang or the plain name it was given sent on as the
selector, `(s)`, its `symbol` slot listed under `symatoms` too: the `tests/pd/pel_s2a_*` rows, `symbol foo` printed,
through a `route foo bar` and a `t a a`, the empty symbol, and a name with a space, `float` and `inf` refused by name);
`break`, which the manifest lists under `echoparts` and `symatoms`, whose descriptor's `echoparts` line says its outlet
sends parts of the message it got (`-a 1 2 -b x 3 -c` into `break -`: `-a 1 2`, `-b x 3` and `-c`), builds with an arm
of pdlang's queue for each part a message with names can be cut into (the `tests/pd/pel_brk_*` rows: names, floats, a
bang and lists cut at `-`, at `--` and at `s`, a `$1` in the message, no creation symbol; a message of ten names after
its selector and a symbol made at run time refused by name); `hot` and `limit`, which the manifest lists under `stored`,
whose descriptor's `stored` line says when they send a message they kept (`hot` what each inlet got last, on any later
message; `limit` the last that came while it was closed, from its clock), build with an arm of pdlang's queue for each
message the box can get (the `tests/pd/pel_hot_*` rows: floats, names, `set`, a bang, a `metro`'s counter, four inlets,
messages from `route`, `pack`, `list` and a send; a name made from a number refused by name; the `tests/pd/pel_lim_*`
rows: floats, names, lists and a bang while it is closed, a `metro` faster than its time); `robin`, `router` and
`changed`, whose descriptors' `echoparts` line says that they send the message they got whole (`* whole` from every
outlet of a box of any size, `robin` and `router`; `1 whole`, `changed`'s outlet for a message like the one before),
build with one arm of the queue per outlet, and a bang into `changed`, whose `stored bang` line says that it sends the
last message either inlet got, with an arm for each the box can have kept, its creation atoms' among them (the
`tests/pd/pel_rob_*`, `pel_rou_*` and `pel_chg_*` rows: floats, names, lists, a bang, `set`, six outlets, a message
sent twice, the right inlet, fresh boxes, one `changed` after another; a symbol made at run time refused by name),
`mixed` (one of those with no signal outlet, a clock or a message outlet sending what reaches the patch: `peak~`,
`rms~`, `vu~`), `control` (no signal let: a call target of pdlang's run-time queue) for a class whose
row of `tests/` is exact against vanilla Pd running the class's C, and `described` for the others: pdlang has the
descriptor, and the class either does not build or its row is held out ("The tests"). pdlang derives the kind from the
descriptor itself; the generator does not read the column. pdlang embeds no ELSE class except `knob`, which it lowers itself as a
GUI value box (pdlang's `docs/VANILLA-SCOPE.md`), and `args`, `default`, `var`, `canvas.edit`, `receiver` and `sender`,
which its loader replaces with vanilla boxes sending the abstraction's arguments or the stored message, reading and
setting the named `[value]`s, sending 0 at load and on a bang, or receiving from and sending to the names given as
creation arguments (`[r]` / `[s]`; a `sender` with a box wired into a name inlet is refused), `receiver` with a box
wired into it, which its loader keeps with its canvas environment and its control layer lowers when its inlet gets
symbols or lists of one or two names, at load or while the patch runs (constants, or names the run-time queue
computes, from a finite set): it receives from its creation names until the first and from the last one's names
after, bound at that point first in their buses (receivers bound to one name after creation get its messages newest
bind first, as they bound it while the patch ran), `clear` unbinds them and `bang` sends them out (the empty symbol is
ignored; an open set of names, a name a nameless `[value]` named at load may take, more than 8 name slots linked
through names they share, a list ELSE posts an error for, learn mode or another message into it is refused), and
`dollsym`, which its loader rewrites into a box holding the canvas environment its depth walks to
and its control layer realises symbols against (a constant at compile time, a finite set of run-time ids through a
table; an open set, or a symbol that does not realise to one plain symbol, is refused), and `format`, whose slots
its control layer formats as ELSE's C does (a constant input at compile time, a run-time float into an integer slot
or symbol into `%s` from a finite set through a table; an open set, a run-time float into a float or `%s` slot, a
symbol into a number slot and a format ELSE posts about are refused), and `canvas.setname`, whose name its control
layer reads as a canvas's, the box removed: a `vis`, `dirty`, `goprect` or `donecanvasdialog` sent there is dropped
with a warning, any other message is refused, as is a box with one wired into it (`else/args`, `else/default`,
`else/var`, `else/canvas.edit`, `else/canvas.setname`, `else/receiver`, `else/sender`, `else/dollsym`, `else/format` always, the bare names with a descriptor of this library on `--ext-path`; pdlang's `docs/DESIGN-externals.md` and
`docs/DESIGN-else-canvas.md`); their C has no descriptor and is linked into the oracle of their rows only
(`scripts/gen_suite.py` `LOWERED_BY_PDLANG`). `lb` and `loadbanger` keep their descriptors (so the bare names are ELSE's
classes), but pdlang's desugaring replaces each box with vanilla boxes that bang at Pd's `LB_LOAD`, `LB_INIT` (`-init`) or
clock time 0 (`-fin`) and does not call their C (docs/INVENTORY.md, "The tests", lists the forms). So it does for
`initmess` (a descriptor kept: a `[loadbang]` into the message of its arguments) and for `sr~` and `nyquist~` (no
descriptor, their C calls `value_get`: an `LB_INIT` bang into `[samplerate~]` and ELSE's arithmetic; `else/sr~`
always, the bare names with a descriptor of this library on `--ext-path`), their C linked into the oracle of their
rows only (`scripts/gen_suite.py` `LOWERED_BY_PDLANG` for the two). So it does, spelt the same way, for `message`
(no descriptor, its C calls `canvas_realizedollar`: a box fed only bangs, its right inlet free, becomes a vanilla
message box of its arguments' messages) and drops `click` with a `never-fires` warning (no descriptor: only Pd's
editor sends the click it bangs on), their C linked into the oracle of their rows only. Without `--ext-path`
another ELSE box is an unknown class.

## Make targets

Run them inside pdlang's CI image (`ci/container.sh run ...` from a pdlang checkout, which mounts that checkout and its
scratch), with `PDLANG` the pdlang checkout whose tools they use (the descriptor generator `tests/tools/ext_descgen.py`, the
runtime and `m_pd.h`, `externals/build.sh`) and `O` a directory they may write. They write nothing else, so this repository
may be mounted read-only:

| Target | What it does |
|---|---|
| `make descriptors` | Regenerates the descriptor of every manifest class into `$(O)/descriptors` (`ext_descgen.py --manifest`, the bring-your-own path of pdlang's generator). |
| `make check-descriptors` | The same, then `descriptors/` against it byte for byte. |
| `make check-lets` | Creates each class in the image's libpd and compares its inlets and outlets with its descriptor's (`ext_descgen.py --check --manifest`). |
| `make check-parse BIN=<pdlang compiler>` | Each descriptor read by the pdlang compiler `BIN` (`scripts/check-parse.sh`): a one-box patch of its class compiled in libpd mode with `--ext-path=descriptors`; FAIL naming each class whose descriptor pdlang refuses as malformed (an `[ext-descriptor]` error), which `check-descriptors` alone passes when the generator writes it. Needs no `PDLANG`. |
| `make lib TARGET=native\|wasm32\|arm` | `$(O)/lib/$(TARGET)/libpdlang_else.a`: every manifest class, no runtime (`externals/build.sh --classes`); `$(O)/lib/$(TARGET)/classes.txt` has one `ok` or `fail` line per class. |
| `make check-provenance` | Every file of `src/` and `licenses/` has its `PROVENANCE` line, sha256 and licence. Needs no `PDLANG`. |
| `make check-suite` | `tests/suite/` is what `scripts/gen_suite.py` writes, every class of kind `signal`, `mixed` or `control` is created by a row, and the script's self-test of that rule. Needs no `PDLANG`. |
| `make check-inventory` | `census/inventory.tsv` is what `census/inventory.py table` writes from `census/inventory-inputs.tsv` and `manifest.txt`, `docs/INVENTORY.md` is what `census/inventory.py doc` writes from those, and every described row of the table has its manifest row and descriptor. Needs no `PDLANG` and no ELSE checkout. |
| `make check BIN=<pdlang compiler>` | All of the above, `lib` for the three targets; prints `check: PASS`. |
| `make suite BIN=<pdlang compiler> [GOLDEN_CACHE=<dir>] [ROWS=<patterns>] [-j N]` | The rows of `tests/suite/` through pdlang's compliance suite (pdlang's `tests/README.md`, "Running another repository's rows"): each row's `-libpd` and `-pdlang` build `exact` and `trace` against the golden vanilla Pd renders with the classes' C linked (`golden/libpd-c/`), and the `-extlib` rows of the `tests/lib`, `tests/pd/pel_hp_*` and `tests/pd/pel_hq_*` rows (native, wasm32 bit for bit but where its `EXT_LIB_WASM32_TOL` limits stand, thumbv7em link). |

The Makefile's `check-census` and `check-classes` (the census of pdlang-cyclone's classes through pdlang's externals runtime) read
scripts this repository does not have (`census/ext_census.py`, `census/test_classes.py`); `make check` runs each only
where its script is, so here it runs neither.

The container does not mount this repository: run the targets on a copy of it under `$SCRATCH_DIR`, from a pdlang
checkout with `SCRATCH_DIR` set:

```sh
cp -r ../pdlang-else "$SCRATCH_DIR/else" && ci/container.sh run sh -c \
  'make -C "$SCRATCH_DIR/else" check-descriptors check-lets check-parse PDLANG="$PWD" BIN=<pdlang> O="$SCRATCH_DIR/else-o"'
```

To change a descriptor, edit the manifest (or update a source with its `PROVENANCE` line), run `make descriptors`,
read the difference, and copy `$(O)/descriptors/*.desc` over `descriptors/`.

The creation-value lets survey (no target: the Makefile is the pdlang-cyclone repository's) creates each described
class under pdlang's externals runtime at 0 to 5 float creation atoms and at a set of values in each atom, and prints
one line per class whose lets at a shape pdlang does not refuse are not those its descriptor's lines give, a crash
named as such, then a summary line (docs/INVENTORY.md, "The tests", has its result):

```sh
ci/container.sh run python3 -I tests/tools/ext_descgen.py --survey --manifest "$SCRATCH_DIR/else/manifest.txt" \
  --desc-dir "$SCRATCH_DIR/else/descriptors"
```

## The tests

`scripts/gen_probes.py OUT` writes one patch per class from its descriptor's lets (its docstring has the forms): a
class with a signal let gets `osc~` sources into its signal inlets, its signal outlets into the `dac~` and its message
outlets into `print`s (`tests/signal/pel_s_<name>.pd`); a class with none gets a counter stepped by a `metro` into its
left inlet (the metro's bangs for a class no float reaches and for `chance` and `rand.hist`, which only a bang draws from;
`rand.hist` first gets a loadbang'd `1 2 3, unrepeat 1`, a three-bin histogram drawn without repeats), a loadbang'd float into each other float inlet and its
outlets into `print`s (`tests/pd/pel_c_<name>/pel_c_<name>.pd`). Copy its output over `tests/`, then run
`scripts/gen_suite.py`, which writes `tests/suite/` from `tests/` (its docstring has the row forms):

```sh
python3 scripts/gen_probes.py "$SCRATCH_DIR/gp" && cp -r "$SCRATCH_DIR/gp/tests/signal" "$SCRATCH_DIR/gp/tests/pd" tests/
python3 -I scripts/gen_suite.py
ci/container.sh run sh -c 'make -C "$SCRATCH_DIR/else" suite PDLANG="$PWD" BIN=<pdlang> O="$SCRATCH_DIR/else-o" -j4'
```

Which classes have a row, the rows held out of the family (`scripts/gen_suite.py` `HELD_OUT`) or judged with a trace
exception (`TRACE_EXCEPT`), the classes with no row (`scripts/gen_probes.py` `NO_ROW`) with pdlang's error for their
patch, and the worker hours the ELSE work has taken are in `docs/INVENTORY.md`, "The tests", which
`python3 census/inventory.py doc` writes from those tables (`doc --check` fails when the page differs).

A class's own row leaves its message inlets unconnected; the method rows (`tests/pd/pel_m_*`, `scripts/gen_probes.py`
`METHOD_ROWS`) drive those of `follow~` (its `reset` from a loadbang'd message and from a metro, the metro's counter
into its attack and release times) and `lastvalue~` (the counter into its last value). The rows leave unconnected what
pdlang does not build: the inlets of another selector (`limit~`'s `amp` and `dur`, `elapsed`'s `reset`, `separate`'s symbol inlet
of the empty selector, ...: pdlang refuses a symbol into a C external, "a message into a C external
other than a bang, a float, a list of floats or a message of one of its methods with float arguments (a symbol,
`anything` or a run-time symbol: not lowered yet) is not lowered in libpd / pdlang mode") and the outlets that send
`anything` (`delace`'s, `routeall`'s, `unmerge`'s); a bang outlet is printed (`rand.u`'s and `rand.hist`'s end-of-set
bangs, `chance`'s and `tempo`'s). So `separate`'s row sends it
floats only, which it answers with its `needs a symbol input` error and nothing from its outlet.

The `pel_mf_*` rows (`tests/pd/`) store what a C external sends into a box's cold inlet (`rescale` into a `[f]`, `ceil`
into a `[+ ]`), at load and on each `metro` tick, beside a nameless `s` named at load by `makefilename`: pdlang's run-time
queue folds that name while the external's outlet writes its state. An outlet that starts a `del` there stays refused by
name (`pel_mf_refused_del`).

The heap rows (`tests/pd/pel_hp_*` and `pel_hq_*`) send a class a message that resizes the heap its constructor took. pdlang's suite
builds a row's `-libpd` and `-pdlang` rows with the C library's `malloc` and `realloc`; only the library build gives a
class the externals runtime's, sized by its descriptor as on a target, so `scripts/gen_suite.py` gives these rows
their `-extlib` rows. `pel_hp_avg_shrink` sends `mov.avg~` a smaller `size` from a loadbang, whose buffer, the last
block of a heap its constructor filled, shrinks in place. `pel_hp_limit_quiet` sends an unconnected `limit` a 40-atom
list twice from a loadbang: the second arrives while it is closed, and `limit` `realloc`s the 32-atom block its
constructor took with `getbytes`. The manifest's `getbytes-header limit` line has the generator, `make lib` and pdlang's
suite build `limit` with the runtime's `getbytes` that writes `malloc`'s header, so the runtime's `realloc` takes that
block (and the suite's `-libpd` and `-pdlang` rows build `limit` with the runtime's allocator too, never libc's
`realloc` on a block of the runtime's heap); its `heap_msg` of 1,024 bytes is room right after that block, which the
`realloc` grows into in place, so a closed `limit` stores lists of up to 96 atoms. Three rows send a class a message
that grows its heap past its constructor's, from a loadbang, so pdlang sizes the box's heap for it from the
descriptor's `msgheap` line (below): `pel_hp_avg_grow` sends `mov.avg~` `size 400` (a heap of 3,264 bytes against its
constructor's 864), `pel_hp_apr_size` sends `allpass.rev~` `size 30` (two buffers of 30 ms at the build's maximum
sample rate), and `pel_hp_seq_set` sends `sequencer~` one `set 5 6 7` (4,112 bytes more), which a metro then steps
through. Two rows of one patch, `tests/pd/pel_hq_avg_size`, send `mov.avg~ 50` a `size 4000` from a host event (an
`[r sz]` into `[size $1(`), before the first block: a message of a run-time value, which the heap the compiler sizes,
`pdlang_heap_size()`, does not count (864 bytes, the constructor's). `pel_hq_avg_size`'s `-extlib` rows, given that
heap, drop it with one post, `pdlang: mov.avg~ heap full (32016 bytes requested), message dropped`, and keep the
old buffer (pdlang's deviation `ext-heap-cap`; its `-extlib` row's trace leaves the post out, the argument
`EXT_LIB_TRACE_EXTRA` that `scripts/gen_suite.py` writes, with the `pel_hq_avg_size-pdlang-extlib trace-extra` line
of `tests/suite/deviations.tsv` giving the reason); `pel_hq_avg_size_room` is the same patch (its folder's patch and
events are links to them) whose host gives
a heap of 32,928 bytes (pdlang's `HOST_HEAP` argument: the minimum plus the message's 32,064), which serves it, its
every row exact. The size arrives while the buffer is still zero and the average is over 50 samples either way, so
the audio of both is Pd's; the post is what tells them apart.

The manifest's `msgheap` lines name the six classes whose message methods allocate past their constructor, each with
the messages the generator sends the method (`msgheap-state limit 10 , bang` makes the `limit` it measures, closed by a
first message). Each descriptor's `msgheap` line is the measured heap as a rule over the message's atoms (pdlang's
`docs/DESIGN-externals.md` 2.3): `mov.avg~` and `mov.rms~` `size arg0 * 8 + 64 peak` (8 bytes a sample, the instance's
whole heap after a `size`), `allpass.rev~` `size arg0 * 768 + 1136 peak sr` (its two buffers of 8 bytes a sample at
48 kHz, the old ones held while they are reallocated, growing with the sample rate), `sequencer~` and `impseq~`
`set const 4112 each` (a 4 KiB block never freed at each `set`), `limit` `list count * 16 + 16 peak ; anything count *
16 + 16 peak` (16 bytes an atom and `malloc`'s header). pdlang sizes a box's heap by the line over the constant
messages the patch sends the method (pdlang's `docs/DESIGN-externals.md` 1.1b): the larger of `heap_ctor` and each
`peak` rule's size, plus each `each` rule once for every call the loadbang makes, plus `heap_msg`; a message of a
run-time value adds nothing. So `pel_hp_limit_quiet`'s `limit`, whose 40-atom list takes 656 bytes past its
constructor's 528, has a heap of 1,680 bytes.

A class that calls a helper of the manifest's `shared` sources (`src/shared/random.c`, `src/shared/buffer.c`) has its
row's `ORACLE_SHARED` argument naming them (`scripts/gen_suite.py`), so pdlang's suite links them beside the class in
the oracle and in pdlang's build. A class that seeds a generator through `get_seed` gets a loadbang'd `seed 1` into
its left inlet: unseeded, it reads the wall clock (vanilla Pd's; the externals runtime's reads 0). The creation
arguments `-seed 1` seed it too (pdlang hands a C external its symbol creation arguments as Pd does: `pel_sy_white_seed`,
`pel_sy_lfnoise_seed`, `pel_sy_randhist_u`; `pel_sy_rescale_*` and `pel_sy_abs` give `rescale` its flags, the last
through an abstraction's `$1` in two instances). A class that calls `get_seed` and has no
`seed` method (`moog~`) cannot be seeded: its row's `ORACLE_ONLY` argument names `tests/suite/clock0.c`, a `time` that
reads 0, linked into the oracle alone. pdlang's suite builds a class with its `time` the externals runtime's, which reads
0 (as the library build does), so the oracle and pdlang's build of the row draw the same numbers; clock0.c in pdlang's
build would define that clock a second time.

A class that reads a Pd table it names at creation is listed on a manifest `tables` line (`tables tabreader~`): the
generator then lets it reach pdlang's table calls (`garray_class`, `pd_findbyclass`, `garray_getfloatwords`, ...), which
it measures over a probe table, and writes the descriptor's `tables creation` line (descriptor format 5); every other
class calling them stays refused (`calls garray_class`). A class that passes buffer.c the channel its creation atoms
give (`-ch 3`, or a float after the name: `tabreader~ t 2` reads `1-t`) is listed `tables <class> ch`, its line
`tables creation ch`; every other one passes channel 0, so a float after its name is its own parameter
(`wavetable~ t 220 0.25`, a frequency and a phase). pdlang builds such a box over a table of the patch that nothing
writes at run time, refusing by name a name no table has and a message that renames the table: a method of one symbol
(`set`, `wavetable~`'s `table`) and, with `ch`, `channel`. `tabreader~`, `tabreader`, `conv.filt~`, `shaper~`,
`wavetable~`, its alias `wt~` and `wt2d~` are the seven: rows `pel_tb_*`, `pel_cf_*`, `pel_shp_*`, `pel_wt_*` and
`pel_w2d_*`, and `pel_tb_lib_reader`, `pel_cf_lib_ir`, `pel_shp_lib_tf` and `pel_w2d_lib_xfade` in tests/lib.
`wavetable~`'s `set 1 330` (a frequency of its list) is a call (`pel_wt_set`); its four signal inlets are rows
(`pel_wt_inlets`), and a list of two frequencies or `-mc 220 330` makes Pd's output two channels, refused by name
(`pel_wt_refused_mc`; its `multiout` line's `f:-mc` entry, measured from its `ctorflag -mc` line). `wt2d~` is
`wavetable~` with a fifth signal inlet: its table cut into `-n <columns> <rows>` frames crossfaded by its last two
inlets (`pel_w2d_n`, `pel_w2d_inlets`, `pel_w2d_lib_xfade`), its `set`, `-mc` and `table` as `wavetable~`'s
(`pel_w2d_set`, `pel_w2d_refused_mc`, `pel_w2d_refused_table`). Its `n` message is refused by name
(`pel_w2d_refused_n`): its C function reads two floats, the columns and the rows, where the class registers `n` with
one, so the rows Pd sets come from an argument Pd never passes. A box Pd makes before its table (a box above the table's `#X array` in the file) misses
the table in its constructor, as in Pd, and finds it when DSP starts or at its next lookup: `tabreader~` and
`tabreader` then post Pd's `no such array` (rows `pel_tb_pre_*`), `conv.filt~` posts nothing (`pel_cf_pre`). Each
array is placed in that order by its own record, whatever canvas holds it: the rows `pel_tb_ord_*` read the arrays of
a graph holding two (`pel_tb_ord_two`, `pel_tb_ord_cf2`, and `pel_tb_ord_pre2` with a reader above the graph), a graph
beside an empty sub-patch (`pel_tb_ord_empty`), one two canvases deep (`pel_tb_ord_deep`) and one in an abstraction
used twice (`pel_tb_ord_abs`).

A creation flag whose float sizes the constructor's heap is measured by the generator from the manifest's `ctorflag`
lines (`ctorflag rand.hist -size 100;1000;3000`): it makes the instance with the flag and each value alone, and the
descriptor's `flags` line (descriptor format 2) holds the rule over the flag's float, `-size heap arg0 * 8`, which
pdlang counts in the box's heap, `sr` for a duration (`ffdelay~ -size <ms>`), and for two such flags together their
`pair` rule over a grid of both (`rand.hist`'s `-eq` table grows with its `-size`: `-size -eq pair 4 8 0 0`). The rows
`pel_sz_randhist_1000` (`rand.hist -seed 1 -size 1000 -eq 1`, whose 12,000 bytes passed the constructor's measured
1,024), `pel_sz_randhist_100`, `pel_sz_randhist_eq`, `pel_sz_randhist_size`, `pel_sz_mov_avg`, `pel_sz_mov_rms` and
`pel_sz_ffdelay` build such boxes exactly. A flag that gives the instance other outlet messages is `refused` there:
`rand.f -n 3` and `rand.i -n 3` send lists of three from a float outlet (`pel_sz_refused_randf_n`,
`pel_sz_refused_randi_n`). `comb.rev~`, `fbdelay~` and `fbdelay2~` take their `-size` only before their floats, where
pdlang refuses any symbol since the descriptor reads argument 0 as an inlet's scalar.

A heap that is a power of two of one flag's float beside a line of another's (`fdn.rev~ -size n -max m` mallocs 2^n
floats and five blocks of m delay lines; its bare box, `-size 23` by default, takes 32 MiB, past the runtime's 8 MiB
heap) is measured from the manifest's `heappow2` lines, one per flag with the default and the bounds the class's source
reads and the values to measure (`heappow2 fdn.rev~ -size pow2 default 23 clip 16 30 values 16;17;18`): the
generator describes the class from a vector that fits (`-size 16`), makes the instance at each point of the grid of
both flags' values, and writes the descriptor's `heap_pow2` line (descriptor format 9), `-size pow2 4 default 23 clip
16 30 ; -max line 28 default 1024 min 4 ; const 112 ; upto 8388608`, the sum pdlang takes as the box's constructor
heap, `upto` the runtime's heap it was measured in; `heap_ctor` holds the sum at the defaults. pdlang builds
`pel_fdn_16`, `pel_fdn_20` and `pel_fdn_msg` exactly and refuses the bare box and `-size 21` by name
(`pel_fdn_refused_bare`, `pel_fdn_refused_21`). A `ctorhang` line names a flag with which the constructor never
returns (`fdn.rev~`'s `-exp`, which its argument loop never moves past): the generator checks that it still runs after
10 s, and the descriptor's `flags` line's `-exp hangs` entry has pdlang refuse the box by name (`pel_fdn_refused_exp`).

A float creation atom that sizes the heap (`mov.avg~ 5000`: 40,072 bytes past the 864 of its default 100 samples) is
measured from the class's manifest vectors, `-` and vectors that differ at that atom alone (`-;1000;3000;5000`): the
descriptor's `heap_ctor` is the empty vector's and its `heap_args` line (descriptor format 3) the atom's rule,
`arg0 heap arg0 * 8 + 72`, measured at 48 and 96 kHz and raised past the 16-byte rounding of the runtime's blocks at
the 15 values after the largest; `sr` for a duration (`comb.rev~ 2000`: `arg0 heap arg0 * 768 + 80 sr`). pdlang reads
it at the box's largest float from that atom on (`mov.avg~ 10 5000` takes its last float as the size) and counts it in
the box's heap; the C externals library build (the `-extlib` rows), whose `malloc` is the runtime's, ran out of heap
without it. For a size the C caps (`allpass.filt~`'s 64 sections) the line holds the largest heap measured `upto` the
largest value, `arg0 upto 100000 heap const 10288`, and pdlang refuses a larger atom by name
(`pel_hf_refused_filt`). The rows `pel_hf_avg5000` and `pel_hf_comb2000` (tests/lib) build such boxes exactly, their
library rows too.

A heap that grows with the sample rate with no creation atom (`comb.rev~`: 768,080 bytes at 48 kHz, 1,536,080 at 96
kHz, its default buffer `ms * sr / 1000` samples) is measured at 48, 96 and 192 kHz: the descriptor's `heap_sr` line
(descriptor format 4), `heap_sr 768000`, is the least step per 48 kHz above 48 kHz that covers each rate's heap, and
pdlang adds `ceil(heap_sr * (R - 48000) / 48000)` to `heap_ctor` at a `--max-sample-rate` R above 48 kHz; a heap
that grows by more than one step per 48 kHz is refused by name. The library build ran out of heap at 96 kHz without
it. The rows `pel_hs_comb` and `pel_hs_fbdel` (tests/lib) build such boxes exactly, their library rows too; the suite
renders at 48 kHz, and run with `SR=96000` the same rows pass.

A manifest vector may hold symbol atoms (`pluck~ -in`, `lb -init 2`, `initmess -2.5 foo`): pdlang's generator gives a
symbol position no `argI` rule. `pluck~ -in`'s fifth inlet is a row of its descriptor's `variadic` table other than its
`inlets` / `outlets` lines, which pdlang does not lower (`pel_s_pluck_refused_in`); `lb` / `loadbanger`, whose outlets
follow argument 0's value, are lowered by the desugaring, not by their table. docs/INVENTORY.md ("The tests") lists
those vectors and the ones left out (`initmess`'s messages whose first atom is a symbol, `order 3`), with the reasons.

`adsr~`, `asr~` and `susloop~` send their status (1 when the attack starts, 0 when the release ends) out of a float
outlet from their perform routine, which Pd runs inside the tick's DSP. pdlang runs such a class's perform with its
outlet's downstream and delivers each message at once, at the tick end; that downstream must be boxes no signal
computation of the tick reads (control boxes, a print, a delay), and a message reaching another box (an `osc~`) is
refused naming it (`pel_pf_refused_osc`). Their rows are their own, not `scripts/gen_probes.py`'s (`OWN_ROWS` in
`census/inventory.py`): a gate through attack, sustain and release, a retrigger and a gate 0 while idle, by a signal
(`pel_pf_adsr_sig`, `pel_pf_asr`, `pel_pf_susloop`) and by floats into the main inlet (`pel_pf_adsr_ctl`).

`xgate~` and `xselect~` send a status list from their perform routine, `<channel> 0` when a channel's fade-out ends;
the generator measures its length from the perform routine (`c:list2`, pdlang's docs/DESIGN-externals.md 2.7). Their
creation argument 0 is their channel count (`letvalues arg0=<2`, and a `letshapes` row for each count up to 8).
Their rows are their own (`OWN_ROWS`): floats open and close a channel with a fade time from the box and from a
`time` message, the status lists printed, on one channel (`pel_xg_gate`, `pel_xs_sel`) and on two, the last
channel's signal read (`pel_ys_xgate_2`, `pel_ys_xselect_2`).

`ramp~` and `envgen~` have a clock beside a signal outlet and a message outlet: `ramp~`'s perform routine sets its clock
with delay 0 at each wrap, clip or reset, and the clock bangs the message outlet; `envgen~`'s sets it when the last
segment ends, and the clock sends the status 0. Pd fires such a clock at the start of the next tick, before its DSP;
pdlang queues the clock's firing there too, and the clock's messages run its outlet's downstream. Every message into
the main inlet is a method call (`ramp~`'s float sets the phase, its bang restarts it; `envgen~`'s list sets the
envelope, its float starts the attack). Their rows are their own (`OWN_ROWS`): `ramp~` in its three modes, the
messages into its main inlet (`bang`, a float, `set`, `mode`, `stop`, `start`, `reset`) and signals into its trigger,
increment and minimum with a float into its maximum (`pel_rmp_loop`, `pel_rmp_clip`, `pel_rmp_reset`, `pel_rmp_sig`);
`envgen~` with a list envelope, gates by floats and by a signal, `attack`, `retrigger`, a signal retrigger, `pause`
and `resume` (`pel_egn_list`, `pel_egn_retrig`, `pel_egn_pf`, `pel_egn_sig`), its status sent from a method, from its
perform routine (a signal gate rising while idle) and from its clock. `envgen~`'s sustain point (`-suspoint N`,
`suspoint N`) is refused by name: with one set, each attack takes a block of the heap for the release segments
(`getbytes` in `envgen_attack`) and never frees it, so Pd's heap grows at every attack while pdlang's, sized for the
constructor, cannot serve it. The manifest's two `leak` lines have the generator measure that block per attack with
the flag and with the message, and write them as the descriptor's `leaks` line (format 7: `-suspoint attack ;
suspoint attack`); pdlang refuses a box with `-suspoint` other than 0 among its creation arguments and a `suspoint`
message into it (`pel_egs_flag`, `pel_egs_flagm`, `pel_egs_msg`, refused in both pd modes). Built without that line,
the first attack's dropped call (the object is 24,872 bytes, past the runtime's 256-byte record, so it is not undone)
leaves the instance inert with one post, `envgen~ heap full (32 bytes requested), message dropped (not undone: the
object passes 256 bytes); the instance is inert from now on`: its output stays 0, where Pd's releases.

`closebang` bangs when Pd calls its `loadbang` method with `LB_CLOSE`, which Pd does for a box of a sub-patch or an
abstraction when the patch closes, never on the top level. Its descriptor's `close_sends` line records that call (pdlang's
generator measures it); pdlang builds no close-time call, so a `closebang` builds on the top level (`pel_cb_bare`,
`pel_cb_else`) and is refused by name in a sub-patch (`pel_cb_sub`) or an abstraction (`pel_cb_abs`).

`xmod~` reads buffer.c's sine table, which its own setup never makes: `init_sine_table` makes it in the setups of `fm~`,
`sine~`, `pm~` and others, and in Pd one of them loaded makes it for every class of the library. The manifest's `needs
xmod~ init_sine_table` line has the generator make the table before `xmod~`'s setup and write the descriptor's `needs`
line (format 8): the function and the 27 classes of the manifest whose code calls it. pdlang builds `xmod~` beside a box
of one of them (`pel_xm_fm`, `pel_xm_args`, exact in both pd modes) and refuses by name a patch with none
(`pel_xm_refused_alone`), where Pd's `xmod~` reads a null table and crashes. Its `-pm` flag before its floats is refused
by name (`pel_xm_refused_pm`): the floats it gives its signal inlets were measured without the flag. An `xmod~ 220 0.3
330 0.2` whose main inlet nothing reaches is not exact: Pd's output is a 220 Hz sine, pdlang's a 0.2 Hz one (its first
sample sin(2 pi 0.2 / 48000), the float the constructor gives its last signal inlet), not yet explained; the rows drive
that inlet with a signal (`pel_xm_args`).

## The inventory

`census/inventory.tsv` lists every class ELSE's C makes at the manifest's commit: each `class_new` with a name and each
second name made by `class_addcreator`, found in the top-level sources of `Source/Audio`, `Source/Control`,
`Source/Extra/Aliases` and `Source/Shared` and the main files of the four sub-projects (`circuit~`, `plaits~`, `sfont~`,
`sfz~`). Its columns are the class, its upstream source, its setup function, its role (`class`, `alias of <class>`, or
`internal`: a proxy or helper class with no box of its own) and its outcome with the reason. Every box class with a
top-level source is run through pdlang's descriptor generator; those it describes are this repository's manifest. To
take the inventory again (after a new ELSE commit, or a pdlang whose runtime hosts more), with `E` a pd-else checkout at
the manifest's commit:

```sh
python3 -I census/inventory.py probe --else "$E" --out "$SCRATCH_DIR/probe"     # every box class, its source copied
cp Makefile "$SCRATCH_DIR/probe/"
ci/container.sh run sh -c 'make -C "$SCRATCH_DIR/probe" descriptors PDLANG="$PWD" O="$SCRATCH_DIR/probe-o"'  # from pdlang; exits 1 at a refusal
python3 -I census/inventory.py inputs --else "$E" --log "$SCRATCH_DIR/probe-o/descriptors.log" > census/inventory-inputs.tsv
python3 -I census/inventory.py table > census/inventory.tsv
python3 -I census/inventory.py doc > docs/INVENTORY.md
python3 -I census/inventory.py table --check && python3 -I census/inventory.py doc --check
```

`census/inventory-inputs.tsv` holds all that `table` reads of the checkout and the log: a `class` line per class (its
upstream source, its path in this tree or `-`, its setup function, its role), a `refused` line per class the generator
refused (its reason without the run's paths) and a `wrote` line per class it described. A class the probe run describes
that the manifest lacks gets the outcome `not tried` with that reason in the table: add its row (and its source,
`PROVENANCE` line and descriptor) to describe it, or list it in `census/inventory.py` `REFUSED_HERE` with the reason
pdlang does not build that descriptor (its outcome `refused`). `table --check` fails when `census/inventory.tsv` is not what `table`
writes (a hand-edited row, or a manifest or `LOWERED` change without the table), naming each differing line; `doc
--check` fails when `docs/INVENTORY.md` is not the table's or a described class lacks its manifest row or descriptor.
`make check` runs both (`check-inventory`), so a change to the inputs, the table, the manifest or the rows is committed
with the table `table` and the page `doc` write.

## Copying this repository for another library

pdlang-cyclone's README ("Copying this repository for another library") has the steps this repository followed.

---

Written by [ten thousand monkeys](https://tenkm.org).
