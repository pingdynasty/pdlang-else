# pdlang-else

The [ELSE](https://github.com/porres/pd-else) externals of Pure Data packaged for [pdlang](../pdlang), the
compiler of Pd patches to native, wasm32 and Cortex-M code: the C sources of the classes pdlang's shim can host
(vendored verbatim from pd-else at ea4610c), the descriptor of each class that pdlang reads at compile time, a
Makefile that regenerates the descriptors and builds the library for each target, and the inventory of every class
ELSE compiles, with what became of it here.

A patch that uses a class of this library is compiled with `--ext-path` pointing at `descriptors/`, and the object
pdlang writes is linked with this library and pdlang's shim library.

## Layout

| Path | What it is |
|---|---|
| `manifest.txt` | The library manifest: one row per described class (setup function, source, upstream path, licence, kind, heap cap, the creation-argument vectors the generator probes) and the library-wide values (include directory, the library's name). Everything specific to this library is here and in this README. |
| `src/` | The vendored C, laid out as ELSE's `Source/`: `src/audio/` (`Source/Audio`), `src/control/` (`Source/Control`), `src/aliases/` (`Source/Extra/Aliases`), `src/shared/` (the `Source/Shared` headers the sources include). Verbatim copies; never edit them. |
| `descriptors/` | `<class>.desc` for each class of the manifest: what pdlang knows of a class (its lets, methods, sizes, heap). Written by `make descriptors`, committed. |
| `PROVENANCE`, `licenses/` | One line per vendored file (path, upstream path, commit, sha256, licence), and ELSE's licence. |
| `census/inventory.py`, `census/inventory.tsv`, `docs/INVENTORY.md` | The inventory: one row per class ELSE's C makes (its source, setup function, role, and its outcome: described, refused with the generator's reason, lowered by pdlang itself, or not tried and why), and its summary. "The inventory" below. |
| `tests/signal/`, `tests/pd/<row>/`, `tests/lib/` | The test patches: one per class pdlang builds (`pel_s_<name>.pd` for a class with a signal let, `pel_c_<name>/pel_c_<name>.pd` for one without, written by `scripts/gen_probes.py`), and the patch the suite also links with the library alone (`tests/lib/pel_l_dcblock_phasor.pd`). "The tests" below. |
| `tests/suite/` | Those patches as the `else` family of pdlang's compliance suite (`cases/else.mk`, `patches/else/` links to them, `deviations.tsv`), written by `scripts/gen_suite.py`; `make suite` runs them. |
| `tests/arm-pools-known.txt` | The pools of pdlang's arm shim the classes are known to outgrow, with their measured use and why (read by pdlang's `externals/ext_pool_check.sh --known`). |
| `Makefile`, `scripts/check-provenance.sh` | The targets below, copied unchanged from the pdlang-cyclone repository; `scripts/check-provenance.sh` is `make check-provenance`. |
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

Build the library and pdlang's shim for your target, compile the patch with this repository's descriptors, and link
(here natively; `TARGET=wasm32` and `TARGET=arm` build the other two with the flags pdlang's `externals/build.sh` uses
for them):

```sh
make lib TARGET=native PDLANG=/path/to/pdlang O=/tmp/else         # /tmp/else/lib/native/libpdlang_else.a
sh /path/to/pdlang/externals/build.sh native /tmp/shim --shim-only   # /tmp/shim/libpdlang_shim.a
pdlang -c --ext-path=descriptors my_patch.pd -o my_patch.o
cc -o host host.c my_patch.o /tmp/else/lib/native/libpdlang_else.a /tmp/shim/libpdlang_shim.a -lm
```

The library goes before the shim library: its classes call the shim's functions. pdlang's `docs/USER-GUIDE.md`
("C externals") describes the host side, and `-emit-header` names the setup symbols the object needs.

The manifest's kind column says what the tests show of each class (pdlang's `docs/DESIGN-externals.md` 2.10): `signal`
(a unit of pdlang's signal seam: a class with a signal let), `mixed` (one of those with a clock or with only message
outlets: `peak~`, `rms~`, `vu~`), `control` (no signal let: a call target of pdlang's run-time queue) for a class whose
row of `tests/` is exact against vanilla Pd running the class's C, and `described` for the others: pdlang has the
descriptor, and the class either does not build or its row is held out ("The tests"). pdlang derives the kind from the
descriptor itself; the generator does not read the column. pdlang embeds no ELSE class except `knob`, which it lowers itself as a
GUI value box (pdlang's `docs/VANILLA-SCOPE.md`); without `--ext-path` another ELSE box is an unknown class.

## Make targets

Run them inside pdlang's CI image (`ci/container.sh run ...` from a pdlang checkout, which mounts that checkout and its
scratch), with `PDLANG` the pdlang checkout whose tools they use (the descriptor generator `harness/ext_descgen.py`, the
shim and `m_pd.h`, `externals/build.sh`) and `O` a directory they may write. They write nothing else, so this repository
may be mounted read-only:

| Target | What it does |
|---|---|
| `make descriptors` | Regenerates the descriptor of every manifest class into `$(O)/descriptors` (`ext_descgen.py --manifest`, the bring-your-own path of pdlang's generator). |
| `make check-descriptors` | The same, then `descriptors/` against it byte for byte. |
| `make check-lets` | Creates each class in the image's libpd and compares its inlets and outlets with its descriptor's (`ext_descgen.py --check --manifest`). |
| `make lib TARGET=native\|wasm32\|arm` | `$(O)/lib/$(TARGET)/libpdlang_else.a`: every manifest class, no shim (`externals/build.sh --classes`); `$(O)/lib/$(TARGET)/classes.txt` has one `ok` or `fail` line per class. |
| `make check-provenance` | Every file of `src/` and `licenses/` has its `PROVENANCE` line, sha256 and licence. Needs no `PDLANG`. |
| `make check-suite` | `tests/suite/` is what `scripts/gen_suite.py` writes, every class of kind `signal`, `mixed` or `control` is created by a row, and the script's self-test of that rule. Needs no `PDLANG`. |
| `make check` | All of the above, `lib` for the three targets; prints `check: PASS`. |
| `make suite BIN=<pdlang compiler> [GOLDEN_CACHE=<dir>] [ROWS=<patterns>] [-j N]` | The rows of `tests/suite/` through pdlang's compliance suite (pdlang's `tests/README.md`, "Running another repository's rows"): each row's `-libpd` and `-pdlang` build `exact` and `trace` against the golden vanilla Pd renders with the classes' C linked (`golden/libpd-c/`), and the `tests/lib` row's `-extlib` rows (native, wasm32 bit for bit, thumbv7em link). |

The Makefile's `check-census` and `check-classes` (the census of pdlang-cyclone's classes through pdlang's shim) read
scripts this repository does not have (`census/ext_census.py`, `census/test_classes.py`); `make check` runs each only
where its script is, so here it runs neither.

The container does not mount this repository: run the targets on a copy of it under `$SCRATCH_DIR`, from a pdlang
checkout with `SCRATCH_DIR` set:

```sh
cp -r ../pdlang-else "$SCRATCH_DIR/else" && ci/container.sh run sh -c \
  'make -C "$SCRATCH_DIR/else" check-descriptors check-lets PDLANG="$PWD" O="$SCRATCH_DIR/else-o"'
```

To change a descriptor, edit the manifest (or update a source with its `PROVENANCE` line), run `make descriptors`,
read the difference, and copy `$(O)/descriptors/*.desc` over `descriptors/`.

## The tests

`scripts/gen_probes.py OUT` writes one patch per class from its descriptor's lets (its docstring has the forms): a
class with a signal let gets `osc~` sources into its signal inlets, its signal outlets into the `dac~` and its message
outlets into `print`s (`tests/signal/pel_s_<name>.pd`); a class with none gets a counter stepped by a `metro` into its
left inlet (the metro's bangs for a class no float reaches), a loadbang'd float into each other float inlet and its
outlets into `print`s (`tests/pd/pel_c_<name>/pel_c_<name>.pd`). Copy its output over `tests/`, then run
`scripts/gen_suite.py`, which writes `tests/suite/` from `tests/` (its docstring has the row forms):

```sh
python3 scripts/gen_probes.py "$SCRATCH_DIR/gp" && cp -r "$SCRATCH_DIR/gp/tests/signal" "$SCRATCH_DIR/gp/tests/pd" tests/
python3 -I scripts/gen_suite.py
ci/container.sh run sh -c 'make -C "$SCRATCH_DIR/else" suite PDLANG="$PWD" BIN=<pdlang> O="$SCRATCH_DIR/else-o" -j4'
```

Of the 117 described classes, 105 have a row and 97 of those rows are exact (audio and trace, both pd modes) against
vanilla Pd running the class's C: those 97 classes have the kind `signal`, `mixed` or `control`. Eight rows are held
out of the family (`scripts/gen_suite.py` `HELD_OUT`, named in `tests/suite/cases/else.mk`), their classes `described`:

| Class | Why its row is held out |
|---|---|
| `freq.shift~`, `mtx.mc~`, `timed.gate~`, `trig.delay~`, `trig.delay2~` | pdlang's `tests/tools/render.sh` links an external's C for an undefined `<class>_setup` only, not Pd's `setup_<class>` form of a dotted class name (`setup_freq0x2eshift_tilde`): the row does not link. With that form linked each is exact (`trig.delay2~` less Pd's creation-time post `[trig.delay2]: is deprecated`, `TRACE_EXCEPT`). |
| `cartopol~` | pdlang lowers `cartopol~` with its own kernel (cyclone's class of that name), not ELSE's C: 11418 samples differ by up to 2.4e-7, the first at frame 8. |
| `noteinfo` | Its outlet 0 sends a list of 5 floats where the descriptor says `c:float`; pdlang's build prints nothing from it. |
| `elapsed` | Its bang method reads Pd's logical time, which pdlang's shim does not advance for a class without a clock: it prints 0 where Pd prints 25. |

The twelve classes with no row (`scripts/gen_probes.py` `NO_ROW`), with pdlang's error for the patch:

| Class | pdlang's error |
|---|---|
| `adsr~`, `asr~`, `susloop~` | the C external `<class>` sends a message from its perform routine, which is not lowered |
| `ramp~` | the C external `ramp~` has a clock and a signal outlet, which is not lowered |
| `s2f~`, `sig2float~`, `separate` | descriptor of `<class>`: key `inlets`: malformed let `c:` (expected `s`, `c` or `c:<selector>`): the class makes an inlet with `inlet_new(.., gensym("symbol"), gensym(""))` and the generator writes its empty selector |
| `robin`, `router` | a message into a C external other than a bang, a float, a list of floats or a message of one of its methods with float arguments (a symbol, `anything` or a run-time symbol: not lowered yet) is not lowered in libpd / pdlang mode: their only method for a float is `anything` |
| `factor`, `float2bits`, `symbol2any` | a connection from an outlet of a C external that does not send a float is not lowered in libpd / pdlang mode: their only outlet sends `anything` |

The rows leave unconnected what pdlang does not build: the float inlets of `lastvalue~` and `follow~` (pdlang refuses
a message into the passive float inlet of a class with a signal let: "a message edge into a signal-only object is not
supported"), the inlets of another selector (`limit~`'s `amp` and `dur`, `elapsed`'s `reset`, ...) and the outlets that
send `anything` (`delace`'s, `routeall`'s, `unmerge`'s).

The tests took 0.4 worker hours (wall time) on top of the 0.45 the library's first part took: 0.85 of the 10 the ELSE
work has.

## The inventory

`census/inventory.tsv` lists every class ELSE's C makes at the manifest's commit: each `class_new` with a name and each
second name made by `class_addcreator`, found in the top-level sources of `Source/Audio`, `Source/Control`,
`Source/Extra/Aliases` and `Source/Shared` and the main files of the four sub-projects (`circuit~`, `plaits~`, `sfont~`,
`sfz~`). Its columns are the class, its upstream source, its setup function, its role (`class`, `alias of <class>`, or
`internal`: a proxy or helper class with no box of its own) and its outcome with the reason. Every box class with a
top-level source is run through pdlang's descriptor generator; those it describes are this repository's manifest. To
take the inventory again (after a new ELSE commit, or a pdlang whose shim hosts more), with `E` a pd-else checkout at
the manifest's commit:

```sh
python3 -I census/inventory.py probe --else "$E" --out "$SCRATCH_DIR/probe"     # every box class, its source copied
cp Makefile "$SCRATCH_DIR/probe/"
ci/container.sh run sh -c 'make -C "$SCRATCH_DIR/probe" descriptors PDLANG="$PWD" O="$SCRATCH_DIR/probe-o"'  # from pdlang; exits 1 at a refusal
python3 -I census/inventory.py table --else "$E" --log "$SCRATCH_DIR/probe-o/descriptors.log" > census/inventory.tsv
python3 -I census/inventory.py doc > docs/INVENTORY.md
python3 -I census/inventory.py doc --check
```

A class the probe run describes that the manifest lacks gets the outcome `not tried` with that reason in the table: add
its row (and its source, `PROVENANCE` line and descriptor) to describe it. `doc --check` fails when `docs/INVENTORY.md`
is not the table's or a described class lacks its manifest row or descriptor.

## Copying this repository for another library

pdlang-cyclone's README ("Copying this repository for another library") has the steps this repository followed.
