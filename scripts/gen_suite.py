#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""gen_suite.py [--check | --self-test]: the repository's test patches as a family of pdlang's compliance suite
(pdlang's tests/README.md, "Running another repository's rows"), written from tests/pd/, tests/signal/, tests/lib/
and manifest.txt into tests/suite/. A row is named by its patch's file name; three kinds of patch:

- tests/pd/<row>/<row>.pd, with its host events tests/pd/<row>/<row>.events.txt when it has any, and the
  abstractions it loads beside it (every other `.pd` of the folder, whose boxes count as the row's);
- tests/signal/<row>.pd, each the classes' signal lets wired from ordinary sources into a dac~ (a patch whose name
  holds `_refused_` sends a message that is not a float into a class's inlet: a method call pdlang does not lower);
- tests/lib/<row>.pd, a patch the suite also builds linked with the classes' library alone (below).

scripts/gen_probes.py writes the tests/signal and tests/pd patches named `pel_s_*` / `pel_c_*` (one per class).

What it writes:

- tests/suite/cases/else.mk: for each row `<row>`, the rows `<row>-libpd` and `<row>-pdlang`, checks `exact` and
  `trace` against the golden of the linked-C oracle, golden/libpd-c/<row>.out: the row's `ORACLE_C.<row>` argument
  names the setup and source of each manifest class the row creates (an `#X obj` box whose class is the manifest's
  class name; and of each class of LOWERED_BY_PDLANG it creates, which pdlang lowers itself with no descriptor),
  so vanilla Pd renders the golden with the real external, and its `EXT_PATH.<row>` argument names
  descriptors/, the classes' descriptors pdlang builds it with. The family's `ORACLE_INC.else` argument is the
  manifest's include folders. A row whose classes call a function of a manifest `shared` source (one its header,
  `<stem>.h` beside it, declares: random.c's `get_seed`, buffer.c's `read_sintab`, ...) has the argument
  `ORACLE_SHARED.<row>` naming those sources, linked beside the classes in the oracle and in pdlang's build. A row
  creating a class that seeds its generator with `get_seed` and has no `seed` method (moog~) also has the argument
  `ORACLE_ONLY.<row>` naming tests/suite/clock0.c (written here, `CLOCK_SOURCE`), the oracle's alone: `get_seed`
  then reads the wall clock, `time(NULL)`, which pdlang's builds of a class read as its externals runtime's clock
  (`-Dtime=pdlang_ext_time`, reading 0) and vanilla Pd as the second the render runs in, so each render would draw
  other numbers; clock0.c's `time` reads 0 in the oracle, as the runtime's in pdlang's build (in which clock0.c would
  be a second `pdlang_ext_time`). A row that creates no manifest class has neither argument and is judged against
  libpd's own golden, golden/libpd/<row>.out. A box written with the manifest's library prefix, `else/<class>`, is the
  class `<class>`, as pdlang and Pd read it; the row's `ORACLE_C` argument then also names tests/suite/prefix.c (written
  here, `prefix_source`), whose setup gives the oracle the creators `else/<class>` of those classes. A `_refused_` row (a patch whose name holds `_refused_`, or one of REFUSED_WHERE or REFUSED_LEAK) has `EXT_PATH` only and the check `refused` with the refusal's text, no golden (that text, and a
  `trace-except` post's, quoted so neither make nor the shell expands it: `recipe_arg`). A tests/lib row has
  `EXT_LIB.<row> := 1`: its `-pdlang` row also derives `-extlib` (natively, linked with a library of its `ORACLE_C`
  classes alone; a patch object built with `-fextrt=external` also links pdlang's externals runtime,
  libpdlang_extrt.a), `-extlib-wasm32` (the same on wasm32, bit for bit the native render) and
  `-extlib-thumbv7em` (linked for the Cortex-M4, its header naming each class as loaded from --ext-path). So does a
  tests/pd row named `pel_hp_*` or `pel_hq_*` (EXT_LIB_PD): a message that resizes a class's heap, whose `malloc` and
  `realloc` are the externals runtime's only in the library build; and `pel_fb_split` / `pel_fb_route`, float2bits'
  messages under selectors of its own C (its descriptor's `outshapes` line), sent through the runtime's atom hook,
  `pdlang_ext_call_a`, which the library build links from libpdlang_extrt.a; and `pel_fac_a` / `pel_lsp_a`, factor's
  lists of each length and listspread's bangs and floats, the same hook's float shapes; and `pel_s2a_sym`,
  symbol2any's echo of the name it was given, the hook's selector looked up in the patch's symbol table; and
  `pel_brk_a`, break's parts of a message with names, each name compared by the hook; and `pel_hot_mix`, hot's
  messages with names kept in one call and sent by a later one; and `pel_rob_mix` / `pel_chg_mix`, robin's and
  changed's messages sent on whole; and `pel_del_mix` / `pel_unm_mix`, the names of a list delace deals and unmerge
  cuts in groups, and `pel_lsp_sym`, listspread's names, a symbol each; and `pel_sl_mix`, the names of a list slice
  cuts in two, and `pel_rta_mix`, routeall's messages sent on whole from the outlet its C picks. A row of
  EXT_LIB_TRACE_EXTRA (below) also has the argument `EXT_LIB_TRACE_EXTRA.<row>`, its `-extlib` row's trace judged with that post left out, and a comment saying
  why; a row of EXT_LIB_WASM32_TOL (below) has the argument `EXT_LIB_WASM32_TOL.<row>`, its `-extlib-wasm32` row's
  audio judged by pdlang's `tol` within those limits, with a comment and a `tol` deviations line saying why; a row of
  HOST_HEAP has the argument `HOST_HEAP.<row>`, the bytes of C externals heap its host gives (its
  folder's patch and events may be links to another row's, the same patch given another heap).
- tests/suite/patches/else/<row>.pd: a relative link to the row's patch, which stays where it is (and one to each
  of its abstractions, under its own name, which must be unique in the folder), and, for a
  tests/pd row with events, <row>.events, its host events (plibpd's `send <name> 0 [<value>]` lines between
  `process 512` blocks) in the suite's form (pdlang's tests/events.h): `<frame> float <name> <value>` or
  `<frame> bang <name>`, the frame 512 times the blocks before it.
- tests/suite/deviations.tsv: a `refused` line for each row of a `_refused_` patch, a `trace-except` line for each
  row of TRACE_EXCEPT (below), a `trace-extra` line for each row of TRACE_EXTRA (below), naming its reference, and a
  `trace-extra` line naming the `<row>-pdlang-extlib` row of each row of
  EXT_LIB_TRACE_EXTRA (a derived row judged below its row, which pdlang's validate step holds to its own line); every
  other check is exact. The patches of HELD_OUT have no row.

Every class the manifest gives the kind `signal`, `mixed` or `control` (a class pdlang lowers) must be created by at
least one row that is not a `_refused_` one; the script stops naming each class no row creates. `--self-test` checks
that rule without writing: leaving out the rows that are the only ones to create a class makes it name that class.

The paths in the arguments are relative to this repository's root, the run's ROOT_DIR. Run from the repository's root;
--check writes nothing and exits 1 when a file differs from what it would write (or one is missing or extra), naming
each.
"""
import os
import re
import sys

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FAMILY = "else"
SUITE = os.path.join("tests", "suite")
CASES = os.path.join(SUITE, "cases", FAMILY + ".mk")
PATCHES = os.path.join(SUITE, "patches", FAMILY)
DEVIATIONS = os.path.join(SUITE, "deviations.tsv")
PD_ROWS = os.path.join("tests", "pd")
SIGNAL_ROWS = os.path.join("tests", "signal")
LIB_ROWS = os.path.join("tests", "lib")
# the tests/pd rows that also build linked with the classes' library (the docstring)
EXT_LIB_PD = ("pel_hp_", "pel_hq_", "pel_fb_split", "pel_fb_route", "pel_fac_a", "pel_lsp_a", "pel_s2a_sym",
              "pel_brk_a", "pel_hot_mix", "pel_rob_mix", "pel_chg_mix", "pel_del_mix", "pel_unm_mix",
              "pel_lsp_sym", "pel_sl_mix", "pel_rta_mix", "p392t_rta_mix", "p392t_match_3")
DESCRIPTORS = "descriptors"
# the oracle's creators of the prefixed boxes (prefix_source), linked into the golden of each row that has one
PREFIX_C = os.path.join(SUITE, "prefix.c")
PREFIX_SETUP = "pel_prefix_setup"
# the oracle's clock of the rows whose class seeds its generator from it (generate): a `time` that reads 0, linked
# into the oracle of such a row, where it takes the place of the C library's, as pdlang's runtime's clock does in
# pdlang's build
CLOCK_C = os.path.join(SUITE, "clock0.c")
CLOCK_SOURCE = (f"/* {CLOCK_C}: written by scripts/gen_suite.py (do not edit; run the script again). The oracle's\n"
                " * clock of a row whose class seeds its generator with random.c's `get_seed` and has no `seed` method:\n"
                " * `get_seed` then reads `time(NULL)`, which pdlang's externals runtime reads as 0 and vanilla Pd as the\n"
                " * wall clock. Linked into the oracle alone (the row's ORACLE_ONLY argument), this `time` reads 0 there,\n"
                " * as the runtime's does in pdlang's build. */\n"
                "#include <time.h>\n\n"
                "time_t time(time_t *t) {\n"
                "    if (t) *t = 0;\n"
                "    return 0;\n}\n")
SEED_METHOD = 'gensym("seed")'
HOST = 512
OBJ = re.compile(r"^#X obj -?[0-9]+ -?[0-9]+ ([^ ;]+)", re.M)
# the kinds of class pdlang lowers (manifest.txt: `described` classes are described only)
LOWERED = ("signal", "mixed", "control")
# The classes pdlang lowers itself, with no descriptor (no manifest row: their C does not build against pdlang's externals runtime),
# whose C the linked-C oracle runs: class -> (setup, source). pdlang's loader replaces an `args`, `default`, `var`,
# `canvas.edit`, `sender` or unfed `receiver` box by vanilla boxes (its crates/pdlang-front/src/pdtree/elseargs.rs,
# elsedefault.rs, elsevar.rs, elsenames.rs), rewrites a `dollsym` box, and a `receiver` with a box wired into it,
# with its canvas environment, which its control layer lowers (elsedollsym.rs, elsenames.rs,
# crates/pdlang-control/src/control/dollsym.rs, elsereceiver.rs), its control layer a `format` box
# (crates/pdlang-control/src/control/elseformat.rs) and reads a `canvas.setname` box's name as a canvas's, removing
# the box (crates/pdlang-control/src/control/desugar/canvasmeth.rs), and its desugaring an `sr~`, `nyquist~`
# or `message` box, and drops a `click` box (crates/pdlang-control/src/control/desugar/extload/elseinit.rs); the golden
# is vanilla Pd running ELSE's C.
LOWERED_BY_PDLANG = {"args": ("args_setup", "src/control/args.c"),
                     "canvas.edit": ("setup_canvas0x2eedit", "src/control/canvas.edit.c"),
                     "canvas.setname": ("setup_canvas0x2esetname", "src/control/canvas.setname.c"),
                     "click": ("click_setup", "src/control/click.c"),
                     "default": ("default_setup", "src/control/default.c"),
                     "dollsym": ("dollsym_setup", "src/control/dollsym.c"),
                     "format": ("format_setup", "src/control/format.c"),
                     "message": ("message_setup", "src/control/message.c"),
                     "nyquist~": ("nyquist_tilde_setup", "src/audio/nyquist~.c"),
                     "receiver": ("receiver_setup", "src/control/receiver.c"),
                     "sender": ("sender_setup", "src/control/sender.c"),
                     "sr~": ("sr_tilde_setup", "src/audio/sr~.c"),
                     "var": ("var_setup", "src/control/var.c")}
# a `_refused_` patch's refusal: pdlang's text for a message that is not a float into a C external's inlet
REFUSED = "_refused_"
REFUSAL = "methods of C externals are not lowered yet"
# REFUSED_OWN: a `_refused_` row refused for another reason: row -> (a part of pdlang's refusal text, why).
REFUSED_OWN = {
    "pel_v_refused_selector_main": (
        "a message into a C external other than a bang, a float, a list of floats",
        "a float into `selector`'s main inlet: its only method is `anything`, which pdlang does not lower (its proxy "
        "inlets' floats are lowered: `pel_v_selector`)"),
    "pel_s_pluck_refused_in": (
        "give `pluck~ -in` the lets `in s s s s s out s` (a row of its descriptor's `variadic` table): a C external "
        "with lets other than its `inlets` / `outlets` lines",
        "pluck~'s `-in` flag (a fifth signal inlet, the noise it excites the string with): the instance's lets are a "
        "row of its descriptor's variadic table other than the descriptor's `inlets` / `outlets` lines, which pdlang "
        "does not lower"),
    "pel_sz_refused_randf_n": (
        "has the flag `-n` at creation argument 2: with it the constructor of `rand.f` makes other lets, or its outlets "
        "send other messages",
        "rand.f's `-n 3` flag: a bang then sends a list of three floats from its float outlet, which its descriptor's "
        "`flags` line measured (`-n refused`), and pdlang does not lower"),
    "pel_sz_refused_randi_n": (
        "has the flag `-n` at creation argument 2: with it the constructor of `rand.i` makes other lets, or its outlets "
        "send other messages",
        "rand.i's `-n 3` flag: a bang then sends a list of three floats from its float outlet, which its descriptor's "
        "`flags` line measured (`-n refused`), and pdlang does not lower"),
    "pel_i_refused_init_out": (
        "box inside an abstraction bangs when Pd has read the abstraction's file",
        "an `lb -init` inside an abstraction whose bang reaches its outlet into the parent and a send to receivers "
        "outside it: Pd sends LB_INIT before those connections and the later receivers exist, which pdlang does not "
        "model"),
    "pel_ic_refused_hot": (
        "its bang reaches `print` (",
        "an `lb -init` inside an abstraction whose value goes into a `[f]`'s hot inlet, which outputs it through the "
        "abstraction's outlet into the parent: Pd sends LB_INIT before that connection exists, which pdlang does not "
        "model (into the right inlet, which only stores, it is lowered: `pel_ic_f`)"),
    "pel_mf_refused_del": (
        "this C external's outlet reaches a statement enqueuing a message",
        "a `rescale` whose outlet starts a `del` beside a nameless `send` named at load by `makefilename`: the "
        "interval analysis of the names does not follow a message an external's outlet schedules, which pdlang "
        "does not lower (an outlet that only stores into a `[f]` is lowered: `pel_mf_rescale`)"),
    "pel_j_refused_sr_out": (
        "box inside an abstraction bangs when Pd has read the abstraction's file",
        "an `sr~` inside an abstraction whose output reaches its outlet into the parent: Pd sends LB_INIT, on which "
        "it outputs, before that connection exists, which pdlang does not model"),
    "pel_k_refused_msg_in": (
        "which may send something other than a bang",
        "a float into a `message`: its `anything` method replaces the stored message and sends it, which pdlang does "
        "not lower"),
    "pel_l_refused_ce_in": (
        "only for a bang into it (from",
        "a float into a `canvas.edit`: it has no float method; pdlang's lowering takes bangs only"),
    "pel_l_refused_var_noname": (
        "has no name: pdlang lowers ELSE's",
        "a `var` with no argument refers to the value named by the empty symbol, which pdlang does not model"),
    "pel_l_refused_var_sel": (
        "set 3",
        "a selector other than bang, float and list into a `var`: it has no method for it, which pdlang does not "
        "model"),
    "pel_l_refused_var_sym": (
        "symbol foo",
        "a symbol into a `var`: Pd gives it to `var_list` as a list of one symbol, which sets the first value to 0; "
        "pdlang's lowering does not model it"),
    "pel_g_refused_open": (
        "whose ids the run-time queue's interval analysis does not bound",
        "a `receiver` re-bound while the patch runs by a symbol of more than 4096 possible names (a `makefilename` "
        "of a counter): pdlang lowers a re-bind only over the names of a bounded set"),
    "pel_rs_refused_cap": (
        "is one of more than 8 `receiver` name slots linked through names",
        "nine `receiver`s re-bound to one name while the patch runs: pdlang orders a name's bindings at run time with "
        "code that grows with the square of their count, and lowers at most 8"),
    "pel_rs_refused_value": (
        "to a name that a nameless `value` takes at load",
        "a `receiver` re-bound while the patch runs to the name a nameless `value` takes at load: the value's place "
        "among the name's bindings, seen only by a read of the value, which pdlang does not model"),
    "pel_rl_refused_long": (
        "posts `[receiver]: too many name arguments`",
        "a list of three names into a `receiver`, for which ELSE posts an error (`receiver_proxy_list`): pdlang "
        "builds no patch that makes ELSE post one"),
    "pel_rl_refused_float": (
        "posts `[receiver]: can't take float as a name argument`",
        "a list of a name and a float into a `receiver`, for which ELSE posts an error (`receiver_proxy_list`): "
        "pdlang builds no patch that makes ELSE post one"),
    "pel_pf_refused_osc": (
        "sends from its perform routine reaches a box other than a print",
        "`adsr~`'s status, which it sends from its perform routine, into an `osc~`'s frequency: Pd runs that message "
        "in the middle of the tick's DSP, before or after the `osc~`'s own perform as the DSP order falls, which "
        "pdlang does not model"),
    "pel_rl_refused_empty": (
        "posts `[receiver]: invalid symbol name`",
        "a list of the empty symbol and a name into a `receiver`, for which ELSE posts an error "
        "(`receiver_proxy_list`): pdlang builds no patch that makes ELSE post one"),
    "pel_lr_refused_two": (
        "as another `receiver` of the patch does",
        "`learn` into two `receiver`s: both bind the link name, and a ping that makes the first leave learn mode "
        "unbinds it while Pd's bind list delivers to it, which is undefined; pdlang lowers one learner per patch"),
    "pel_lr_refused_knob": (
        "in a patch holding a `knob`",
        "a learning `receiver` beside an ELSE `knob`, which pings the link name when banged (`knob_ping`): pdlang's "
        "lowering of the knob does not ping"),
    "pel_lr_refused_ping": (
        "while a ping to the link name is delivered",
        "a `learn` sent from a `receiver`'s learn outlet back into it: ELSE leaves learn mode after that outlet fires, "
        "so the box would stay bound to the link name, which pdlang does not model"),
    "pel_lr_refused_relearn": (
        "does not show it out of learn mode",
        "a `learn` at each `metro` tick: a `learn` in learn mode binds the link name twice, and the next ping unbinds "
        "one binding while Pd's bind list delivers to it, which is undefined"),
    "pel_n_refused_sin1": (
        "only with nothing wired into its name inlets",
        "a symbol into a `sender`'s inlet 1 sets its first name, which pdlang's lowering of creation names does not "
        "model"),
    "pel_n_refused_sin2": (
        "gets messages into its inlet 2 from",
        "a symbol into a `sender`'s inlet 2 sets its second name, which pdlang's lowering of creation names does not "
        "model"),
    "pel_o_refused_name": (
        "which is not one plain symbol",
        "a `dollsym` realising `$5` against a canvas with no creation arguments: Pd keeps `$5`, a symbol holding a "
        "dollar that pdlang's symbols do not carry"),
    "pel_o_refused_open": (
        "(an id from an open set)",
        "a run-time symbol into a `dollsym` that each pass makes longer (a `makefilename` loop): its set of ids is "
        "open, and pdlang realises only a finite set at compile time"),
    "pel_q_refused_open": (
        "may be unbounded, NaN or past its slot's range",
        "a counter that only grows into a `format` `%d` slot: its set of floats is open, and pdlang formats only a "
        "finite set at compile time"),
    "pel_q_refused_float": (
        "or float slot (`%f %e %g`)",
        "a run-time float into a `format` `%.2f` slot: pdlang formats a run-time float only into an integer slot"),
    "pel_q_refused_sym": (
        "number slot (it posts",
        "a symbol into a `format` `%d` slot: ELSE posts \"[format]: can't convert symbol\" and outputs nothing"),
    "pel_q_refused_type": (
        "slot of `%c`, `%a` / `%A` or an `L` modifier",
        "a `format` `%c` slot: pdlang does not format a character slot"),
    "pel_t_refused_obj": (
        "`obj` from `msg` (",
        "an `obj` sent to a `canvas.setname` name: dynamic patching, which changes the canvas pdlang has built"),
    "pel_t_refused_connect": (
        "`connect` sent to the canvas name `pelt-c` (an editing method",
        "a `connect` sent to a `canvas.setname` name: dynamic patching, which changes the canvas pdlang has built"),
    "pel_t_refused_clear": (
        "`clear` from `msg` (",
        "a `clear` sent to a `canvas.setname` name: it deletes the canvas's boxes, dynamic patching"),
    "pel_t_refused_nomethod": (
        "Pd posts `canvas: no method for 'vis_size'`",
        "a selector the canvas has no method for, sent to a `canvas.setname` name: Pd posts an error"),
    "pel_t_refused_wired": (
        "its `name`, `depth` and `mode` methods re-bind the canvas name while the patch runs",
        "a `depth` into a `canvas.setname`: it re-binds the name to another canvas while the patch runs, which "
        "pdlang does not model"),
    "pel_w_ffdelay_refused_args": (
        "`ffdelay~ 10 20` has 2 float creation arguments: Pd's `dsp` makes the output of `ffdelay~` multichannel",
        "an `ffdelay~` of two delay times with no signal into its right inlet: Pd's output has one channel per time, "
        "and pdlang's signals have one (the descriptor's `multiout` line)"),
    "pel_w_ffdelay_refused_time": (
        "a `time` message of 2 atoms into `ffdelay~ 10`: Pd's `dsp` makes the output of `ffdelay~` multichannel",
        "a loadbang'd `time 10 20` into an `ffdelay~` with no signal into its right inlet: Pd's output then has two "
        "channels, and pdlang's signals have one (the descriptor's `multiout` line)"),
    "pel_w_ffdelay_refused_rtime": (
        "a `time` message of 2 atoms into `ffdelay~ 10`: Pd's `dsp` makes the output of `ffdelay~` multichannel",
        "a run-time `time $1 5` from the metro's counter into an `ffdelay~` with no signal into its right inlet: Pd's "
        "output then has two channels, and pdlang's signals have one (the descriptor's `multiout` line)"),
    "pel_w_saw_refused_list": (
        "a `list` message of 2 atoms into `saw~`: Pd's `dsp` makes the output of `saw~` multichannel",
        "a loadbang'd list of two frequencies into a `saw~` with no signal into its left inlet: Pd's output then has "
        "one channel per frequency, as for every oscillator and noise whose `list` sets its frequencies, and pdlang's "
        "signals have one (the descriptor's `multiout` line)"),
    "pel_w_bandpass_refused_freq": (
        "a `freq` message of 2 atoms into `bandpass~ 1000 1`: Pd's `dsp` makes the output of `bandpass~` multichannel",
        "a loadbang'd `freq 1000 2000` into a `bandpass~`: Pd's output then has two channels, as for every filter whose "
        "`freq`, `reson`, `slope` or `db` list sets a coefficient per channel, and pdlang's signals have one (the "
        "descriptor's `multiout` line)"),
    "pel_w_get_refused_args": (
        "`get~ 1 2` has 2 float creation arguments: Pd's `dsp` makes the output of `get~` multichannel",
        "a `get~` of two channel numbers: Pd's output has one channel per number, and pdlang's signals have one (the "
        "descriptor's `multiout` line)"),
    "pel_w_tempo_refused_tempo": (
        "a `tempo` message of 2 atoms into `tempo~`: Pd's `dsp` makes the output of `tempo~` multichannel",
        "a loadbang'd `tempo 1200 2400` into a `tempo~`: Pd's output then has one channel per tempo, and pdlang's "
        "signals have one (the descriptor's `multiout` line)"),
    "pel_w_formant_refused_cf": (
        "a `cf` message of 2 atoms into `formant~ 220`: Pd's `dsp` makes the output of `formant~` multichannel",
        "a loadbang'd `cf 500 1000` into a `formant~`: Pd's output then has one channel per centre frequency, and "
        "pdlang's signals have one (the descriptor's `multiout` line)"),
    "pel_w_paf_refused_cf": (
        "a `cf` message of 2 atoms into `paf~ 220`: Pd's `dsp` makes the output of `paf~` multichannel",
        "a loadbang'd `cf 500 1000` into a `paf~`: Pd's output then has one channel per centre frequency, and pdlang's "
        "signals have one (the descriptor's `multiout` line)"),
    "pel_x_white_refused_ch": (
        "a `ch` message of first atom 2 into `white~`: Pd's `dsp` makes the output of `white~` multichannel after one "
        "whose first atom is above 1",
        "a loadbang'd `ch 2` into a `white~`: Pd's output then has two channels, as for every noise whose `ch` sets its "
        "channel count, and pdlang's signals have one (the descriptor's `multiout` line, its `v:ch` entry)"),
    "pel_x_white_refused_rtch": (
        "a `ch` message whose first atom is a run-time value pdlang does not bound into `white~`",
        "a run-time `ch $1` from the metro's counter into a `white~`: Pd's output has as many channels as the value, and "
        "pdlang does not bound a run-time value (the descriptor's `multiout` line, its `v:ch` entry)"),
    "pel_x_group_refused_n": (
        "a `n` message of first atom 2 into `group~`: Pd's `dsp` makes the output of `group~` multichannel after one "
        "whose first atom is above 1",
        "a loadbang'd `n 2` into a `group~`: Pd's output then has two channels, as for `xgate.mc~` and `xselect.mc~`, "
        "and pdlang's signals have one (the descriptor's `multiout` line, its `v:n` entry)"),
    "pel_x_mtx_refused_outs": (
        "a `outs` message of first atom 2 into `mtx.mc~`: Pd's `dsp` makes the output of `mtx.mc~` multichannel after "
        "one whose first atom is above 1",
        "a loadbang'd `outs 2` into an `mtx.mc~`: Pd's output then has two channels, and pdlang's signals have one (the "
        "descriptor's `multiout` line, its `v:outs` entry)"),
    "pel_x_repeat_refused_arg": (
        "`repeat~ 4` has creation argument 0 of 4: Pd's `dsp` makes the output of `repeat~` multichannel for a value "
        "above 1",
        "a `repeat~ 4`: Pd's output has four copies of its input's channel, as `group~ 2` and `xgate.mc~ 2` have two "
        "channels, and pdlang's signals have one (the descriptor's `multiout` line, its `arg0` entry)"),
    "pel_x_repeat_refused_float": (
        "the float method of a C external is not lowered yet",
        "a loadbang'd float 2 into a `repeat~`: its float method sets the copies Pd's output has (the descriptor's "
        "`multiout` line, its `v:float` entry), and pdlang does not lower the float method of a C external's main "
        "signal inlet"),
    "pel_x_xselect_refused_n": (
        "`xselect.mc~ -n 2` has the flag `-n` with 2 after it at creation argument 0: it sets what a `n` message does, "
        "and Pd's `dsp` makes the output of `xselect.mc~` multichannel after one whose first atom is above 1",
        "an `xselect.mc~ -n 2`: its `-n` flag sets the channels of Pd's output as its `n` method does, and pdlang's "
        "signals have one (the descriptor's `multiout` line, its `v:n` entry, which refuses the flag's value as the "
        "method's)"),
    "pel_hf_refused_filt": (
        "creation argument 0 (200000) sizes the heap of `allpass.filt~`, which its descriptor's `heap_args` line "
        "measured from 0 to 100000",
        "an `allpass.filt~ 200000`: its order sizes the heap, capped at 64 sections in the C, which no one rule over "
        "the atom follows, so its descriptor holds the largest heap measured up to an order of 100,000 (its "
        "`heap_args` entry's `upto`) and pdlang refuses a larger one by name"),
    "pel_tb_refused_noname": (
        "which no table of the patch is",
        "a `tabreader~` naming a table the patch has none of: Pd reads it from a table found by name at run time, "
        "and pdlang reads only a table of the patch it names at creation (the descriptor's `tables` line)"),
    "pel_tb_refused_written": (
        "writes at run time: it writes the table",
        "a `tabreader~` over a table a `tabwrite` writes: pdlang hands the C a copy of the table's saved contents, "
        "which a write at run time does not reach"),
    "pel_tb_refused_set": (
        "a `set` message into `tabreader~` names its table at run time",
        "a `set` message into a `tabreader~`: it names another table at run time, and pdlang binds the table the "
        "class names at creation"),
    "pel_tb_refused_channel": (
        "a `channel` message into `tabreader` names its table at run time",
        "a `channel` message into a `tabreader`: it picks the table of another channel at run time, and pdlang binds "
        "the table the class names at creation"),
    "pel_cf_refused_set": (
        "a `set` message into `conv.filt~` names its table at run time",
        "a `set` message into a `conv.filt~`: it names another table at run time, and pdlang binds the table the "
        "class names at creation"),
    "pel_shp_refused_set": (
        "a `set` message into `shaper~` names its table at run time",
        "a `set` message into a `shaper~`: it names another table at run time, and pdlang binds the table the "
        "class names at creation"),
    "pel_wt_refused_table": (
        "a `table` message into `wavetable~` names its table at run time",
        "a `table` message into a `wavetable~`: it names another table at run time, and pdlang binds the table the "
        "class names at creation"),
    "pel_wt_refused_mc": (
        "has the flag `-mc` with 2 floats after it at creation argument 1: Pd's `dsp` makes the output of "
        "`wavetable~` multichannel",
        "a `wavetable~` of two `-mc` frequencies with no signal into its left inlet: Pd's output has one channel per "
        "frequency, and pdlang's signals have one (the descriptor's `multiout` line)"),
    "pel_w2d_refused_table": (
        "a `table` message into `wt2d~` names its table at run time",
        "a `table` message into a `wt2d~`: it names another table at run time, and pdlang binds the table the "
        "class names at creation"),
    "pel_w2d_refused_mc": (
        "has the flag `-mc` with 2 floats after it at creation argument 1: Pd's `dsp` makes the output of "
        "`wt2d~` multichannel",
        "a `wt2d~` of two `-mc` frequencies with no signal into its left inlet: Pd's output has one channel per "
        "frequency, and pdlang's signals have one (the descriptor's `multiout` line)"),
    "pel_w2d_refused_n": (
        "a `n` message into `wt2d~` calls a C function that reads two floats",
        "an `n 2 2` message into a `wt2d~`: its C function `wt2d_slices` reads two floats, the class registers `n` "
        "with one, so Pd calls it with one and the rows it sets are read from an argument Pd never passes"),
    "pel_cb_refused_in": (
        "a connection into inlet 0 of `closebang`, a C external with no inlet",
        "a `loadbang` wired into a `closebang`: the class has no inlet (CLASS_NOINLET), so Pd's `canvas_connect` "
        "fails (\"connection failed\") and loads the patch without the connection, which pdlang refuses"),
    "pel_cb_sub": (
        "`closebang` in a sub-patch or an abstraction: Pd calls the `loadbang` method of the C external with "
        "`LB_CLOSE` when the patch closes, and pdlang builds no close-time call",
        "a `closebang` in a `[pd sub]` (beside two on the top level, which Pd never calls): Pd calls its `loadbang` "
        "method with LB_CLOSE when the sub-patch is deleted as the patch closes, and it bangs; pdlang builds no "
        "close-time call (the descriptor's `close_sends` line)"),
    "pel_cb_abs": (
        "`closebang` in a sub-patch or an abstraction: Pd calls the `loadbang` method of the C external with "
        "`LB_CLOSE` when the patch closes, and pdlang builds no close-time call",
        "a `closebang` in an abstraction: Pd calls its `loadbang` method with LB_CLOSE when the instance is deleted "
        "as the patch closes, and it bangs; pdlang builds no close-time call (the descriptor's `close_sends` line)"),
    "pel_egs_flag": (
        "has the flag `-suspoint` with 2 after it at creation argument 0: a value other than 0 turns on a heap leak "
        "of `envgen~`, where each `attack` keeps a block the C external never frees",
        "an `envgen~ -suspoint 2` gated by a `sig~`: with a sustain point each attack copies the release segments to "
        "a block envgen~ never frees (the descriptor's `leaks` line), which no fixed heap serves"),
    "pel_egs_flagm": (
        "has the flag `-suspoint` with 2 after it at creation argument 0: a value other than 0 turns on a heap leak "
        "of `envgen~`, where each `attack` keeps a block the C external never frees",
        "an `envgen~ -suspoint 2` gated by `1` / `0` messages: with a sustain point each attack copies the release "
        "segments to a block envgen~ never frees (the descriptor's `leaks` line), which no fixed heap serves"),
    "pel_egs_msg": (
        "a `suspoint` message into `envgen~` turns on a heap leak, where each `attack` keeps a block the C external "
        "never frees",
        "a `suspoint 2` message into an `envgen~`: with a sustain point each attack copies the release segments to a "
        "block envgen~ never frees (the descriptor's `leaks` line), which no fixed heap serves"),
    "pel_xm_refused_alone": (
        "`xmod~` reads the table `init_sine_table` makes (its descriptor's `needs` line), which its own code never "
        "makes, and no box of the patch is of one of the 27 classes that make it",
        "an `xmod~` with no box of a class that makes the sine table it reads (its descriptor's `needs` line): in Pd "
        "the table is made by the setup of `fm~`, `sine~` and the others, and alone the class reads a null table and "
        "crashes"),
    "pel_xm_refused_pm": (
        "has the symbol `-pm` at creation argument 0: its descriptor's `inlet_scalars` entry of inlet 1 (`arg1`) reads "
        "a creation argument at or after it as a float, measured with float arguments only",
        "an `xmod~ -pm 220 0.3 330 0.2`: the flag shifts the floats the constructor gives its signal inlets, which "
        "the generator measured with float arguments only (`xmod~ 220 0.3 330 0.2` builds)"),
    "pel_fdn_refused_bare": (
        "`fdn.rev~`: its descriptor's `heap_pow2` line gives 33583216 bytes of heap, past the 8388608 the externals "
        "runtime measured the line in",
        "a bare `fdn.rev~`: its constructor mallocs 2^23 floats (`-size 23` by default) and five blocks of its 1024 "
        "delay lines, 32 MiB, past the externals runtime's 8 MiB heap (the descriptor's `heap_pow2` line)"),
    "pel_fdn_refused_21": (
        "`fdn.rev~ -size 21`: its descriptor's `heap_pow2` line gives 8417392 bytes of heap, past the 8388608 the "
        "externals runtime measured the line in",
        "an `fdn.rev~ -size 21`: a buffer of 2^21 floats beside its delay lines' blocks, past the externals runtime's "
        "8 MiB heap (the descriptor's `heap_pow2` line); `-size 20` builds"),
    "pel_fdn_refused_exp": (
        "has the flag `-exp` at creation argument 2: with it the constructor of `fdn.rev~` never returns",
        "an `fdn.rev~ -size 16 -exp`: ELSE's constructor reads the flag `-exp` without moving past it, so its loop "
        "over the creation atoms never ends, in Pd as in the externals runtime (the descriptor's `flags` line); the "
        "`exp` message sets the mode"),
    "pel_s2a_refused_space": (
        "a C external that makes a symbol at run time and sends it out of an outlet",
        "`symbol foo\\ 1` into a `symbol2any`: it splits the name at its space and sends `foo 1`, a name its C makes, "
        "which pdlang's symbol table does not hold (it sends on only a plain name it was given, its descriptor's "
        "`(s)` shape)"),
    "pel_s2a_refused_kw": (
        "a C external that makes a symbol at run time and sends it out of an outlet",
        "`symbol float` into a `symbol2any`: it sends `float` on as its selector, which Pd's `pd_typedmess` takes "
        "as a float message (`float 0`), and pdlang builds only a plain name that is none of Pd's selectors"),
    "pel_s2a_refused_num": (
        "a C external that makes a symbol at run time and sends it out of an outlet",
        "`symbol inf` into a `symbol2any`: `strtod` reads the name whole, so it sends the float `inf`, a message "
        "its C makes from the name's text, and pdlang builds only a plain name `strtod` does not read"),
    "pel_brk_refused_runsym": (
        "into this object is not lowered by the run-time queue",
        "a `symbol $1` message whose `$1` a `makefilename` gives at run time, into `break`: pdlang sends on only the "
        "names a message gives as constants (the descriptor's `symatoms` and `echoparts` lines), and the queue refuses "
        "a run-time symbol into the box first"),
    "pel_rob_refused_runsym": (
        "into this object is not lowered by the run-time queue",
        "a `symbol $1` message whose `$1` a `makefilename` gives at run time, into `robin`: pdlang sends on only the "
        "names a message gives as constants (the descriptor's `symatoms` and `echoparts` lines), and the queue refuses "
        "a run-time symbol into the box first"),
    "pel_del_refused_runsym": (
        "into this object is not lowered by the run-time queue",
        "a name a `makefilename` makes at run time, into `delace`: pdlang deals only the names a message gives as "
        "constants (the descriptor's `symatoms` and `listsends` lines), and the queue refuses a run-time symbol into "
        "the box first"),
    "pel_rta_refused_runsym": (
        "into this object is not lowered by the run-time queue",
        "a name a `makefilename` makes at run time, into `routeall`: pdlang sends on only the names a message gives as "
        "constants (the descriptor's `symatoms` and `echoparts` lines), and the queue refuses a run-time symbol into "
        "the box first"),
    "pel_brk_refused_parts": (
        "for which an outlet would need more than 64 arms, is not lowered in libpd / pdlang mode",
        "a message of ten names after its selector into `break`: pdlang builds one arm of the outlet per part the "
        "message can be cut into, and refuses an outlet of more than 64 (here 66)"),
    "pel_hot_refused_made": (
        "a message into a C external that keeps it and sends it later, from a source whose messages are not all known",
        "a `tone$1` message, a name made from the number it gets, into `hot`: pdlang builds one arm of the outlet per "
        "message the box can get, and reads the numbers of a patch as run-time values, so it cannot list that name"),
}
# REFUSED_WHERE: rows of REFUSED_OWN refused for where a box stands, not for what it is sent: their names hold no
# `_refused_`, and they are `_refused_` rows in every other respect.
REFUSED_WHERE = ("pel_cb_sub", "pel_cb_abs")
# REFUSED_LEAK: rows of REFUSED_OWN refused for a box that turns on a heap leak of its class (`envgen~`'s sustain point,
# by its creation flag or a message), named for the shape: `_refused_` rows in every other respect.
REFUSED_LEAK = ("pel_egs_flag", "pel_egs_flagm", "pel_egs_msg")


def refused(row):
    """Is `row` a `_refused_` row (its name, REFUSED_WHERE or REFUSED_LEAK)?"""
    return REFUSED in row or row in REFUSED_WHERE or row in REFUSED_LEAK
# The rows of a class whose inlets and outlets a creation value sets (the descriptor's `letvalues` line) or the number
# of its creation arguments (the rows of its `variadic table`): pdlang builds the lets the descriptor gives, and Pd's box
# of that shape has others. Row -> (box, the atom and value named or None for an argument count past the table's rows,
# what Pd's box has).
LETS_REFUSED = {
    "pel_y_spread_refused_3_2": ("spread~ 3 2", (0, 3), "four inlets, three inputs and the spread"),
    "pel_y_spread_refused_2_3": ("spread~ 2 3", (1, 3), "three outlets"),
    "pel_y_mtx_refused_2": ("mtx~ 2", (0, 2), "two signal inlets"),
    "pel_y_match_refused_6": ("match~ 1 2 3 4 5 6", None, "an outlet per value and one more"),
    "pel_y_chance_t_refused_6": ("chance~ 1 2 3 4 5 6", None, "an outlet per probability and no float inlet"),
    "pel_y_routeall_refused_6": ("routeall a b c d e f", None, "an outlet per value and one more"),
    "pel_y_chance_refused_6": ("chance 1 2 3 4 5 6", None, "an outlet per probability and no float inlet"),
    "pel_y_pack2_refused_9": ("pack2 1 2 3 4 5 6 7 8 9", None, "nine inlets"),
}
REFUSED_OWN["pel_y_limit_refused_2"] = (
    "creation arguments (2) give `limit 100 1` the lets",
    "a `limit 100 1`: the value of its second creation argument sets its lets (Pd's box has two outlets, `limit 100 0` "
    "one), which a `variadic table` row, matched by the number and the kinds of the arguments, does not tell apart, so "
    "pdlang builds only the lets of the descriptor's `inlets` / `outlets` lines")
for _row, (_box, _at, _pd) in LETS_REFUSED.items():
    if _at is None:
        REFUSED_OWN[_row] = (
            f"creation arguments ({len(_box.split()) - 1}) are not covered by the descriptor of `{_box.split()[0]}`",
            f"a `{_box}`: its number of creation arguments sets its lets (Pd's box has {_pd}), and pdlang builds the "
            "rows of the descriptor's `variadic table`, which has none of so many")
    else:
        _cls = _box.split()[0]
        REFUSED_OWN[_row] = (
            f"`{_box}` has creation argument {_at[0]} of {_at[1]}: the constructor of `{_cls}` makes other lets for it",
            f"a `{_box}`: its creation argument {_at[0]} sets its lets (Pd's box has {_pd}), and pdlang builds only the "
            "lets of the descriptor's `inlets` / `outlets` lines (its `letvalues` line lists the ranges of values that "
            "give them)")
# A signal class built at the values of its descriptor's `letshapes` rows (`select~ 7`, `xfade~ 2.5`): a value above
# the grid's last integer, 8, is in no row.
REFUSED_OWN["pel_ys_select_refused_9"] = (
    "`select~ 9 9` has creation argument 0 of 9: the constructor of `select~` makes other lets for it than its "
    "`inlets` / `outlets` lines (`in s s out s`), and its descriptor's `letvalues` line (`arg0=2..<3`) lists only "
    "values from 2 to below 3 there",
    "a `select~ 9 9`: its creation argument 0 sets its signal inlets (Pd's box has nine), and pdlang builds the lets "
    "of the descriptor's `inlets` / `outlets` lines and of its `letshapes` rows, measured up to 8, the generator's "
    "last value (`select~ 1`, `select~ 3` and `select~ 7` build)")
# A control class built at the values of its descriptor's `letshapes` rows (`router 5`): a value above the grid's last
# integer, 8, is in no row.
REFUSED_OWN["pel_yl_router_refused_9"] = (
    "`router 9` has creation argument 0 of 9: the constructor of `router` makes other lets for it than its `inlets` / "
    "`outlets` lines (`in c c:float out c:list1 c:list1`), and its descriptor's `letvalues` line (`arg0=<3`) lists "
    "only values below 3 there",
    "a `router 9`: its creation argument 0 sets its outlets (Pd's box has nine), and pdlang builds the lets of the "
    "descriptor's `inlets` / `outlets` lines and of its `letshapes` rows, measured up to 8, the generator's last value "
    "(`router 3` and `router 5` build)")
# A list into a class of the descriptor's `listsends` line builds (`pel_ll_unmerge_3`, `pel_ll_sort`): its rule gives
# the lengths each outlet sends. Refused: a length set at run time, and a list into a class of no such line.
REFUSED_OWN["pel_ll_unmerge_refused_rin"] = (
    "a list of two or more floats into a C external whose outlets send lists of a length set by a message into "
    "another of its inlets",
    "a list of six floats into an `unmerge 2` whose group size inlet a counter feeds: the lengths its outlets send "
    "are known only at run time, and pdlang builds an outlet's message of a length known when it compiles the call "
    "(its creation group size builds: `pel_ll_unmerge_3_1`)")
REFUSED_OWN["pel_ll_op_refused_rin"] = (
    "a list of two or more floats into a C external whose outlets send lists of a length set by a message into "
    "another of its inlets",
    "a list of two floats into the right inlet of an `op + 10`: it becomes the right operand, whose length the lists "
    "`op` sends take when they are shorter, so those lengths are known only at run time (its creation operand "
    "builds: `pel_ll_op_3`)")
REFUSED_OWN["pel_sl_refused_rin"] = (
    "a list of two or more floats into a C external whose outlets send lists of a length set by a message into "
    "another of its inlets",
    "a list of three floats into a `slice 2` whose count inlet a float feeds: the count sets where the list is cut, "
    "so the lengths its outlets send are known only at run time (its creation count builds: `pel_sl_pos`; a float "
    "with the count fed builds: `pel_sl_rin_float`)")
REFUSED_OWN["pel_ll_loop_refused_list"] = (
    "a list of two or more floats into a C external that sends a list as long as the one it got",
    "a list of two floats into a `loop`: it counts from the first to the second, so the number of messages it sends "
    "is its values', which no rule of the descriptor's `listsends` line gives (the class has none), and pdlang lowers "
    "its list outlet of one length, here one float (the descriptor's `c:list1`)")
# TRACE_EXCEPT: row -> (the text of the Pd posts its trace check leaves out, why), for a row whose audio is exact but
# whose trace holds posts pdlang does not make; judged `exact` and `trace-except`, with a deviations line.
# HELD_OUT: row -> why, for a row that is not exact against its golden, left out of the family (named in its row
# file) until pdlang gives Pd's behaviour.
TRACE_EXCEPT = {}
# TRACE_EXTRA: row -> (the regex of the post its trace check leaves out of pdlang's lines, why, the reference), for a
# row whose audio is exact but whose trace holds a post of pdlang's own that Pd does not make (a documented
# deviation); judged `exact` and `trace-extra`, with a deviations line.
TRACE_EXTRA = {
    "pel_ll_sort_drop": (
        r"^pdlang: sort outlet 1 emitted a message of an undeclared shape, dropped$",
        "`sort`'s bang sends its last list again, three floats out of each outlet, where the queue built the bang's "
        "call with the outlets' arms of one float (the last list's length is not tracked across calls): the hook drops "
        "both messages, the first with one post; the outlets feed closed spigots, so Pd prints nothing of them either",
        "pdlang docs/DESIGN-compat.md (ext-outlet-shape)"),
}
HELD_OUT = {}
# EXT_LIB_TRACE_EXTRA: row -> (the regex of the post its `-extlib` row's trace leaves out, why), for an EXT_LIB_PD row
# whose library build drops a message its `-pdlang` row, allocating from libc, serves: pdlang's argument of that name.
EXT_LIB_TRACE_EXTRA = {
    "pel_hq_avg_size": (r"^pdlang: mov\.avg~ heap full \(32016 bytes requested\), message dropped",
                        "a run-time `size 4000` (a host event) needs 32,016 bytes past the 864 of pdlang_heap_size(), "
                        "which counts no run-time message: the library build drops it with one post and keeps its "
                        "buffer (the deviation ext-heap-cap, pdlang's docs/DESIGN-compat.md); the size arrives before "
                        "the first block, so the audio is exact"),
}
# EXT_LIB_WASM32_TOL: row -> (the `tol` limits of its `-extlib-wasm32` row's audio, why), for a tests/lib row whose
# classes call a libm or compiler-runtime function that wasi-libc and compiler-rt round otherwise than glibc and
# libgcc: pdlang's argument of that name.
EXT_LIB_WASM32_TOL = {
    "pel_l_blsaw": ("ch0:max_abs=1e-6 ch1:max_abs=1e-6",
                    "blep.h's pole table, made by bl.saw~'s constructor, calls cexpf and divides float complex numbers "
                    "(__divsc3), which wasi-libc and compiler-rt round otherwise than glibc and libgcc (15 of 1024 "
                    "cexpf values and 17 of 32 quotients differ in their last bits): the wasm32 render is at most "
                    "7.15e-07 from the native one (147 dB), within 1e-6 a sample"),
}
# HOST_HEAP: row -> the bytes of C externals heap its host gives (pdlang's HOST_HEAP argument); such a row's folder
# may link another row's patch and events (`tests/pd/pel_hq_avg_size_room/`: the patch of `pel_hq_avg_size`).
HOST_HEAP = {"pel_hq_avg_size_room": 32928}


def recipe_arg(row, text):
    """`text` (a REFUSED_OWN or TRACE_EXCEPT text of `row`) as one argument of a recipe line that neither make nor the
    shell expands: single-quoted for the shell (a `'` written `'\\''`), each `$` doubled for make. A text holding a
    newline cannot be written on one recipe line: the script stops naming the row."""
    if "\n" in text:
        sys.exit(f"gen_suite: {row}: a check's text holds a newline, which a recipe line cannot carry")
    return "'" + text.replace("'", "'\\''").replace("$", "$$") + "'"


def manifest():
    """-> ([(class, setup, source, kind)] in the file's order, [include folder], [shared source])."""
    classes, incs, shared = [], [], []
    for line in open(os.path.join(HERE, "manifest.txt")):
        if line.lstrip().startswith("#") or not line.strip():
            continue
        if "|" in line:
            f = [c.strip() for c in line.split("|")]
            classes.append((f[0], f[1], f[2], f[5]))
        elif line.split()[0] == "include":
            incs.append(line.split()[1])
        elif line.split()[0] == "shared":
            shared.append(line.split()[1])
    return classes, incs, shared


def library():
    """The manifest's `library` word: a box `<library>/<class>` is the class `<class>`."""
    for line in open(os.path.join(HERE, "manifest.txt")):
        t = line.split()
        if len(t) == 2 and t[0] == "library":
            return t[1]
    sys.exit("gen_suite: manifest.txt has no `library` line")


def boxes(text):
    """-> (the classes the patch's `#X obj` boxes create, those written `<library>/<class>`), each a set of class names
    without the prefix."""
    pre = library() + "/"
    names = OBJ.findall(text)
    return ({n[len(pre):] if n.startswith(pre) else n for n in names},
            {n[len(pre):] for n in names if n.startswith(pre)})


def prefix_source(names):
    """The C of the oracle's prefix creators: Pd registers the longer name of an external it loads from a library's
    folder (src/m_class.c:467-478 at f009fd8d), so `[else/order]` is `order`; the oracle calls the classes' setups
    instead, and this setup adds a creator `<library>/<class>` for each class of `names`, which creates `<class>` with
    the box's arguments."""
    lib = library()
    listed = "".join(f'    "{n}",\n' for n in sorted(names))
    return (f"/* {PREFIX_C}: written by scripts/gen_suite.py (do not edit; run the script again). The linked-C oracle's\n"
            f" * creators `{lib}/<class>` for the classes the rows' boxes write with the library prefix: Pd gives an external\n"
            " * it loads from a library's folder that longer name too (src/m_class.c:467-478 at f009fd8d), the oracle calls\n"
            " * the classes' setups instead. Each creator creates `<class>` with the box's arguments. */\n"
            "#include <stdio.h>\n#include <string.h>\n#include \"m_pd.h\"\n\n"
            "static void *prefix_new(t_symbol *s, int argc, t_atom *argv) {\n"
            "    typedmess(&pd_objectmaker, gensym(strchr(s->s_name, '/') + 1), argc, argv);\n"
            "    return pd_newest();\n}\n\n"
            f"static const char *const names[] = {{\n{listed}    0,\n}};\n\n"
            f"void {PREFIX_SETUP}(void) {{\n"
            "    char buf[MAXPDSTRING];\n"
            "    for (const char *const *n = names; *n; n++) {\n"
            f"        snprintf(buf, sizeof buf, \"{lib}/%s\", *n);\n"
            "        class_addcreator((t_newmethod)prefix_new, gensym(buf), A_GIMME, 0);\n"
            "    }\n}\n")


# a function a shared source's header declares: `<type> [*]<name>(...);` at the start of a line, no `static`
PROTO = re.compile(r"^(?!static\b)[A-Za-z_][\w \t*]*?\b([A-Za-z_]\w*)\s*\([^;{]*\)\s*;", re.M)


def shared_callers(shared):
    """-> {shared source: re of a call of a function it defines}: the functions its header (`<stem>.h` beside it)
    declares."""
    out = {}
    for s in shared:
        names = PROTO.findall(open(os.path.join(HERE, os.path.splitext(s)[0] + ".h")).read())
        out[s] = re.compile(r"\b(?:%s)\s*\(" % "|".join(sorted(set(names))))
    return out


def events(path):
    """plibpd's event list -> the suite's .events text; a line in another form is an error."""
    out, blk = [], 0
    for n, line in enumerate(open(path), 1):
        t = line.split()
        if not t or t[0].startswith("#"):
            continue
        if t == ["process", str(HOST)]:
            blk += 1
        elif t[0] == "send" and len(t) == 3 and t[2] == "0":
            out.append(f"{blk * HOST} bang {t[1]}")
        elif t[0] == "send" and len(t) == 4 and t[2] == "0":
            out.append(f"{blk * HOST} float {t[1]} {t[3]}")
        else:
            sys.exit(f"gen_suite: {path}:{n}: not `process {HOST}` nor `send <name> 0 [<value>]`: {line.rstrip()!r}")
    return "\n".join(out) + "\n" if out else ""


def rows():
    """-> [(row, kind, patch path relative to the root)], sorted by row: kind `pd`, `signal` or `lib`."""
    found = []
    pd_dir = os.path.join(HERE, PD_ROWS)
    found += [(d, "pd", os.path.join(PD_ROWS, d, d + ".pd")) for d in os.listdir(pd_dir)
              if os.path.isfile(os.path.join(pd_dir, d, d + ".pd"))]
    for kind, folder in (("signal", SIGNAL_ROWS), ("lib", LIB_ROWS)):
        found += [(f[:-3], kind, os.path.join(folder, f)) for f in os.listdir(os.path.join(HERE, folder))
                  if f.endswith(".pd")]
    names = [r for r, _, _ in found]
    twice = sorted({r for r in names if names.count(r) > 1})
    if twice:
        sys.exit(f"gen_suite: rows of one name in two folders: {', '.join(twice)}")
    stale = sorted((set(HELD_OUT) | set(TRACE_EXCEPT) | set(TRACE_EXTRA) | set(EXT_LIB_TRACE_EXTRA)
                    | set(EXT_LIB_WASM32_TOL) | set(HOST_HEAP)) - set(names))
    if stale:
        sys.exit(f"gen_suite: HELD_OUT / TRACE_EXCEPT / TRACE_EXTRA / EXT_LIB_TRACE_EXTRA / EXT_LIB_WASM32_TOL / HOST_HEAP "
                 f"name no patch: {', '.join(stale)}")
    return sorted(r for r in found if r[0] not in HELD_OUT)


def abstractions(kind, path):
    """The abstractions of a tests/pd row: every other `.pd` of its folder (Pd and pdlang look for an abstraction in
    the patch's own folder), sorted; none for the other kinds."""
    if kind != "pd":
        return []
    d = os.path.dirname(path)
    own = os.path.basename(path)
    return sorted(os.path.join(d, f) for f in os.listdir(os.path.join(HERE, d)) if f.endswith(".pd") and f != own)


def row_text(kind, path):
    """The text of a row's patch and of its abstractions, whose boxes the row creates too."""
    return "".join(open(os.path.join(HERE, p)).read() for p in [path] + abstractions(kind, path))


def uncovered(found, classes):
    """The lowered manifest classes no row of `found` creates, a `_refused_` row aside."""
    used = set()
    for row, kind, path in found:
        if not refused(row):
            used |= boxes(row_text(kind, path))[0]
    return [c for c, _, _, kind in classes if kind in LOWERED and c not in used]


def generate():
    """-> {path: content} of the text files, {path: target} of the links."""
    classes, incs, shared = manifest()
    calls = shared_callers(shared)
    found = rows()
    missing = uncovered(found, classes)
    if missing:
        sys.exit(f"gen_suite: no row creates the lowered class(es) {', '.join(missing)}")
    files, links = {}, {}
    mk = [
        "# The repository's test patches (tests/pd, tests/signal, tests/lib) as a family of pdlang's compliance suite,",
        "# written by scripts/gen_suite.py from them and manifest.txt (do not edit; run the script again). `make suite`",
        "# runs them (README.md).",
    ]
    if HELD_OUT:
        mk.append("#")
        mk += [f"# Left out: {row} ({why})." for row, why in sorted(HELD_OUT.items())]
    mk += ["", f"ORACLE_INC.{FAMILY} := {' '.join(incs)}"]
    dev = [f"# The deviations of the {FAMILY} family (pdlang's tests/deviations.tsv has the format), written by "
           "scripts/gen_suite.py: the `_refused_` rows, TRACE_EXCEPT's, TRACE_EXTRA's, EXT_LIB_TRACE_EXTRA's and "
           "EXT_LIB_WASM32_TOL's; "
           "every other check "
           "is exact."]
    prefixed_all = set()
    clocked = False
    for row, kind, path in found:
        used, prefixed = boxes(row_text(kind, path))
        items = [f"{setup}={src}" for name, setup, src, _ in classes if name in used]
        items += [f"{setup}={src}" for name, (setup, src) in sorted(LOWERED_BY_PDLANG.items()) if name in used]
        if prefixed and not refused(row):
            prefixed_all |= prefixed
            items.append(f"{PREFIX_SETUP}={PREFIX_C}")
        srcs = [open(os.path.join(HERE, src)).read() for name, _, src, _ in classes if name in used]
        needs = [s for s in shared if any(calls[s].search(t) for t in srcs)]
        clock = any("get_seed(" in t and SEED_METHOD not in t for t in srcs)
        clocked = clocked or clock
        mk.append("")
        if refused(row):
            mk.append(f"EXT_PATH.{row} := {DESCRIPTORS}")
            mk.append(f"{row}-libpd {row}-pdlang:")
            text, why = REFUSED_OWN.get(row, (REFUSAL, "a message that is not a float into the class's inlet is a call "
                                                     "of its method, which pdlang does not lower for a C external"))
            mk.append(f"\trefused $@ $^ {recipe_arg(row, text)}")
            for mode in ("libpd", "pdlang"):
                dev.append(f"{row}-{mode}\trefused\t{why}\tpdlang docs/DESIGN-externals.md")
        else:
            if items:
                mk.append(f"EXT_PATH.{row} := {DESCRIPTORS}")
                mk.append(f"ORACLE_C.{row} := {' '.join(items)}")
            if needs:
                mk.append(f"ORACLE_SHARED.{row} := {' '.join(needs)}")
            if clock:
                mk.append(f"ORACLE_ONLY.{row} := {CLOCK_C}")
            if kind == "lib" or kind == "pd" and row.startswith(EXT_LIB_PD):
                mk.append(f"EXT_LIB.{row} := 1")
            if row in EXT_LIB_TRACE_EXTRA:
                post, why = EXT_LIB_TRACE_EXTRA[row]
                mk[-1:-1] = [f"# {row}-pdlang-extlib: {why}."]
                mk.append(f"EXT_LIB_TRACE_EXTRA.{row} := {post}")
                dev.append(f"{row}-pdlang-extlib\ttrace-extra\t{why}\tscripts/gen_suite.py EXT_LIB_TRACE_EXTRA")
            if row in EXT_LIB_WASM32_TOL:
                limits, why = EXT_LIB_WASM32_TOL[row]
                mk[-1:-1] = [f"# {row}-pdlang-extlib-wasm32: {why}."]
                mk.append(f"EXT_LIB_WASM32_TOL.{row} := {limits}")
                dev.append(f"{row}-pdlang-extlib-wasm32\ttol\t{why}\tscripts/gen_suite.py EXT_LIB_WASM32_TOL")
            if row in HOST_HEAP:
                mk.append(f"HOST_HEAP.{row} := {HOST_HEAP[row]}")
            mk.append(f"{row}-libpd {row}-pdlang: golden/libpd{'-c' if items else ''}/{row}.out")
            mk.append("\texact $@ $^")
            if row in TRACE_EXCEPT:
                post, why = TRACE_EXCEPT[row]
                mk.append(f"\ttrace-except $@ $^ {recipe_arg(row, post)}")
                for mode in ("libpd", "pdlang"):
                    dev.append(f"{row}-{mode}\ttrace-except\t{why} (the same audio)\tscripts/gen_suite.py TRACE_EXCEPT")
            elif row in TRACE_EXTRA:
                post, why, ref = TRACE_EXTRA[row]
                mk.append(f"\ttrace-extra $@ $^ {recipe_arg(row, post)}")
                for mode in ("libpd", "pdlang"):
                    dev.append(f"{row}-{mode}\ttrace-extra\t{why} (the same audio)\t{ref}")
            else:
                mk.append("\ttrace $@ $^")
        links[os.path.join(PATCHES, row + ".pd")] = os.path.relpath(path, PATCHES)
        for a in abstractions(kind, path):
            link = os.path.join(PATCHES, os.path.basename(a))
            if link in links:
                sys.exit(f"gen_suite: {a}: an abstraction of this name is already linked into {PATCHES}")
            links[link] = os.path.relpath(a, PATCHES)
        ev = os.path.join(HERE, os.path.dirname(path), row + ".events.txt")
        if kind == "pd" and os.path.isfile(ev):
            text = events(ev)
            if text:
                files[os.path.join(PATCHES, row + ".events")] = text
    files[CASES] = "\n".join(mk) + "\n"
    files[DEVIATIONS] = "\n".join(dev) + "\n"
    if prefixed_all:
        files[PREFIX_C] = prefix_source(prefixed_all)
    if clocked:
        files[CLOCK_C] = CLOCK_SOURCE
    return files, links


def self_test():
    """The coverage rule: with every row it names nothing; without the rows that alone create a class, it names that
    class. Exit 1 on a failure."""
    classes, _, _ = manifest()
    found = rows()
    if uncovered(found, classes):
        sys.exit(f"gen_suite self-test: the rows leave {uncovered(found, classes)} uncovered")
    creators = {}
    for row, kind, path in found:
        if not refused(row):
            for c in boxes(row_text(kind, path))[0]:
                creators.setdefault(c, []).append(row)
    n = 0
    for c, _, _, kind in classes:
        if kind not in LOWERED:
            continue
        left = [r for r in found if r[0] not in creators[c]]
        got = uncovered(left, classes)
        if c not in got:
            sys.exit(f"gen_suite self-test: without the rows {creators[c]} the rule names {got}, not {c}")
        n += 1
    print(f"gen_suite self-test: PASS (without the rows that create it, each of the {n} lowered classes is named)")


def main():
    args = sys.argv[1:]
    if args not in ([], ["--check"], ["--self-test"]):
        sys.exit("usage: gen_suite.py [--check | --self-test]")
    if args == ["--self-test"]:
        self_test()
        return
    check = args == ["--check"]
    files, links = generate()
    bad = []
    have = set()
    for d in (os.path.join(HERE, SUITE, "cases"), os.path.join(HERE, PATCHES)):
        if os.path.isdir(d):
            have |= {os.path.relpath(os.path.join(d, f), HERE) for f in os.listdir(d)}
    if os.path.lexists(os.path.join(HERE, DEVIATIONS)):
        have.add(DEVIATIONS)
    for p in sorted(have - set(files) - set(links)):
        bad.append(f"{p}: not written by the script")
        if not check:
            os.remove(os.path.join(HERE, p))
    for p, text in sorted(files.items()):
        full = os.path.join(HERE, p)
        same = os.path.isfile(full) and not os.path.islink(full) and open(full).read() == text
        if not same:
            bad.append(f"{p}: differs")
            if not check:
                os.makedirs(os.path.dirname(full), exist_ok=True)
                with open(full, "w") as f:
                    f.write(text)
    for p, target in sorted(links.items()):
        full = os.path.join(HERE, p)
        if not (os.path.islink(full) and os.readlink(full) == target):
            bad.append(f"{p}: not the link to {target}")
            if not check:
                os.makedirs(os.path.dirname(full), exist_ok=True)
                if os.path.lexists(full):
                    os.remove(full)
                os.symlink(target, full)
    n = sum(1 for p in files if p.endswith(".events"))
    nrows = len(rows())
    if check:
        for b in bad:
            print(f"check-suite: {b}")
        print(f"check-suite: {'FAIL' if bad else 'PASS'} ({nrows} rows, {len(links) - nrows} abstractions, {n} event "
              f"files, {len(bad)} files differ from scripts/gen_suite.py's; every lowered class in a row)")
        sys.exit(1 if bad else 0)
    print(f"gen_suite: {nrows} rows, {len(links) - nrows} abstractions, {n} event files; {len(bad)} files written")


if __name__ == "__main__":
    main()
