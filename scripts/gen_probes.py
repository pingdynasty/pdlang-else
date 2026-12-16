#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""gen_probes.py OUT [--kinds] | --help: one test patch per class of manifest.txt, written under OUT as this repository
lays them out (OUT/tests/signal/<row>.pd, OUT/tests/pd/<row>/<row>.pd); copy them into tests/ and run
scripts/gen_suite.py. With --kinds it writes nothing and prints `<class> <kind>` for each class that has a row, its
kind derived from its descriptor as pdlang derives it (pdlang's docs/DESIGN-externals.md 2.10): `signal` a class with
a signal let, `mixed` one of those with no signal outlet (a clock or a message outlet then sends what reaches the
patch), `control` a class with no signal let. `--help` (or `-h`) prints this text; any other OUT that starts with `-`,
or other arguments, print the usage line and exit 2, writing nothing.

A class's lets are read from its descriptor (descriptors/<class>.desc, `inlets` / `outlets`); the patch drives each
of them with an ordinary source:

- a class with a signal let (tests/signal/pel_s_<name>.pd): an `osc~` into each signal inlet (frequencies SIG_FREQS
  in inlet order; for a class of POSITIVE_FREQ the left one scaled into 100..300 Hz), each signal outlet into the dac~
  (outlet k into its inlet k mod 2), each message outlet into a
  `print out<k>`; with no signal outlet the first source also goes to the dac~, so the row is audible. Its message
  inlets stay unconnected (the method rows below drive those of follow~ and lastvalue~);
- a class with no signal let (tests/pd/pel_c_<name>/<name>.pd): a counter that a metro steps every 25 ms from a
  loadbang (-1, -2/3, ..., 1, then again) into inlet 0 (the metro's bangs, for a class no float reaches: one with
  no `float`, `list` or `anything` method, as elapsed, or one of BANG_IN), a loadbang'd float (CTL_VALUE) into each other `c:float`
  inlet, each outlet into a `print out<k>`, and an `osc~ 440` into the dac~; a class of SET_IN also gets its
  loadbang'd setting message into inlet 0.

- the method rows (tests/pd/pel_m_<row>/pel_m_<row>.pd, METHOD_ROWS): a signal class's message inlets driven, a
  method message (follow~'s `reset`, pm6~'s matrix, numbered and list methods) from a loadbang'd message box or from
  the metro, and the metro's counter into the
  `c:float` inlets (follow~'s attack and release times, lastvalue~'s last value), the class's signal outlet into the
  dac~.
- the ctor rows (tests/signal/<row>.pd, CTOR_ROWS): a class whose descriptor gives an inlet the constructor's own
  scalar (`<inlet>=ctor`) with creation arguments that set it, that inlet left unconnected.

In a class's own row an inlet of another selector (`c:reset`, `c:qs`, ...) is left unconnected, and so is an outlet that sends
`anything` (ANYTHING_OUT). A class that seeds a generator gets a loadbang'd `seed` message (SEED). `<name>` is the class name without `~`, a `.` written `_`. The classes of NO_ROW have no patch: pdlang does not build any patch of theirs (the reason is its
error text), or the one it builds shows nothing of the class; docs/INVENTORY.md lists them.
"""
import os
import sys

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SIG_FREQS = (220, 3, 0.5, 7, 110, 2, 13)
CTL_VALUE = "0.5"
PERFORM_SENDS = "sends a message from its perform routine, which is not lowered"
ANYTHING_IN = ("a message into a C external other than a bang, a float, a list of floats or a message of one of its "
               "methods with float arguments (a symbol, `anything` or a run-time symbol: not lowered yet) is not lowered "
               "in libpd / pdlang mode")
ANYTHING_OUT = ("a connection from an outlet of a C external that sends neither a float, a bang nor a list of floats "
                "is not lowered in libpd / pdlang mode")
NO_ROW = {
    "adsr~": PERFORM_SENDS,
    "asr~": PERFORM_SENDS,
    "susloop~": PERFORM_SENDS,
    "ramp~": "has a clock, a signal outlet and a message outlet, which is not lowered",
    "robin": ANYTHING_IN + " (its only methods are `anything` and `set`: a float reaches it as `anything`)",
    "router": ANYTHING_IN + " (its only method is `anything`: a float reaches it as `anything`)",
    "factor": ANYTHING_OUT + " (its only outlet sends `anything`)",
    "float2bits": ANYTHING_OUT + " (its only outlet sends `anything`)",
    "symbol2any": ANYTHING_OUT + " (its only outlet sends `anything`)",
    "listspread": ANYTHING_OUT + " (its outlets send `anything`)",
    "envgen~": PERFORM_SENDS,
    "changed": ANYTHING_IN + " (its methods are `bang` and `anything`, its proxy inlet's only `anything`: a float "
               "reaches either as `anything`; `tests/pd/pel_v_refused_changed`)",
    "selector": ANYTHING_IN + " (its main inlet's only method is `anything`; `tests/pd/pel_v_selector` drives its "
                "proxy inlets)",
}
# A class whose source seeds its generator through random.c's `get_seed` reads the wall clock when it is given no seed
# (`time(NULL)`: vanilla Pd's clock, pdlang's externals runtime's that reads 0), so its row seeds it with SEED, by a loadbang'd
# `seed SEED` message into its left inlet (the class's `seed` method), so each row keeps the creation arguments it
# probes. The creation arguments `-seed SEED` most such classes parse are the `tests/pd/pel_sy_*` rows' (chance's other
# creation arguments are its outlets' weights: `-seed N` alone leaves it no outlet).
SEED = 1
# A control class a float reaches but whose output only a bang starts: its row's left inlet gets the metro's bangs, not
# the counter's floats. `chance` with no creation argument is a coin toss on a bang; a float into its `list` method only
# sets its outlets' weights, which a coin toss has none of, so the floats would print nothing.
# `lb` and `loadbanger` bang on any message (a float reaches their `anything` method): their rows send them the bangs,
# and `tests/pd/pel_i_lb_n` a float.
BANG_IN = {"chance", "rand.hist", "lb", "loadbanger"}
# A class whose state a message sets before it draws: its row sends it that loadbang'd message (a message box, Pd's
# `\,` between its messages) into its left inlet, before the metro's bangs. `rand.hist`'s floats set a histogram, one
# bin per float; a bang reaches its `list` method as an empty list (it has no bang method), which draws. The list sets
# three bins of weights 1, 2 and 3; `unrepeat 1` draws each weight's count once, and its bang outlet fires when the six
# draws are done, so both outlets print.
SET_IN = {"rand.hist": "1 2 3 \\, unrepeat 1"}
# A class whose left signal inlet is a frequency that must stay positive: its row scales that inlet's `osc~` into
# 100..300 Hz (`*~ 100`, `+~ 200`). These classes divide their phase by the step of a negative frequency and index
# blep.h's table of pole powers with the negative quotient (`elliptic_blep_add_in_past`), which crashes vanilla Pd as it
# crashes pdlang's build of the class.
POSITIVE_FREQ = {"bl.imp~", "bl.imp2~", "bl.vsaw~"}


def source(cls):
    """The text of the class's source (manifest.txt's third column)."""
    for line in open(os.path.join(HERE, "manifest.txt")):
        f = [c.strip() for c in line.split("|")]
        if len(f) > 2 and f[0] == cls and not line.lstrip().startswith("#"):
            return open(os.path.join(HERE, f[2])).read()
    raise KeyError(cls)


def seeding(cls):
    """-> the seed message into the class's left inlet, "" for a class that reads no seed."""
    return f"seed {SEED}" if "get_seed(" in source(cls) else ""


def manifest():
    """-> [class] in the file's order."""
    out = []
    for line in open(os.path.join(HERE, "manifest.txt")):
        if "|" in line and not line.lstrip().startswith("#"):
            out.append(line.split("|")[0].strip())
    return out


def desc(cls):
    """-> (inlets, outlets, clocks) of the class's descriptor."""
    lets = {"inlets": [], "outlets": [], "clocks": ["0"]}
    for line in open(os.path.join(HERE, "descriptors", cls + ".desc")):
        t = line.split()
        if t and t[0] in lets:
            lets[t[0]] = t[1:]
    return lets["inlets"], lets["outlets"], int(lets["clocks"][0])


def ctor_inlets(cls):
    """The inlets whose scalar is the constructor's own (the descriptor's `inlet_scalars` entries `<inlet>=ctor`)."""
    for line in open(os.path.join(HERE, "descriptors", cls + ".desc")):
        t = line.split()
        if t and t[0] == "inlet_scalars":
            return [int(e.split("=")[0]) for e in t[1:] if e.endswith("=ctor")]
    return []


def takes_float(cls):
    """Whether the class has a method a float reaches (`float`, `list` or `anything`; its descriptor's `methods`)."""
    for line in open(os.path.join(HERE, "descriptors", cls + ".desc")):
        t = line.split()
        if t and t[0] == "methods":
            return any(m in ("float", "list", "anything") for m in t[1:])
    return False


def kind(cls):
    ins, outs, _ = desc(cls)
    if "s" not in ins + outs:
        return "control"
    if all(o != "s" for o in outs):
        return "mixed"
    return "signal"


def row_name(cls):
    ins, outs, _ = desc(cls)
    sig = "s" in ins + outs
    return ("pel_s_" if sig else "pel_c_") + cls.replace("~", "").replace(".", "_")


class Patch:
    def __init__(self):
        self.boxes, self.wires = [], []

    def box(self, text, rec="obj"):
        self.boxes.append(f"#X {rec} 30 {30 + 40 * len(self.boxes)} {text};")
        return len(self.boxes) - 1

    def wire(self, a, o, b, i):
        self.wires.append(f"#X connect {a} {o} {b} {i};")

    def text(self):
        return "\n".join(["#N canvas 0 50 450 300 12;"] + self.boxes + self.wires) + "\n"


def floats_into(p, ins, obj, first):
    """A loadbang'd CTL_VALUE into each `c:float` inlet from `first` on."""
    lb = None
    for i, k in enumerate(ins):
        if i >= first and k == "c:float":
            if lb is None:
                lb = p.box("loadbang")
            m = p.box(CTL_VALUE, "msg")
            p.wire(lb, 0, m, 0)
            p.wire(m, 0, obj, i)


def outs_to_print(p, outs, obj):
    """Each message outlet into a `print out<k>`, an `anything` one aside (ANYTHING_OUT)."""
    for k, o in enumerate(outs):
        if o not in ("s", "c:anything"):
            pr = p.box(f"print out{k}")
            p.wire(obj, k, pr, 0)


def seed_message(p, cls, obj):
    """A loadbang'd `seed SEED` message into the box's left inlet, for a class that takes its seed only so (seeding)."""
    msg = seeding(cls)
    if msg:
        lb = p.box("loadbang")
        m = p.box(msg, "msg")
        p.wire(lb, 0, m, 0)
        p.wire(m, 0, obj, 0)


def signal_patch(cls, box=None, skip=()):
    """The class's signal row: `box` (default the class with no argument), an `osc~` into each signal inlet but those
    of `skip`, which stay unconnected."""
    ins, outs, _ = desc(cls)
    p = Patch()
    srcs = [(i, p.box(f"osc~ {SIG_FREQS[i]}")) for i, k in enumerate(ins) if k == "s" and i not in skip]
    if cls in POSITIVE_FREQ and srcs and srcs[0][0] == 0:
        mul, add = p.box("*~ 100"), p.box("+~ 200")
        p.wire(srcs[0][1], 0, mul, 0)
        p.wire(mul, 0, add, 0)
        srcs[0] = (0, add)
    obj = p.box(box or cls)
    seed_message(p, cls, obj)
    dac = p.box("dac~")
    for i, s in srcs:
        p.wire(s, 0, obj, i)
    sig_outs = [k for k, o in enumerate(outs) if o == "s"]
    for k in sig_outs:
        p.wire(obj, k, dac, k % 2)
    if not sig_outs:
        p.wire(srcs[0][1], 0, dac, 0)
    outs_to_print(p, outs, obj)
    return p.text()


def control_patch(cls):
    ins, outs, _ = desc(cls)
    p = Patch()
    osc = p.box("osc~ 440")
    dac = p.box("dac~")
    p.wire(osc, 0, dac, 0)
    lb, dl, met, f, inc, mod, sub, div = (p.box(t) for t in
                                          ("loadbang", "del 6", "metro 25", "f", "+ 1", "mod 7", "- 3", "/ 3"))
    for a, b in ((lb, dl), (dl, met), (met, f), (f, inc), (f, mod), (mod, sub), (sub, div)):
        p.wire(a, 0, b, 0)
    p.wire(inc, 0, f, 1)
    obj = p.box(cls)
    seed_message(p, cls, obj)
    if cls in SET_IN:
        message(p, p.box("loadbang"), SET_IN[cls], obj, 0)
    p.wire(div if takes_float(cls) and cls not in BANG_IN else met, 0, obj, 0)
    floats_into(p, ins, obj, 1)
    outs_to_print(p, outs, obj)
    return p.text()


def method_row(box, freq, drive):
    """`osc~ <freq>` -> [box] -> dac~, and `drive(p, obj)` wiring the box's message inlets."""
    p = Patch()
    osc = p.box(f"osc~ {freq}")
    obj = p.box(box)
    dac = p.box("dac~")
    p.wire(osc, 0, obj, 0)
    p.wire(obj, 0, dac, 0)
    drive(p, obj)
    return p.text()


def metro(p):
    """loadbang -> del 6 -> metro 25, as a class row's: the metro's outlet."""
    lb, dl, met = (p.box(t) for t in ("loadbang", "del 6", "metro 25"))
    p.wire(lb, 0, dl, 0)
    p.wire(dl, 0, met, 0)
    return met


def counter(p):
    """The metro stepping a counter 0, 1, ..., 6, then again: the counter's outlet."""
    met = metro(p)
    f, inc, mod = (p.box(t) for t in ("f", "+ 1", "mod 7"))
    p.wire(met, 0, f, 0)
    p.wire(f, 0, inc, 0)
    p.wire(inc, 0, f, 1)
    p.wire(f, 0, mod, 0)
    return mod


def message(p, src, text, obj, inlet):
    """`src` -> the message box [text( -> obj's inlet."""
    m = p.box(text, "msg")
    p.wire(src, 0, m, 0)
    p.wire(m, 0, obj, inlet)


def scaled(p, src, op, obj, inlet):
    """`src` -> [op] -> obj's inlet."""
    s = p.box(op)
    p.wire(src, 0, s, 0)
    p.wire(s, 0, obj, inlet)


def follow_times(p, obj):
    """The counter times 20 into follow~'s attack time (ms), times 50 into its release time."""
    c = counter(p)
    scaled(p, c, "* 20", obj, 1)
    scaled(p, c, "* 50", obj, 2)


def ctor_floats(p, obj, inlet):
    """A loadbang'd [0.8( into the box's inlet `inlet`, and [-0.5( 300 ms later from a `del`."""
    lb = p.box("loadbang")
    message(p, lb, "0.8", obj, inlet)
    dl = p.box("del 300")
    p.wire(lb, 0, dl, 0)
    message(p, dl, "-0.5", obj, inlet)


# METHOD_ROWS: row -> (box, its osc~'s frequency, the driver of its message inlets), a row of tests/pd each
METHOD_ROWS = {
    "pel_m_follow_reset_loadbang": ("follow~ 20 200", 3, lambda p, o: message(p, p.box("loadbang"), "reset", o, 0)),
    "pel_m_follow_reset_metro": ("follow~ 20 200", 3, lambda p, o: message(p, metro(p), "reset", o, 0)),
    "pel_m_follow_times": ("follow~", 3, lambda p, o: follow_times(p, o)),
    "pel_m_lastvalue_float": ("lastvalue~", 220, lambda p, o: scaled(p, counter(p), "/ 7", o, 1)),
    # floats into an inlet whose scalar only the constructor knows (`2=ctor`): xfade~'s mix, from a loadbang and a
    # `del`, and from the metro's counter
    "pel_m_xfade_ctor_float": ("xfade~ 1 0.3", 220, lambda p, o: ctor_floats(p, o, 2)),
    "pel_m_xfade_ctor_metro": ("xfade~ 1 0.3", 220, lambda p, o: scaled(p, counter(p), "/ 7", o, 2)),
    # floats into the unconnected sync inlet of a class that asks for its connections: sine~ and saw~ (at 1 Hz, the
    # `osc~ 0`'s constant 1) take each float as a phase and set the inlet's scalar back to NaN
    "pel_m_sine_sync_float": ("sine~", 0, lambda p, o: ctor_floats(p, o, 1)),
    "pel_m_sine_sync_metro": ("sine~", 0, lambda p, o: scaled(p, counter(p), "/ 7", o, 1)),
    "pel_m_saw_sync_metro": ("saw~", 0, lambda p, o: scaled(p, counter(p), "/ 7", o, 1)),
    # pm6~'s methods from a loadbang'd message box into its left inlet: a matrix entry, a numbered method and a list
    # method; `_wired` with its other signal inlets driven as in its class row, `_free` with them unconnected, where
    # Pd's inlets read the 1 the constructor gives each
    "pel_m_pm6_wired": ("pm6~", 220, lambda p, o: wired(p, "pm6~", o, PM6_METHODS)),
    "pel_m_pm6_free": ("pm6~", 220, lambda p, o: message(p, p.box("loadbang"), PM6_METHODS, o, 0)),
    # the operators' last pan method (the method table's 66th entry)
    "pel_m_pm6_pan6": ("pm6~", 220, lambda p, o: wired(p, "pm6~", o, "pan6 0.3")),
    # pm4~ and pm2~ the same with their signal inlets unconnected, each reading the constructor's 1 (`<k>=const:1`)
    "pel_m_pm4_free": ("pm4~", 220, lambda p, o: message(p, p.box("loadbang"), PM4_METHODS, o, 0)),
    "pel_m_pm2_free": ("pm2~", 220, lambda p, o: message(p, p.box("loadbang"), PM2_METHODS, o, 0)),
    # ffdelay~'s delay time from floats into its unconnected right inlet (the metro's counter, 0 to 9 ms); its one-time
    # list stays one entry long, so its clock (which only re-sorts the DSP graph) is never set
    "pel_m_ffdelay_time_metro": ("ffdelay~ 10", 220, lambda p, o: scaled(p, counter(p), "* 1.5", o, 1)),
    # its `freeze` toggled and `clear` sent from the metro's counter, and its `size` / `time` from a loadbang
    "pel_m_ffdelay_freeze_clear": ("ffdelay~ 10", 220, lambda p, o: freeze_clear(p, o)),
    "pel_m_ffdelay_size_time": ("ffdelay~ 10", 220,
                                lambda p, o: message(p, p.box("loadbang"), "size 20 \\, time 15", o, 0)),
}
PM6_METHODS = "1to2 0.5 \\, ratio2 2 \\, vol 1 0.5 0.5 0.5 0.5 0.5"
PM4_METHODS = "1to2 0.5 \\, ratio2 2 \\, vol 1 0.5 0.5 0.5"
PM2_METHODS = "1to2 0.5 \\, ratio2 2 \\, vol 1 0.5"


def freeze_clear(p, obj):
    """The counter's parity as [freeze $1( into the box, and a [clear( each time the counter reaches 4."""
    c = counter(p)
    par = p.box("mod 2")
    p.wire(c, 0, par, 0)
    message(p, par, "freeze \\$1", obj, 0)
    sel = p.box("sel 4")
    p.wire(c, 0, sel, 0)
    message(p, sel, "clear", obj, 0)


def wired(p, cls, obj, text):
    """An `osc~` (SIG_FREQS) into each signal inlet of the class but the left, and a loadbang'd [text( into the left."""
    for k, f in enumerate(SIG_FREQS[1:len(desc(cls)[0])], 1):
        p.wire(p.box(f"osc~ {f}"), 0, obj, k)
    message(p, p.box("loadbang"), text, obj, 0)


# CTOR_ROWS: row -> box, a row of tests/signal each: a class whose descriptor gives a signal inlet the constructor's own
# scalar (`<inlet>=ctor`), with creation arguments that set it and keep the descriptor's lets, every signal inlet but those
# driven by an `osc~` as in the class's row, so the box reads the scalar pdlang's externals runtime supplies, as Pd's unconnected inlet
# reads it. rand.f~ / rand.i~ truncate their bounds (-3.7 to -3, 5.5 to 5); fold~ / wrap2~ take a lower bound of -1 with
# no argument, 0 with one and the first of two; the other classes' first argument is their channel or input count at its
# default, which keeps the no-argument lets.
CTOR_ROWS = {
    "pel_s_rand_f_ctor": "rand.f~ -3.7 5.5",
    "pel_s_rand_i_ctor": "rand.i~ -3.7 5.5",
    "pel_s_fold_ctor": "fold~ -0.3 0.4",
    "pel_s_wrap2_ctor": "wrap2~ -0.3 0.4",
    "pel_s_rotate_ctor": "rotate~ 2 0.3",
    "pel_s_spread_ctor": "spread~ 2 2 0.4",
    "pel_s_xfade_ctor": "xfade~ 1 0.3",
    "pel_s_xselect2_ctor": "xselect2~ 2 0.6",
    # classes that ask for their connections (every signal inlet `ctor`): nothing connected, the oscillator runs at its
    # creation frequency (and phase), as in Pd, where an unconnected main inlet reads the argument
    "pel_s_sine_ctor": "sine~ 440 0.25",
    "pel_s_saw_ctor": "saw~ 330",
    "pel_s_tri_ctor": "tri~ 220",
    "pel_s_square_ctor": "square~ 220",
    "pel_s_pulse_ctor": "pulse~ 220",
    "pel_s_impulse_ctor": "impulse~ 110",
}


USAGE = "usage: gen_probes.py OUT [--kinds]"


def main():
    args = sys.argv[1:]
    if args and args[0] in ("-h", "--help"):
        print(USAGE)
        print(__doc__)
        return
    # an option-like OUT is a mistyped option, not a folder to write 240 patches into
    if any(a.startswith("-") for a in args[:1]) or args[1:] not in ([], ["--kinds"]):
        print(USAGE, file=sys.stderr)
        sys.exit(2)
    if len(args) == 2 and args[1] == "--kinds":
        for cls in manifest():
            if cls not in NO_ROW:
                print(cls, kind(cls))
        return
    if len(args) != 1:
        print(USAGE, file=sys.stderr)
        sys.exit(2)
    out = args[0]
    n = 0
    for cls in manifest():
        if cls in NO_ROW:
            continue
        row = row_name(cls)
        if row.startswith("pel_s_"):
            path, text = os.path.join(out, "tests", "signal", row + ".pd"), signal_patch(cls)
        else:
            path, text = os.path.join(out, "tests", "pd", row, row + ".pd"), control_patch(cls)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w") as fh:
            fh.write(text)
        n += 1
    for row, (box, freq, drive) in METHOD_ROWS.items():
        path = os.path.join(out, "tests", "pd", row, row + ".pd")
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w") as fh:
            fh.write(method_row(box, freq, drive))
    for row, box in CTOR_ROWS.items():
        cls = box.split()[0]
        path = os.path.join(out, "tests", "signal", row + ".pd")
        with open(path, "w") as fh:
            fh.write(signal_patch(cls, box, ctor_inlets(cls)))
    print(f"gen_probes: {n} patches under {out}, {len(METHOD_ROWS)} method rows and {len(CTOR_ROWS)} ctor rows; "
          f"{len(NO_ROW)} classes of NO_ROW without one")


if __name__ == "__main__":
    main()
