#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""The inventory of ELSE's compiled classes (census/inventory.tsv, docs/INVENTORY.md).

It reads what a checkout of pd-else (the commit is manifest.txt's `commit`) and the descriptor generator's log of a run
over every class say, kept in census/inventory-inputs.tsv so that the table is checked without the checkout, and writes
one row per compiled class: the class, the source file that makes it, its setup function, what
the class is (a box class, an alias another class adds with `class_addcreator`, or an internal class with no box: a
proxy or a name with a space or a leading `_`), and its outcome here:

  described          manifest.txt has its row and descriptors/ its descriptor
  refused            the generator refused it: its reason, as the generator prints it; or pdlang does not build the
                     descriptor the generator wrote (REFUSED_HERE): the reason
  lowered by pdlang  pdlang lowers the box as ELSE's class itself (pdlang's docs/VANILLA-SCOPE.md)
  not tried          not run through the generator: the reason (an internal class, a C++ or multi-file source)

  python3 census/inventory.py probe --else DIR --out DIR
      a tree to run the generator over every box class: DIR/manifest.txt (a row per class, no creation argument) and the
      sources under DIR/src/ as this repository lays them out, Source/Shared's headers in DIR/src/shared; copy the
      Makefile beside it and run `make descriptors` there (README.md, "The inventory")
  python3 census/inventory.py inputs --else DIR --log FILE
      census/inventory-inputs.tsv on stdout: the classes of the checkout DIR (source, setup function, role) and the
      refusals and descriptors of FILE, the generator's log of that run (`$(O)/descriptors.log`)
  python3 census/inventory.py table
      census/inventory.tsv on stdout, from census/inventory-inputs.tsv and manifest.txt
  python3 census/inventory.py table --check
      census/inventory.tsv is what `table` writes
  python3 census/inventory.py doc
      docs/INVENTORY.md on stdout, from census/inventory.tsv and manifest.txt
  python3 census/inventory.py doc --check
      docs/INVENTORY.md is what `doc` writes, and every described row of the table has its manifest row and descriptor

Run it from the repository's root; it writes only under `probe`'s --out.
"""
import argparse
import os
import re
import shutil
import sys
from collections import Counter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TABLE = os.path.join(ROOT, "census", "inventory.tsv")
INPUTS = os.path.join(ROOT, "census", "inventory-inputs.tsv")
DOC = os.path.join(ROOT, "docs", "INVENTORY.md")
MANIFEST = os.path.join(ROOT, "manifest.txt")
DESCRIPTORS = os.path.join(ROOT, "descriptors")

# Where a source of ELSE goes in this tree: Source/Audio and Source/Control keep their names, Source/Extra/Aliases (classes
# ELSE builds under a second name from another class's source) is src/aliases, Source/Shared's files src/shared.
LAYOUT = (("Source/Audio", "src/audio"), ("Source/Control", "src/control"), ("Source/Extra/Aliases", "src/aliases"))
SHARED = ("Source/Shared", "src/shared")
# The sub-projects of Source/Audio: a class built from a directory of C or C++ files and their own libraries.
SUBPROJECTS = {
    "circuit~": "Source/Audio/circuit~/Source/circuit~.c",
    "plaits~": "Source/Audio/plaits~/plaits~.cpp",
    "sfont~": "Source/Audio/sfont~/sfont~.c",
    "sfz~": "Source/Audio/sfz~/sfz~.c",
}
# The box classes pdlang lowers itself as ELSE's class (pdlang's docs/VANILLA-SCOPE.md, "Classes outside vanilla Pd that
# the pd modes lower", and docs/DESIGN-externals.md, "ELSE classes pdlang lowers itself").
LOWERED = {"knob": "lowered by pdlang: a GUI value box (pdlang docs/VANILLA-SCOPE.md)",
           "args": "pdlang's loader replaces the box with vanilla boxes that send the instance's "
                   "arguments (pdlang docs/DESIGN-externals.md); its rows link args.c into the oracle",
           "default": "pdlang's loader replaces a box with a free right inlet with vanilla boxes that send the "
                      "stored message on a bang and pass every other message through (pdlang "
                      "docs/DESIGN-externals.md); its rows link default.c into the oracle",
           "message": "pdlang's desugaring replaces a box fed only bangs, its right inlet free, with a vanilla message "
                      "box of its arguments' messages (pdlang docs/DESIGN-externals.md); its rows link message.c into "
                      "the oracle",
           "click": "pdlang's desugaring drops the box with its connections and a never-fires warning: only Pd's "
                    "editor sends its canvas the click it bangs on (pdlang docs/DESIGN-externals.md); its rows link "
                    "click.c into the oracle",
           "var": "pdlang's loader replaces a box with value names, fed bangs, floats and lists of floats, with "
                  "vanilla boxes that read the named values into a list on a bang and set them from a list (pdlang "
                  "docs/DESIGN-else-canvas.md); its rows link var.c into the oracle",
           "canvas.edit": "pdlang's loader replaces a box fed only bangs with an init number box of value 0, which "
                          "sends 0 at load and on a bang as canvas.edit does with no editor (pdlang "
                          "docs/DESIGN-else-canvas.md); its rows link canvas.edit.c into the oracle",
           "sr~": "pdlang's desugaring replaces the box with an init bang into samplerate~ and its arithmetic, a "
                  "[value] name argument refused (its C calls value_get; pdlang docs/DESIGN-externals.md); its rows "
                  "link sr~.c into the oracle",
           "nyquist~": "pdlang's desugaring replaces the box with an init bang into samplerate~ and its arithmetic, a "
                       "[value] name argument refused (its C calls value_get; pdlang docs/DESIGN-externals.md); its "
                       "rows link nyquist~.c into the oracle",
           "canvas.setname": "pdlang's control layer reads the name of a box with nothing wired into it as a "
                             "canvas's and removes the box: the GUI methods sent there (vis, dirty, goprect, "
                             "donecanvasdialog) are dropped with a warning, every other message is refused by name "
                             "(pdlang docs/DESIGN-else-canvas.md); its rows link canvas.setname.c into the oracle",
           "receiver": "pdlang's loader replaces a box whose names are creation arguments, with nothing wired into "
                       "it, with a vanilla [r] per name it binds (realised against the canvas its depth walks to, "
                       "-local per canvas) into a route giving a list of one atom as its atom, and a box fed "
                       "`symbol` messages or lists of one or two names, at load or while the patch runs, with the "
                       "plain [r] of each name they may bind into either of its two name slots, bound after the "
                       "patch's boxes and passing on while that slot holds that name, the boxes bound to one name "
                       "newest bind first; `clear` empties both slots and "
                       "`bang` sends them out (pdlang docs/DESIGN-else-canvas.md); its rows link receiver.c into the "
                       "oracle",
           "sender": "pdlang's loader replaces a box whose names are creation arguments, with nothing wired into its "
                     "name inlets, with a vanilla [s] per name, the first name sent first (pdlang "
                     "docs/DESIGN-else-canvas.md); its rows link sender.c into the oracle",
           "dollsym": "pdlang's loader writes the canvas environment its depth walks to into the box, whose symbols "
                      "its control layer realises against it: a constant at compile time, a run-time symbol from a "
                      "finite set by a lookup (pdlang docs/DESIGN-else-canvas.md); its rows link dollsym.c into the "
                      "oracle",
           "format": "pdlang's control layer formats each slot as its C does: a constant input at compile time, a "
                     "run-time float into an integer slot or symbol into `%s` from a finite set by a lookup, the "
                     "output over its slots' strings (pdlang docs/DESIGN-else-canvas.md); its rows link format.c into "
                     "the oracle"}
# The box classes the probe run describes that are left out of manifest.txt, with why (their outcome `not tried`).
LEFT_OUT = {}
# The box classes the probe run describes that pdlang does not build from that descriptor, with why (their outcome
# `refused`; no manifest row).
REFUSED_HERE = {"routetype": "its outlets, one per creation word, each send the messages of that word's type: no line of a "
                             "descriptor says so, and the one the generator writes counts them alone"}
# The classes whose rows are their own in scripts/gen_suite.py, not `scripts/gen_probes.py`'s: `pel_pf_*`, a gate or a
# trigger through attack, sustain and release, whose status messages come from the perform routine; `pel_egn_*`,
# envgen~'s envelopes, its status sent from a method, from the perform routine and from its clock; `pel_egs_*`, its
# sustain point refused by name; `pel_rmp_*`, ramp~'s three modes, its clock's bang at each wrap, clip or reset;
# `pel_xg_*` / `pel_xs_*`, xgate~'s and xselect~'s status list at the end of each fade, sent from the perform routine,
# and `pel_ys_xgate_2` / `pel_ys_xselect_2`, the same on a box of two channels (a `letshapes` row).
OWN_ROWS = {"adsr~": "pel_pf_adsr_sig, pel_pf_adsr_ctl", "asr~": "pel_pf_asr", "susloop~": "pel_pf_susloop",
            "envgen~": "pel_egn_list, pel_egn_pf, pel_egn_retrig, pel_egn_sig, "
                       "pel_egs_flag, pel_egs_flagm, pel_egs_msg",
            "ramp~": "pel_rmp_clip, pel_rmp_loop, pel_rmp_reset, pel_rmp_sig",
            "xgate~": "pel_xg_gate, pel_ys_xgate_2", "xselect~": "pel_xs_sel, pel_ys_xselect_2"}


def no_row(gen_probes):
    """The classes with no row and pdlang's error for each: `NO_ROW` less OWN_ROWS."""
    return {c: why for c, why in gen_probes.NO_ROW.items() if c not in OWN_ROWS}


COLUMNS =("class", "source", "setup", "role", "outcome", "reason")

CLASS_NEW = re.compile(r"class_new\s*\(\s*gensym\s*\(\s*\"([^\"]+)\"")
CREATOR = re.compile(r"class_addcreator\s*\(([^;]*?)gensym\s*\(\s*\"([^\"]+)\"", re.S)
SETUP_FN = re.compile(r"^\s*(?:EXTERN\s+|extern\s+)?void\s+([A-Za-z_]\w*)\s*\(\s*(?:void)?\s*\)\s*\{?", re.M)


def sources(else_dir):
    """[(upstream path, tree path)] of every class source: the top-level files of LAYOUT's directories, then the
    sub-projects' main files (tree path None: they are not copied)."""
    out = []
    for up_dir, tree_dir in LAYOUT + (SHARED,):
        for f in sorted(os.listdir(os.path.join(else_dir, up_dir))):
            if f.endswith(".c") and os.path.isfile(os.path.join(else_dir, up_dir, f)):
                out.append(("%s/%s" % (up_dir, f), "%s/%s" % (tree_dir, f)))
    for name in sorted(SUBPROJECTS):
        out.append((SUBPROJECTS[name], None))
    return out


def role(name):
    return "internal" if " " in name or name.startswith("_") or name.endswith("-inlet") else "class"


def classes(else_dir):
    """The compiled classes, one dict per class name a source makes (`class_new` with a name, `class_addcreator`) in the
    order of `sources`: class, up (upstream path), src (tree path or None), setup, role (`class`, `alias of <class>`,
    `internal`)."""
    rows = []
    seen = set()
    for up, src in sources(else_dir):
        with open(os.path.join(else_dir, up), encoding="utf-8", errors="replace") as f:
            text = f.read()
        setups = [(m.start(), m.group(1)) for m in SETUP_FN.finditer(text)]

        def setup_at(pos):
            before = [s for p, s in setups if p < pos]
            return before[-1] if before else "-"

        made = [(m.start(), m.group(1), None) for m in CLASS_NEW.finditer(text)]
        made += [(m.start(), m.group(2), "alias") for m in CREATOR.finditer(text)]
        first = None
        for pos, name, kind in sorted(made):
            if kind is None and first is None and role(name) == "class":
                first = name
            if name in seen:
                continue
            seen.add(name)
            r = role(name)
            # a creator in a file whose classes are all internal makes the box class itself (del~'s `del~ in` and
            # `del~ out` behind the creator `del~`); a later creator is a second name of it
            if kind == "alias" and r == "class":
                if first is None:
                    first = name
                else:
                    r = "alias of %s" % first
            rows.append(dict(cls=name, up=up, src=src, setup=setup_at(pos), role=r))
    return rows


def manifest_row(c):
    return "%-20s | %-30s | %-34s | %-38s | WTFPL | described | 0 | -" % (c["cls"], c["setup"], c["src"], c["up"])


def probe(else_dir, out):
    """The probe tree: every box class with a copied source, one manifest row each."""
    rows = [c for c in classes(else_dir) if c["role"] == "class" and c["src"] and c["cls"] not in LOWERED]
    if os.path.exists(out):
        sys.exit("inventory: %s exists; give a new directory" % out)
    for c in rows:
        os.makedirs(os.path.join(out, os.path.dirname(c["src"])), exist_ok=True)
        shutil.copyfile(os.path.join(else_dir, c["up"]), os.path.join(out, c["src"]))
    shared_up, shared_tree = SHARED
    os.makedirs(os.path.join(out, shared_tree))
    for f in sorted(os.listdir(os.path.join(else_dir, shared_up))):
        if os.path.isfile(os.path.join(else_dir, shared_up, f)):
            shutil.copyfile(os.path.join(else_dir, shared_up, f), os.path.join(out, shared_tree, f))
    head = read_header(MANIFEST)
    with open(os.path.join(out, "manifest.txt"), "w") as f:
        f.write("# every box class of ELSE with a top-level source, written by census/inventory.py probe\n")
        for k, v in head:
            f.write("%-13s %s\n" % (k, v))
        f.write("\n")
        for c in rows:
            f.write(manifest_row(c) + "\n")
    print("inventory: %d classes in %s/manifest.txt" % (len(rows), out))


def read_header(path):
    head = []
    with open(path) as f:
        for ln in f:
            ln = ln.strip()
            if ln and not ln.startswith("#") and "|" not in ln:
                k, _, v = ln.partition(" ")
                head.append((k, v.strip()))
    return head


def manifest_flags():
    """{class: [flag, ...]}: the manifest's `ctorflag` lines, each class's flags in the file's order."""
    out = {}
    for k, v in read_header(MANIFEST):
        if k == "ctorflag":
            name, flag = v.split()[:2]
            out.setdefault(name, []).append(flag)
    return out


def heap_args_classes():
    """The classes whose descriptor has a `heap_args` line."""
    out = []
    for f in sorted(os.listdir(DESCRIPTORS)):
        with open(os.path.join(DESCRIPTORS, f)) as d:
            if any(ln.startswith("heap_args ") for ln in d):
                out.append(f[:-len(".desc")])
    return out


def heap_sr_classes():
    """The classes whose descriptor has a `heap_sr` line, with its value."""
    out = []
    for f in sorted(os.listdir(DESCRIPTORS)):
        with open(os.path.join(DESCRIPTORS, f)) as d:
            for ln in d:
                if ln.startswith("heap_sr "):
                    out.append((f[:-len(".desc")], int(ln.split()[1])))
    return out


def manifest_classes(path):
    names = []
    with open(path) as f:
        for ln in f:
            ln = ln.strip()
            if ln and not ln.startswith("#") and "|" in ln:
                names.append(ln.split("|")[0].strip())
    return names


def read_log(path):
    """{class: reason} of the generator's `externals: <class>: refused: <reason>` lines, and the set of classes it wrote."""
    refused, wrote = {}, set()
    with open(path, encoding="utf-8", errors="replace") as f:
        for ln in f:
            m = re.match(r"externals: (.+?): refused: (.*)$", ln.rstrip("\n"))
            if m:
                refused[m.group(1)] = clean(m.group(2))
                continue
            m = re.match(r"wrote .*/([^/]+)\.desc$", ln.rstrip("\n"))
            if m:
                wrote.add(m.group(1))
    return refused, wrote


def clean(reason):
    """A refusal reason without the run's own paths: a compiler message keeps the file name only."""
    reason = re.sub(r"(?<![^\s(])(?:/[^\s:/]+)+/([^\s:/]+)", r"\1", reason)
    return reason.replace("\t", " ").strip()


def inputs_text(else_dir, log):
    """census/inventory-inputs.tsv: what `table` reads of a pd-else checkout (`classes`) and of the generator's log
    (`read_log`), one line each: `class <name> <upstream source> <tree path or -> <setup> <role>`, `refused <name>
    <reason>`, `wrote <name>`, tab-separated."""
    refused, wrote = read_log(log)
    out = ["# what census/inventory.py table reads of a pd-else checkout and of the descriptor generator's log of the "
           "probe run, written by `inventory.py inputs` (README.md, \"The inventory\")"]
    for c in classes(else_dir):
        out.append("\t".join(("class", c["cls"], c["up"], c["src"] or "-", c["setup"], c["role"])))
    out += ["\t".join(("refused", name, refused[name])) for name in sorted(refused)]
    out += ["\t".join(("wrote", name)) for name in sorted(wrote)]
    return "\n".join(out) + "\n"


def read_inputs(path):
    """The classes, refusals and written descriptors of census/inventory-inputs.tsv (`inputs_text`), as `classes` and
    `read_log` give them."""
    rows, refused, wrote = [], {}, set()
    with open(path) as f:
        for n, ln in enumerate(f, 1):
            if not ln.strip() or ln.startswith("#"):
                continue
            p = ln.rstrip("\n").split("\t")
            if p[0] == "class" and len(p) == 6:
                rows.append(dict(cls=p[1], up=p[2], src=None if p[3] == "-" else p[3], setup=p[4], role=p[5]))
            elif p[0] == "refused" and len(p) == 3:
                refused[p[1]] = p[2]
            elif p[0] == "wrote" and len(p) == 2:
                wrote.add(p[1])
            else:
                sys.exit("inventory: %s:%d: not a `class`, `refused` or `wrote` line of its fields" % (path, n))
    return rows, refused, wrote


def table_text(rows, refused, wrote):
    """census/inventory.tsv from the classes (`classes`), the generator's refusals and written descriptors (`read_log`),
    manifest.txt, LOWERED, REFUSED_HERE and LEFT_OUT."""
    described = set(manifest_classes(MANIFEST))
    lines = ["\t".join(COLUMNS)]
    for c in rows:
        name = c["cls"]
        if name in described:
            outcome, reason = "described", "-"
        elif name in LOWERED:
            outcome, reason = "lowered by pdlang", LOWERED[name]
        elif c["role"] == "internal":
            outcome, reason = "not tried", "an internal class (no box of its own)"
        elif c["role"].startswith("alias"):
            outcome, reason = "not tried", "a second name of %s, made by its setup" % c["role"][len("alias of "):]
        elif c["src"] is None:
            outcome, reason = "not tried", "a sub-project (C++ or many files with their own libraries)"
        elif name in refused:
            outcome, reason = "refused", refused[name]
        elif name in REFUSED_HERE:
            outcome, reason = "refused", REFUSED_HERE[name]
        elif name in LEFT_OUT:
            outcome, reason = "not tried", LEFT_OUT[name]
        elif name in wrote:
            outcome, reason = "not tried", "described by the probe run, its manifest row not checked yet"
        else:
            outcome, reason = "not tried", "not in the probe run's log"
        lines.append("\t".join((name, c["up"], c["setup"], c["role"], outcome, reason)))
    return "\n".join(lines) + "\n"


def table_check():
    """census/inventory.tsv against what `table` writes from the committed inputs: each differing line named."""
    want = table_text(*read_inputs(INPUTS)).splitlines()
    with open(TABLE) as f:
        have = f.read().splitlines()
    if have == want:
        print("inventory: PASS (census/inventory.tsv is what `inventory.py table` writes from "
              "census/inventory-inputs.tsv and manifest.txt, %d classes)" % (len(want) - 1))
        return 0
    for ln in sorted(set(have) - set(want)):
        print("inventory: census/inventory.tsv has a line `table` does not write: %s" % ln, file=sys.stderr)
    for ln in sorted(set(want) - set(have)):
        print("inventory: census/inventory.tsv lacks a line `table` writes: %s" % ln, file=sys.stderr)
    if set(have) == set(want):
        print("inventory: census/inventory.tsv has the lines `table` writes in another order", file=sys.stderr)
    return 1


def read_table():
    with open(TABLE) as f:
        rows = [ln.rstrip("\n").split("\t") for ln in f if ln.strip()]
    if tuple(rows[0]) != COLUMNS:
        sys.exit("inventory: %s: its header is not %s" % (TABLE, "\t".join(COLUMNS)))
    return [dict(zip(COLUMNS, r)) for r in rows[1:]]


# Functions of Source/Shared's C files a refused class calls: the class's source alone does not define them.
SHARED_FUNCTIONS = {
    "Source/Shared/buffer.c": ("init_sine_table", "init_fade_tables", "init_cosine_table", "init_parabolic_table",
                               "init_gauss_table", "init_sinsqr_table", "read_sintab", "read_costab", "read_fadetab",
                               "interp_spline", "interp_lin", "interp_cubic", "interp_hermite", "interp_lagrange"),
    "Source/Shared/random.c": ("get_seed", "random_init", "random_get_id"),
    "Source/Shared/magic.c": ("else_magic_inlet_connection", "else_magic_setnan", "else_magic_isnan"),
}

# The classes that include Pd's internal headers m_imp.h and g_canvas.h (their source or a Source/Shared header it
# includes), which pdlang's externals/include did not have before it gave the externals runtime's own: the reason the generator gave
# each at that pdlang ("does not compile: ...: fatal error: <header>: No such file").
INTERNAL_HEADERS = {
    "m_imp.h": """allpass.2nd~ allpass.filt~ bandpass~ bandstop~ bl.imp2~ bl.imp~ bl.saw2~ bl.saw~ bl.square~ bl.tri~
        bl.vsaw~ cosine~ cusp~ dust~ eq~ fbsine2~ fbsine~ ffdelay~ formant~ formlet~ gaussian~ gbman~ gendyn~ henon~
        highpass~ highshelf~ ikeda~ impulse2~ impulse~ latoocarfian~ lfnoise~ lincong~ logistic~ lorenz~ lowpass~
        lowshelf~ mix~ moog~ numbox~ op~ paf~ pan.stereo~ pan2~ pan~ parabolic~ pdlink~ pimp~ pluck~ pulse~ quad~
        rampnoise~ randpulse2~ randpulse~ resonant~ saw2~ saw~ sine~ square~ standard~ stepnoise~ tabplayer~
        tabwriter~ tempo~ tri~ vosim~ vsaw~ wavetable~ width~ wt2d~ bicoeff colors else imp2~ imp~ wt~""".split(),
    "g_canvas.h": """blocksize~ brown~ del.in~ del.out~ nyquist~ scope~ sr~ streamout~ args buffer button
        canvas.active canvas.bounds canvas.edit canvas.gop canvas.mouse canvas.name canvas.pos canvas.setname
        canvas.vis canvas.zoom click closebang default dict.add dict.define dict dict.delete dict.get dict.has
        dict.keys dict.set dict.size dollsym fonts fontsize function initmess keyboard loadbanger message messbox
        messcoll metronome mouse nlist.append nlist.define nlist nlist.delete nlist.depth nlist.flat nlist.get
        nlist.insert nlist.iter nlist.len nlist.prepend nlist.set nlist.traverse note openfile pad pic popmenu
        properties receiver sender del~ lb""".split(),
}


def reason_group(reason):
    """A refusal reason as the summary groups it: the missing header of a compile error, a constructor failure without
    its posts, a list outlet without its lengths, a call into Source/Shared with the file that defines it."""
    m = re.match(r"does not compile: (\S+?):\d+:\d+: fatal error: ([^:]+): No such file", reason)
    if m:
        return "does not compile: needs %s" % m.group(2)
    if reason.startswith("constructor failed"):
        return "constructor failed"
    m = re.match(r"(outlet \d+ is a list outlet) whose length", reason)
    if m:
        return "a list outlet whose length is not one constant"
    m = re.match(r"calls (\w+)$", reason)
    if m:
        for path, names in SHARED_FUNCTIONS.items():
            if m.group(1) in names:
                return "calls %s (%s)" % (m.group(1), path)
    return reason


def doc():
    rows = read_table()
    counts = Counter(r["outcome"] for r in rows)
    roles = Counter("alias" if r["role"].startswith("alias") else r["role"] for r in rows)
    refusals = Counter(reason_group(r["reason"]) for r in rows if r["outcome"] == "refused")
    nottried = Counter(r["reason"] for r in rows if r["outcome"] == "not tried")
    out = []
    w = out.append
    w("# The inventory of ELSE's compiled classes")
    w("")
    w("Every class ELSE's C makes (`class_new` with a name, or a second name by `class_addcreator`), at pd-else")
    w("%s, with what this repository does with it. `census/inventory.tsv` has one row per class (its source, setup" % commit())
    w("function, role and outcome); this page is its summary, written by `python3 census/inventory.py doc` (README.md,")
    w("\"The inventory\"). No ELSE patch or box text is read: the table comes from ELSE's C and the descriptor generator.")
    w("")
    w("## Outcomes")
    w("")
    w("| Outcome | Classes |")
    w("|---|---:|")
    for k in ("described", "lowered by pdlang", "refused", "not tried"):
        w("| %s | %d |" % (k, counts.get(k, 0)))
    w("| all | %d |" % len(rows))
    w("")
    w("By role: %d box classes, %d alias%s (a second name of a class), %d internal classes (proxies and helper classes" % (
        roles.get("class", 0), roles.get("alias", 0), "" if roles.get("alias", 0) == 1 else "es", roles.get("internal", 0)))
    w("with no box of their own).")
    w("")
    w("## Described classes")
    w("")
    w("Each has its row in `manifest.txt` and its descriptor in `descriptors/`:")
    w("")
    w(", ".join("`%s`" % r["class"] for r in rows if r["outcome"] == "described") or "(none)")
    w("")
    w("## Refusals")
    w("")
    w("The generator's reasons, grouped (a compile error by the header it lacks), most common first:")
    w("")
    w("| Reason | Classes | Examples |")
    w("|---|---:|---|")
    for reason, n in sorted(refusals.items(), key=lambda kv: (-kv[1], kv[0])):
        ex = [r["class"] for r in rows if r["outcome"] == "refused" and reason_group(r["reason"]) == reason][:4]
        w("| %s | %d | %s |" % (reason.replace("|", "\\|"), n, ", ".join("`%s`" % e for e in ex)))
    w("")
    w("Reading them:")
    w("")
    w("- `s_stuff.h` is Pd's internal header of the MIDI and scheduler internals, which pdlang's `externals/include`")
    w("  does not have. Its `m_imp.h` and `g_canvas.h` are the runtime's own (pdlang's `externals/include`): the functions")
    w("  a class's connection test needs (`obj_findsignalscalar`, the connection traverser that ELSE's")
    w("  `Source/Shared/magic.c` walks, answered from the inlets the compiled patch connects) and a few canvas functions")
    w("  declared only, with `t_class` and `t_glist` opaque, so a source that reads a class's or a canvas's fields does")
    w("  not compile (`invalid use of undefined type`) and a call the runtime does not define is refused by its name. What")
    w("  became of each class those two headers held back is under \"Pd's internal headers\" below.")
    w("- A call into `Source/Shared` (the file is named in the row) is a function the class's source does not define. A")
    w("  manifest row has one source, and a second one would not admit these classes as the runtime stands:")
    w("  `Source/Shared/buffer.c` also calls Pd's array functions (`garray_*`), which the runtime does not define, and")
    w("  `Source/Shared/random.c`'s `get_seed` reads the wall clock (`time`).")
    w("- `calls free`, `malloc`, `realloc`: memory outside Pd's `getbytes`, which the runtime meters.")
    w("- `calls garray_class`: a class that reads a Pd table, which the runtime lets reach its table calls only when the")
    w("  manifest lists it on a `tables` line (README.md, \"The tests\"). `tabplayer~` and `tabwriter~` need more than")
    w("  that line: a bound name and `value_getfloat`, a writer at perform time (pdlang's docs/DESIGN-extrt-tables.md).")
    w("- The rest are the generator's own measurements: a crash or a failed constructor or `dsp` method under the runtime with")
    w("  no creation argument, a list outlet of several lengths, a signal inlet's scalar it cannot explain.")
    w("  `fdn.rev~`, refused by the generator's run over every class with the runtime's post (`heap full (33554448 bytes")
    w("  requested)`: its constructor mallocs 2^size floats, `-size 23` by default, 32 MiB, past the runtime's 8 MiB")
    w("  heap), is described from the vector `-size 16`: the manifest's two `heappow2` lines give the defaults and")
    w("  bounds its source reads (`-size n` clipped to 16..30, `-max m` raised to 4) and the values the generator")
    w("  measures the grid of both flags at (`-size` 16, 17, 18; `-max` 16, 256, 1024), which its descriptor's")
    w("  `heap_pow2` line (format 9) fits exactly at 48 and 96 kHz: 4 x 2^n + 28 x m + 112 bytes, with the runtime's block")
    w("  headers. Its `heap_ctor` is the line's sum at the defaults, 33583216 bytes, and its `upto` the runtime's heap,")
    w("  8388608 bytes: pdlang builds up to `-size 20` at the default `-max` (`pel_fdn_16`, `pel_fdn_20`, and")
    w("  `pel_fdn_msg` with `-max 16` and floats into its `time` and `damping` inlets) and refuses the bare box and")
    w("  `-size 21` by name (`pel_fdn_refused_bare`, `pel_fdn_refused_21`). Its constructor never moves past `-exp`, so")
    w("  its loop over the creation atoms never ends, in Pd too: the manifest's `ctorhang` line has the generator measure")
    w("  that (the constructor still running after 10 s), its `flags` line's `-exp hangs` entry has pdlang refuse the")
    w("  flag by name (`pel_fdn_refused_exp`), and its `exp` message sets the mode. The native build's `t_int` is 8")
    w("  bytes, wasm32's and thumbv7em's 4, so the rule measured natively is an upper bound there.")
    w("  `xmod~`, whose perform routine reads Source/Shared/buffer.c's sine table (`read_sintab`) and whose setup never makes")
    w("  it (`init_sine_table`, which `fm~`, `pm~`, `rotate~`, `xgate~` and others call in theirs), is described: the")
    w("  manifest's `needs xmod~ init_sine_table` line has the generator make the table before its setup, and its")
    w("  descriptor's `needs` line names the function and the 27 classes of the manifest whose code calls it. ELSE's build")
    w("  links every class into one library (`else_shared`, CMakeLists.txt), so in Pd a box of one of them makes the table")
    w("  for `xmod~`, and a lone `xmod~` reads a null table and crashes: pdlang builds it beside a box of such a class")
    w("  (`pel_xm_fm`, `pel_xm_args`) and refuses a patch with none by name (`pel_xm_refused_alone`). Its main inlet,")
    w("  like `fm~`'s and `pm~`'s, is a `CLASS_MAINSIGNALIN` field the constructor sets to the first frequency: unconnected,")
    w("  it reads that frequency in Pd and in pdlang's build (`pel_mi_xmod`, `pel_mi_fm`, `pel_mi_pm`).")
    w("  `xgate~` and `xselect~`, refused before for a list outlet the `sends` measurement does not cover, are described: their")
    w("  status list (`<channel> 0`, sent from the perform routine when a channel's fade ends) is measured from the")
    w("  perform routine (pdlang's docs/DESIGN-externals.md 2.7), and a box of two channels or more is refused by name")
    w("  (their rows are their own: OWN_ROWS below).")
    w("")
    w("## Pd's internal headers")
    w("")
    w("The classes whose source, or a `Source/Shared` header it includes, includes Pd's `m_imp.h` (%d, 71 of them" %
      len(INTERNAL_HEADERS["m_imp.h"]))
    w("through `magic.h`) or `g_canvas.h` (%d, through `nlist.h`, `dict.h`, `del.h` or their own source), which pdlang's"
      % len(INTERNAL_HEADERS["g_canvas.h"]))
    w("`externals/include` did not have, and their outcome with the runtime's own headers, grouped (\"held out\" is a")
    w("described class whose row is not exact, \"no row\" one pdlang does not build: \"The tests\" has each reason):")
    w("")
    w("| Header | Outcome | Classes |")
    w("|---|---|---|")
    sys.path.insert(0, os.path.join(ROOT, "scripts"))
    import gen_probes
    import gen_suite
    by = {r["class"]: r for r in rows}
    held = {c for c in by if by[c]["outcome"] == "described" and gen_probes.row_name(c) in gen_suite.HELD_OUT}
    for header, names in INTERNAL_HEADERS.items():
        groups = {}
        for c in names:
            r = by[c]
            if r["outcome"] == "described":
                what = "no row" if c in no_row(gen_probes) else "held out" if c in held else "described, its row exact"
            else:
                what = "%s: %s" % (r["outcome"], reason_group(r["reason"]))
            groups.setdefault(what, []).append(c)
        for what, cs in sorted(groups.items(), key=lambda kv: (-len(kv[1]), kv[0])):
            w("| `%s` | %s | %s |" % (header, cell(what), ", ".join("`%s`" % c for c in cs)))
    w("")
    w("## Not tried")
    w("")
    w("| Reason | Classes |")
    w("|---|---:|")
    for reason, n in sorted(nottried.items(), key=lambda kv: (-kv[1], kv[0])):
        w("| %s | %d |" % (reason, n))
    w("")
    out += tests_section()
    return "\n".join(out)


# The worker hours (wall time) the ELSE work has taken: the library's first part, its tests,
# pdlang's generic fixes that lifted the held-out and row-less classes, the runtime's error prefix with the method rows, and
# the generator's last-argument inlet scalar with the runtime's allocator and further objects, and the shared sources with
# the runtime's setup pool, `time` and larger default pools, the suite's shared sources with the rows of their callers, and
# the constructor's own inlet scalars with the classes they admit, a float into such an inlet with the larger heap, and
# a C external's bang outlet with the classes it admits, rand.hist's drawing row, the library prefix, `args`,
# `default`, the libm and compiler-runtime symbols the generator allows with the classes they admit, and the clock of a
# class seeded from it with no `seed` method (moog~).
WORKER_HOURS = (("the library's first part", 0.45), ("the tests", 0.4), ("pdlang's generic fixes and their rows", 1.2),
                ("the runtime's error prefix, separate's row and the method rows", 0.5),
                ("the last-argument inlet scalar, the runtime's allocator and further objects, and their 17 rows", 1.0),
                ("pdlang's shared sources (a manifest's `shared` lines, followed per section by the generator), the "
                 "runtime's setup pool, its `time` that reads 0 and its 4 MiB heap and 1 MiB object pool, "
                 "ext_pool_check's per-class known lines, 37 classes described and 3 rows", 2.4),
                ("the compliance suite's shared sources of a row's classes (`ORACLE_SHARED`) and the 29 rows of the "
                 "classes that call them, a random one seeded by its `seed` method, and a tests/lib row linking them",
                 0.75),
                ("pdlang's inlet scalar the constructor alone knows (`<inlet>=ctor`, filled by the runtime) and the 6 "
                 "classes it describes, with their 12 rows", 0.7),
                ("a float into that inlet (the runtime's write of its scalar) and its 2 rows, the runtime's 8 MiB heap and "
                 "filterdelay~ it describes, and the four classes that stay refused", 0.9),
                ("pdlang's bang outlet of a C external (`c:bang`, sent as a bang on the queue), the rows of chance and "
                 "tempo it lets through and rand.u's and rand.hist's bang outlets printed", 0.5),
                ("rand.hist's row (a histogram set at load and drawn by bangs, both outlets printed), the result "
                 "written for the operator, and pm6~ left out: its 9 signal lets are past the arm runtime's 8 and "
                 "else-ext measures every manifest class on arm", 0.35),
                ("pdlang's library prefix (`else/<class>` is ELSE's class, 2 rows with the oracle's prefix creators) "
                 "and a C external's load-time `loadbang` call (the runtime's LB_* defines): lb and loadbanger described "
                 "with 4 rows, initmess described, refused for its `anything` outlet", 1.2),
                ("`args` lowered by pdlang's loader (no descriptor: args.c linked into the oracle) and its 4 rows",
                 1.0),
                ("`default` lowered by pdlang's loader (no descriptor: default.c linked into the oracle), its 4 rows, "
                 "and `make check` holding docs/INVENTORY.md to the table", 1.0),
                ("the generator's libm and compiler-runtime symbols (fmin, remainder, cexpf, __divsc3, __mulsc3): the "
                 "seven bl.* classes (blep.h vendored), gendyn~ and vosim~ described with their 18 rows, bl.imp~'s, "
                 "bl.imp2~'s and bl.vsaw~'s driven at a positive frequency, and a tests/lib row of vosim~ and gendyn~",
                 0.75),
                ("lb and loadbanger lowered by pdlang's desugaring (the outlet count, `-init` in Pd's init walk, "
                 "`-fin` after the load walk), a C external's missing outlet dropped with a warning, and 7 rows", 1.5),
                ("initmess, sr~ and nyquist~ lowered by pdlang's desugaring (initmess at LB_LOAD into the message of "
                 "its arguments, sr~ / nyquist~ at LB_INIT into samplerate~ and ELSE's float arithmetic), their "
                 "refusals by name, and 9 rows", 1.1),
                ("message lowered by pdlang's desugaring to a vanilla message box and click dropped with a "
                 "never-fires warning (no descriptors: message.c and click.c linked into the oracle), their refusals "
                 "by name, and 5 rows", 1.0),
                ("var and canvas.edit lowered by pdlang's loader (no descriptors: var.c and canvas.edit.c linked into "
                 "the oracle), their refusals by name, and 10 rows", 1.0),
                ("receiver and sender with creation names lowered by pdlang's loader (no descriptors: receiver.c and "
                 "sender.c linked into the oracle), their refusals by name, and 17 rows", 0.8),
                ("dollsym lowered by pdlang's loader and control layer (no descriptor: dollsym.c linked into the "
                 "oracle), its refusals by name, and 6 rows", 1.5),
                ("format lowered by pdlang's control layer (no descriptor: format.c linked into the oracle), its "
                 "refusals by name, and 8 rows", 2.0),
                ("canvas.setname lowered by pdlang's control layer (no descriptor: canvas.setname.c linked into the "
                 "oracle), its refusals by name, and 7 rows", 0.6),
                ("the runtime's `obj_list` (Pd's list rule) and pluck~ it describes, with 3 rows and the 4 refused "
                 "ones of its list trigger and `-in` flag", 0.85),
                ("pdlang's call of a float or list into a main signal inlet whose scalar is the constructor's: "
                 "pluck~'s list, float and midi trigger rows exact, and `check-inventory` regenerating the table from "
                 "the inputs it read of the ELSE checkout and the generator's log, committed", 0.55),
                ("pm6~ measured and left out: the generator describes 64 of its 66 methods (pan5 and pan6 dropped); "
                 "with that limit lifted its class row and two method rows are exact, and its free signal inlets "
                 "read 0 where Pd's read its constructor's 1", 1.0),
                ("pm6~ described with all 66 methods (pdlang's generator holds 256 a class and refuses a setup past "
                 "them) and its inlet scalars, with pm2~'s, pm4~'s, fold~'s and wrap2~'s (the probe vectors cut to the "
                 "arguments a constructor takes): pel_m_pm6_free back in the family, and 4 rows of their free inlets", 1.0),
                ("proxy inlets in pdlang's runtime (an inlet to an object the instance owns forwards its messages): "
                 "op, pack2 and selector lowered with 5 pel_v_* rows and pel_c_op, pel_c_pack2, changed described "
                 "with 2 refused rows, lace and merge refused by their list outlets", 1.5),
                ("the generator's repeated probe and a bang outlet described by what it sends: changed's right outlet "
                 "`c:anything`, and its refused row", 0.5),
                ("moog~'s row measured: the class has no `seed` method, so `get_seed` seeds its noise from the wall "
                 "clock and vanilla Pd's renders differ from each other second to second, and the suite's clock0.c "
                 "(a `time` reading 0, as pdlang's runtime's) linked into both builds makes pel_s_moog exact", 0.5),
                ("the generator's vectors with symbol atoms: pluck~'s `-in`, lb's and loadbanger's `-init` / `-fin` "
                 "and initmess's `-2.5 foo` probed, pel_s_pluck_refused_in pinned to the variadic table's other lets", 1.0),
                ("pdlang's unit with a clock and only signal outlets: ffdelay~ described with its 4 rows, its clock "
                 "firing measured (Pd's DSP re-sort makes its output two channels, which the runtime has not), and "
                 "ramp~ kept refused for its message outlet beside them", 1.0),
                ("pdlang's `multiout` descriptor line (the shapes Pd makes multichannel, probed for a class the "
                 "manifest lists): ffdelay~'s two-time creation and `time` lists refused by name with 3 rows, its "
                 "two-time box with a signal into its right inlet exact, and a probe of every class for those shapes", 0.75),
                ("the 59 other classes of that probe listed under `multiout` (oscillators' and noises' lists, filters' "
                 "coefficient lists, formant~'s, paf~'s and vosim~'s `cf` / `bw`, tempo~'s lists, get~'s, mtx.mc~'s "
                 "and op~'s creation arguments), refused by name with 6 rows and their one-atom shapes exact with 6, "
                 "and a probe of every class for the shapes a float's value makes multichannel", 0.6),
                ("the `multiout` line's value entries (a creation atom's `arg<i>`, a method's first atom's `v:`, their "
                 "own `vunconnected` condition): the 19 classes whose `ch`, `n`, `outs` or float sets their channels "
                 "listed, repeat~'s, group~'s, xgate.mc~'s and mtx.mc~'s creation values with them, refused by name "
                 "with 7 rows and their value-1 shapes exact with 3", 1.4),
                ("the `letvalues` line and the argument-count vectors: a probe of every described class for the lets "
                 "a creation value or the argument count sets, the 18 and 6 classes it found refused by name at "
                 "those shapes with 22 rows", 0.6),
                ("the `letvalues` ranges: each atom measured on a grid of values, the 18 lines written as ranges, "
                 "`xfade~ 0`, `xfade~ 1.5` and `rotate~ -1` exact and `xfade~ 2.5` refused with 4 rows", 1.1),
                ("rand.hist's negative weights measured in vanilla Pd (its crashes and their rule), `rand.hist 1 -1` "
                 "exact with 1 row, and the creation-value lets survey kept as the generator's `--survey`", 1.0),
                ("pdlang's suite building a row's classes with the runtime's clock (`-Dtime=pdlang_ext_time`), "
                 "clock0.c linked into the oracle alone (`ORACLE_ONLY`), the header check taking `setup_<class>`, and "
                 "2 rows: moog~ unseeded beside a seeded white~, and a tests/lib row of comb.filt~", 1.0),
                ("names computed once at load folded by pdlang's control layer: a nameless `value` named by `dollsym` "
                 "and its count named into a nameless `s` through `makefilename` and `dollsym`, and a nameless `s` "
                 "named by `format` through a `-local` `sender` / `receiver` pair, with 2 rows", 0.7),
                ("a `receiver` with a box wired into it lowered by pdlang's control layer: one symbol once at load "
                 "binds its name at that load point (a `format`'s, a `symbol` box's, a constant beside a creation "
                 "name a send reaches before the bind), a second refused by name, with 4 rows", 0.9),
                ("a `receiver` named at load in two instances of one module through a shared `value`'s count: "
                 "pdlang's walk of the load takes only the arm of a test the load's own values decide, with 1 row",
                 1.0),
                ("a `receiver` re-bound by `symbol` messages at load or while the patch runs, over the names the "
                 "run-time queue bounds, first in the new name's bus: 3 refused rows built and 6 new ones, 2 of them "
                 "refused by name (an open set, a shared name)", 0.5),
                ("a `receiver` re-bound by lists of one or two names, emptied by `clear` and asked for its names by "
                 "`bang`, at load or while the patch runs, in two name slots: 3 refused rows built and 8 new ones, "
                 "3 of them refused by name (each list ELSE posts an error for)", 1.0),
                ("two or more `receiver`s bound to one name after creation, ordered by their binds while the patch "
                 "runs: 1 refused row built and 5 new ones, 2 of them refused by name (a nameless `value`'s name, "
                 "more than 8 slots)", 1.5),
                ("the externals runtime's in-place shrink and its undone method calls, with mov.avg~'s shrinking "
                 "`size`: 1 new row and its -extlib rows", 0.8),
                ("the externals runtime's getbytes with malloc's header for a manifest's `getbytes-header` class, "
                 "so limit reallocs its getbytes block: limit's descriptor (its header unit and a 1,024-byte "
                 "`heap_msg`), 1 new row and its -extlib rows", 1.0),
                ("a run-time `size` into mov.avg~ past pdlang's heap minimum: dropped in its -extlib rows and served "
                 "with a larger host heap (pdlang's `HOST_HEAP`), 2 new rows of one patch and their -extlib rows",
                 0.75),
                ("the float creation atoms that size the heap (pdlang's `heap_args` descriptor line): a measured census "
                 "of the described classes, 14 classes' manifest vectors and descriptors, op~'s `heap_ctor`, 3 new rows "
                 "and their -extlib rows", 1.5),
                ("a heap that grows with the sample rate with no creation atom (pdlang's `heap_sr` descriptor line): "
                 "the 8 classes' descriptors measured at 48, 96 and 192 kHz, 2 new rows and their -extlib rows", 1.0),
                ("pdlang's table registry (a class's `tables creation` descriptor line, the runtime's `garray_*` over "
                 "the patch's tables and its `fprintf`): tabreader~ and tabreader described with 9 rows, 4 of them "
                 "refused by name, and a tests/lib row of tabreader~", 1.1),
                ("conv.filt~ described over the table registry with 7 rows, 1 of them refused by name, and a tests/lib "
                 "row; each table registered where Pd makes it among the constructors, with 2 rows of a reader made "
                 "before its table", 0.55),
                ("each table placed among the constructors by its own `#X array` record (several arrays of a graph, a "
                 "graph beside an empty sub-patch, two canvases deep or in an abstraction), with 6 rows", 0.45),
                ("shaper~, wavetable~ and wt~ described over the table registry (a `tables` line's channel, `ch` for "
                 "tabreader~ and tabreader, and the `multiout` line's `f:-mc` entry) with 17 rows, 3 of them refused "
                 "by name, and a tests/lib row of shaper~", 0.65),
                ("wt2d~ described over the table registry with 10 rows, 3 of them refused by name (its `n` by "
                 "pdlang's refusal of a method that reads an argument Pd does not pass), and a tests/lib row; a "
                 "tests/lib row of bl.saw~, its wasm32 row judged within a measured tolerance (pdlang's "
                 "`EXT_LIB_WASM32_TOL`); ext_pool_check making an instance of every class", 0.75),
                ("tabreader's control row kept to indices below its table's last point (its spline mode reads the "
                 "point after), sort described with 2 rows, 1 of them refused by name (a list of several floats), "
                 "and closebang refused (its descriptor has no inlets)", 0.80),
                ("pdlang's class with no inlet (an empty `inlets` line, CLASS_NOINLET: its load-time `loadbang` call "
                 "and a connection into it refused by name): closebang described with 3 rows, 1 of them refused, and "
                 "tabreader's spline row kept below its table's last point", 0.70),
                ("pdlang's `close_sends` descriptor line (the `loadbang` call with LB_CLOSE, measured on the object "
                 "itself): closebang refused by name in a sub-patch or an abstraction, with 2 rows", 0.65),
                ("pdlang's messages sent from a perform routine (run at the tick end through the instance's perform "
                 "target, into control boxes, a print or a delay; any other box refused by name): adsr~, asr~ and "
                 "susloop~ with 4 rows of their own, envgen~ refused by its clock, with 2 refused rows", 1.1),
                ("pdlang's clock that sends beside a signal outlet (its firing queued at the next tick start, its "
                 "messages its outlet's downstream; the main inlet's float a call): ramp~ and envgen~ lowered with 8 "
                 "rows of their own, envgen~'s sustain point left without a row", 0.85),
                ("pdlang's `leaks` descriptor line (format 7, measured from a manifest's `leak` lines: a call that "
                 "takes a heap block it never frees once a creation flag or a message turns that on) and the "
                 "runtime's inert instance after a call it could not undo: envgen~'s sustain point refused by name "
                 "with 3 rows", 0.85),
                ("the generator's list outlet sent from a perform routine (its length measured from the routine) and "
                 "a failed constructor's refusal holding the runtime's post: xgate~ and xselect~ described with 4 rows, "
                 "2 of them refused by name, fdn.rev~ and xmod~ refused with their causes measured", 0.4),
                ("pdlang's `needs` descriptor line (format 8, measured from a manifest's `needs` line: a class reading "
                 "what only other classes' code makes): xmod~ described with 4 rows, 2 of them refused by name, and "
                 "fdn.rev~'s heap over its two flags read from its source", 0.45),
                ("pdlang's unconnected main signal inlet of a C external read from its CLASS_MAINSIGNALIN field: "
                 "xmod~, fm~ and pm~ at their creation frequency with 3 rows, and what fdn.rev~'s heap rule takes "
                 "written down", 0.20),
                ("pdlang's `heap_pow2` descriptor line (format 9, measured from a manifest's `heappow2` lines: a flag's "
                 "float as a power of two beside a second flag's line, with their defaults and bounds) and the `flags` "
                 "line's `hangs` entry (a manifest's `ctorhang` line): fdn.rev~ described with 6 rows, 3 of them "
                 "refused by name", 1.60),
                ("an `lb -init` inside an abstraction whose bang ends in an inlet that only stores, inside the "
                 "instance, lowered by pdlang's desugaring (insert.pd's init into `list split $1` and `list prepend`), "
                 "with 4 rows, 1 of them refused (a hot inlet)", 0.95),
                ("a C external's outlet that stores into a cold inlet beside a nameless `s` named at load by "
                 "`makefilename`, lowered by pdlang's run-time queue (the state the outlet writes is any value to "
                 "the names' interval analysis), with 3 rows, 1 of them refused (an outlet that starts a `del`)",
                 0.45),
                ("the seven control classes of one `letvalues` entry listed under `letshapes` (pdlang's per-value "
                 "lets: shift, robin, router, selector, listspread, delace and unmerge built at the values of their "
                 "descriptors' rows), with 12 rows, 2 of them refused (a list into `unmerge 3`, `router 9`), and 4 "
                 "refused rows built", 0.50),
                ("the eleven signal classes of one `letvalues` entry listed under `letshapes` (pdlang's per-value "
                 "lets for units: xfade~, rotate~, select~, unmerge~, xgate2~, xselect2~, pan~, autofade~, "
                 "autofade2~, xgate~ and xselect~ built at the values of their descriptors' rows), with 16 rows, 1 of "
                 "them refused (`select~ 9`), and 12 refused rows built", 0.50),
                ("the 17 classes that send the list they got listed under `listsends` (pdlang's arms of a list call "
                 "from the descriptor's rule: unmerge, delace, sort, routeall and 13 one-outlet classes), with 15 "
                 "rows, 2 of them refused (a fed group size, `loop`), and 2 refused rows built", 0.30),
                ("`quantizer` listed under `listsends` (its empty list sends the empty list) and pdlang's post of an "
                 "outlet message no arm takes, with 2 rows (`quantizer`'s bang, `sort`'s bang after a list)", 0.65),
                ("`op` listed under `listsends` (a float or a list sends max(L, k) atoms) and pdlang's heap of the "
                 "buffer it grows, with 4 rows, 1 of them refused (its right inlet fed)", 0.45),
                ("`slice` vendored and listed under `listsends` (pdlang's rule `split`: a list cut in two at a count, "
                 "the generator's negative counts), with 5 rows, 1 of them refused (its count inlet fed)", 0.4),
                ("`float2bits` listed under `outshapes` (pdlang's shape arms matching each message's selector, the "
                 "runtime's atom hook `pdlang_ext_call_a`, the generator's measured shapes), with 4 rows", 1.75),
                ("`factor` and `listspread` listed under `outshapes` (the manifest's `outprobes` floats measuring "
                 "factor's lists of each length and a bang from each of listspread's outlets, a `letshapes` row's own "
                 "`outshapes`, pdlang's shape arms of a box's row), with 6 rows", 0.65),
                ("`symbol2any` listed under `outshapes` and `symatoms` (the generator's `(s)` selector, a slot "
                 "admitted by its outlet's shapes, pdlang's given-selector arm and sorted symbol index, plain names "
                 "echoed), with 7 rows, 3 of them refused (a space, `float`, `inf`)", 0.95),
                ("`break` listed under `echoparts` and `symatoms` (pdlang's arm per part of a call's message, a bang "
                 "and a list into an `anything` method, the generator's measured parts), with 8 rows, 2 of them "
                 "refused (ten names after the selector, a run-time symbol)", 0.65),
                ("`hot` described and `limit` given its messages with names, both listed under `stored` (the runtime's "
                 "pointer methods, its proxies made before a box's object and its clocks' atom hook, pdlang's arm per "
                 "message a box can keep, the generator's measured line), with 12 rows, 1 of them refused (a name made "
                 "from a number)", 0.75),
                ("`robin`, `router` and `changed` listed under `echoparts`, `changed` under `stored` too (whole "
                 "messages, every outlet of a box of any size, what a bang sends of the messages either inlet kept), "
                 "with 25 rows, 1 of them refused (a run-time symbol), and 2 refused rows built", 0.8),
                ("`delace`, `unmerge` and `listspread` listed under `symatoms` (names in a list placed by the rule of "
                 "the class's `listsends` line, the generator's probes of it, a heap rule over run-time atoms), with "
                 "16 rows, 1 of them refused (a run-time symbol)", 1.5),
                ("`slice` listed under `symatoms` and `routeall` under `echoparts` and `symatoms` (a message with names "
                 "sent on whole beside its `listsends` line, a creation atom that is a name, Pd's post for a word with "
                 "names after it), with 18 rows, 1 of them refused (a run-time symbol)", 0.5),
                ("`chance~`, `match~`, `chance`, `routeall` and `pack2` listed under `tablelets` (the lets, heap, "
                 "proxies and sends of each argument count), with 21 rows, and 5 refused rows moved to more arguments",
                 0.8))
# The forms of lb / loadbanger (docs/INVENTORY.md, "The tests"): (form, its rows or why pdlang refuses it).
LB_FORMS = (
    ("`[lb]`, `[lb N]`, `[loadbanger N]` (N truncated, clipped to 1..64)",
     "exact: `pel_c_lb`, `pel_c_loadbanger`, `pel_h_lb_order`, `pel_h_loadbanger`, `pel_i_lb_n`, `pel_i_loadbanger_n`, "
     "`pel_i_args_lb2` (into `args`); a connection from an outlet past N is dropped with a `dropped-connection` warning"),
    ("`-init`, `-init N` in the root file and its sub-patches", "exact: `pel_i_init_root`"),
    ("`-init` inside an abstraction, its bang staying inside the instance", "exact: `pel_i_init_abs`"),
    ("`-init` inside an abstraction, its bang ending in an inlet inside the instance that only stores (the right "
     "inlet of `f`, `list split`, `list prepend`, ...), read later by the parent's message",
     "exact: `pel_ic_f`, `pel_ic_lsplit`, `pel_ic_insert` (`insert.pd`'s init: `else/lb -init` into `else/args`)"),
    ("`-init` inside an abstraction, its bang reaching a box outside the instance (an outlet into the parent) or a "
     "send to a receiver outside it, or a send named at run time",
     "refused: Pd sends LB_INIT before the parent's connections and later boxes exist, which pdlang does not model "
     "(`pel_i_refused_init_out`; through a `[f]`'s hot inlet, `pel_ic_refused_hot`)"),
    ("`-fin`, `-fin N`", "exact: `pel_i_fin` (beside `[loadbang]`s and a `[del 0]`)"),
    ("a third argument, a symbol after the count, a symbol other than `-init` / `-fin`",
     "refused: ELSE's constructor posts \"[loadbanger]: improper args\" and creates no box"),
)
# The forms of initmess, sr~, nyquist~, message and click (docs/INVENTORY.md, "The tests"): (form, its rows or why pdlang
# refuses it).
INIT_FORMS = (
    ("`initmess` with a float, a list, a selector with atoms, a lone selector, `,` and `;` parts, no arguments, "
     "among `[loadbang]`s", "exact: `pel_j_im_order`, `pel_j_im_parts`, `pel_c_initmess`"),
    ("`initmess` inside an abstraction, `$` arguments the instance's, its output into the parent",
     "exact: `pel_j_im_abs`"),
    ("a bang into `initmess` (from `loadbang`, `lb`, `bng`, `metro`, `del`, `bang`, a trigger's `b` or `[bang(`)",
     "exact: `pel_j_im_bang`, `pel_c_initmess`"),
    ("`sr~` / `nyquist~` bare, `-khz`, `-ms`, `-sec` (`-khz -sec` is `-ms`), `else/` prefixed, a bang into it",
     "exact: `pel_j_sr`, `pel_j_ny` (inside an abstraction, printing inside it)"),
    ("`sr~` inside two abstraction instances beside a root `lb -init` and `[loadbang]` (Pd's LB_INIT order)",
     "exact: `pel_j_sr_abs`"),
    ("`sr~` / `nyquist~` in the root file", "lowered by the desugaring; pdlang's driver knows the prefixed class "
     "there, and the bare one with a descriptor of this library on `--ext-path`"),
    ("`sr~` / `nyquist~` inside an abstraction, its output reaching the parent",
     "refused: Pd sends LB_INIT before that connection exists (`pel_j_refused_sr_out`)"),
    ("a message into any of the three that may be more than a bang (`hz`, `khz`, `ms`, `sec`, `click`, a float)",
     "refused: their other methods and Pd's \"no method\" post are not lowered"),
    ("a `[value]` name argument of `sr~` / `nyquist~`; a float or a third argument to `sr~`",
     "refused: `value_setfloat` on each output is not lowered; the constructor posts \"improper args\""),
    ("`sr~` / `nyquist~` in a canvas resampled by a `block~` / `switch~`",
     "refused: its `dsp` method outputs the canvas's rate again when DSP starts"),
    ("an `initmess` `;` part to a name no `[r]` holds, an argument holding a `$` that is not the instance's",
     "refused: the C sends to a name only when something holds it; a message box reads a `$` at message time"),
    ("`message` (`else/message`, the bare name) with a float, a list, a selector with atoms, `bang`, no arguments "
     "(a bang), bangs from `loadbang` and a trigger's two `b` outlets", "exact: `pel_k_msg`"),
    ("`message` with `,` and `;` parts, banged twice", "exact: `pel_k_msg_parts`"),
    ("`message` inside an abstraction, `$` arguments the instance's, its output into the parent",
     "exact: `pel_k_msg_abs`"),
    ("a message into `message` that may be more than a bang (`anything`, `click`, a float), a connection into its "
     "right inlet; its `;` parts and arguments as `initmess`'s",
     "refused: the stored message replaced (`anything`, the right inlet's proxy) is not lowered "
     "(`pel_k_refused_msg_in`)"),
    ("`click` (`else/click`, the bare name, `click 1`) beside a `[loadbang]`",
     "exact: `pel_k_click` (the box and its connections dropped with a `never-fires` warning; what only it feeds "
     "stays and never fires)"),
    ("`click` in a patch with a send to a canvas name (`[s pd-...]`, a `; pd-...` part)",
     "refused: a `click` message to a canvas bangs its `click` boxes"),
)
# The creation-argument vectors of manifest.txt holding a symbol atom, and the vectors left out (docs/INVENTORY.md,
# "The tests"): (class and vectors, what the descriptor and the rows say).
SYMBOL_VECTORS = (
    ("`pluck~`: `-in`",
     "its descriptor's `variadic` table has the row `[-in] in s s s s s out s` (a fifth signal inlet, the noise that "
     "excites the string) beside `[-]` and `[0 400 3000]`, the `inlets` / `outlets` lines' lets; refused: an instance "
     "whose lets are a row other than those lines is not lowered (`pel_s_pluck_refused_in`)"),
    ("`lb`: `2`, `-init`, `-init 2`; `loadbanger`: `2`, `-init`, `-fin 2`",
     "a `variadic` table of rows of distinct kinds; the desugaring replaces each box (the forms above), so the table "
     "changes no build. Their outlets follow argument 0's value (`lb 3` has three, the `[2]` row two), which a row "
     "of the table cannot say: pdlang lowers them by the desugaring, never by their descriptor"),
    ("`initmess`: `-2.5 foo`",
     "a float before a symbol keeps the heap rule of the float vectors (`count * 16`). The messages whose first atom "
     "is a symbol measured beside them (`bar`, `foo 1 2`, `symbol x`: 16, 32 and 16 bytes for 1, 3 and 2 atoms) fit "
     "no heap rule with them, so those vectors stay out; the desugaring does not call its C"),
    ("`order`: `3`, left out",
     "its lets do not change, but its list outlet's length follows the argument (2 atoms with none, 4 with `3`): "
     "the generator refuses the class with that vector (a list outlet of one constant length only)"),
)
# The shapes of ffdelay~, the class manifest.txt lists under `multiout` (docs/INVENTORY.md, "The tests"): (form, its
# rows or why pdlang refuses it).
MULTIOUT_FORMS = (
    ("`ffdelay~` with no or one float creation argument, a one-atom `time`, `set`, `size`, `freeze`, `clear`, a float "
     "into its right inlet", "exact: `pel_s_ffdelay`, `pel_m_ffdelay_time_metro`, `pel_m_ffdelay_freeze_clear`, "
     "`pel_m_ffdelay_size_time`"),
    ("`ffdelay~` with two or more float creation arguments and a signal into its right inlet",
     "exact: `pel_w_ffdelay_sig2` (Pd's channel count is then that signal's, one)"),
    ("`ffdelay~` with two or more float creation arguments (`-samps` and `-size`'s value among them) and no signal "
     "into its right inlet", "refused: Pd's output has one channel per delay time, pdlang's signals one (the "
     "descriptor's `multiout` line `args=1`; `pel_w_ffdelay_refused_args`). `-size <f>`'s value counts, so "
     "`ffdelay~ -size 100 10` is refused though Pd's has one channel"),
    ("a `time` message of two or more atoms that reaches `ffdelay~` with no signal into its right inlet, from a "
     "message box or at run time", "refused: Pd's output then has one channel per atom (`m:time=1`; "
     "`pel_w_ffdelay_refused_time`, `pel_w_ffdelay_refused_rtime`), even where a float into the right inlet or a "
     "one-atom `time` would bring it back to one"),
    ("a one-atom `list` into an oscillator or noise whose `list` sets its frequencies (`cosine~`, `cusp~`, `dust~`, "
     "`fbsine2~`, `gaussian~`, `gbman~`, `henon~`, `ikeda~`, `impulse~`, `impulse2~`, `latoocarfian~`, `lfnoise~`, "
     "`lincong~`, `logistic~`, `lorenz~`, `parabolic~`, `pimp~`, `pulse~`, `quad~`, `rampnoise~`, `randpulse~`, "
     "`randpulse2~`, `saw~`, `saw2~`, `sine~`, `square~`, `standard~`, `stepnoise~`, `tri~`, `vsaw~`, `imp~`, `imp2~`, "
     "the seven `bl.*`, `gendyn~`; `formant~`, `paf~`, `vosim~` too)", "exact: `pel_w_saw_list1`"),
    ("a `list` of two or more floats into one of those with no signal into its left inlet, from a message box or at "
     "run time", "refused: Pd's output then has one channel per frequency (`unconnected=0 m:list=1`; "
     "`pel_w_saw_refused_list`); with a signal into the left inlet Pd's channel count is that signal's, one. "
     "`formant~`'s, `paf~`'s and `vosim~`'s `m:list=1` is refused whatever reaches their signal inlets"),
    ("a one-atom `freq`, `reson`, `slope`, `db`, `attack` or `decay` into a filter (`allpass.2nd~`, `allpass.filt~`, "
     "`bandpass~`, `bandstop~`, `eq~`, `formlet~`, `highpass~`, `highshelf~`, `lowpass~`, `lowshelf~`, `moog~`, "
     "`resonant~`)", "exact: `pel_w_bandpass_freq1`"),
    ("one of those messages of two or more atoms into the filter", "refused: Pd's output then has one channel per "
     "atom, whatever reaches its signal inlets (`m:freq=1` ...; `pel_w_bandpass_refused_freq`)"),
    ("a one-atom `cf` or `bw` into `formant~` or `paf~` (`cf` into `vosim~`)", "exact: `pel_w_formant_cf1`, "
     "`pel_w_paf_cf1`"),
    ("a `cf` or `bw` of two or more atoms into one of them", "refused: one channel per atom (`m:cf=1`, `m:bw=1`; "
     "`pel_w_formant_refused_cf`, `pel_w_paf_refused_cf`)"),
    ("a one-atom `tempo`, `set` or `swing` into `tempo~`", "exact: `pel_w_tempo_tempo1`"),
    ("one of those of two or more atoms", "refused: one channel per atom (`m:tempo=1 m:set=1 m:swing=1`; "
     "`pel_w_tempo_refused_tempo`)"),
    ("`get~` with no or one creation argument", "exact: `pel_s_get`, `pel_w_get_arg1`"),
    ("`get~` with two or more float creation arguments or a `list` of two or more", "refused: one channel per "
     "channel number (`args=1 m:list=1`; `pel_w_get_refused_args`)"),
    ("`mtx.mc~` with two or more float creation arguments; `op~` with two or more and no signal into its right inlet",
     "refused (`args=1`; `op~`'s `unconnected=1 args=1`): `mtx.mc~ 1 2`'s output has two channels. Every float counts, "
     "so `mtx.mc~ 2 1` and a ramp time as third argument are refused though Pd's has one channel"),
    ("a `ch 1` into a noise whose `ch` sets its channel count (`brown~`, `dust~`, `dust2~`, `gray~`, `lfnoise~`, "
     "`pink~`, `rampnoise~`, `rand.f~`, `rand.i~`, `randpulse~`, `randpulse2~`, `stepnoise~`, `velvet~`, `white~`), an "
     "`n 1` into `group~`, `xgate.mc~` or `xselect.mc~`, an `outs 1` into `mtx.mc~`",
     "exact: `pel_x_white_ch1`, `pel_x_group_n1`, `pel_x_mtx_outs1`"),
    ("one of those messages whose first atom is above 1, or one only the running patch knows (a counter's `ch $1`)",
     "refused: Pd's output then has as many channels as the value, truncated (`v:ch=1`, `v:n=1`, `v:outs=1`; "
     "`pel_x_white_refused_ch`, `pel_x_white_refused_rtch`, `pel_x_group_refused_n`, `pel_x_mtx_refused_outs`). The "
     "value is compared before Pd truncates it, so `ch 1.5` is refused though Pd's has one channel; `brown~`'s `ch` "
     "only while no signal reaches its inlet (`vunconnected=0`), the others' whatever reaches theirs"),
    ("`repeat~`, `group~` or `xgate.mc~` with a first creation argument above 1, `mtx.mc~` with a second one",
     "refused: Pd's output has that many channels, `repeat~`'s that many copies of its input (`arg0=1`, `mtx.mc~`'s "
     "`arg1=1` beside its `args=1`; `pel_x_repeat_refused_arg`); with none they build (`pel_s_repeat`, `pel_s_group`, "
     "`pel_s_xgate_mc`)"),
    ("a float into `repeat~`", "refused: pdlang does not lower the float method of a C external's main signal inlet "
     "(`v:float=1` names the shape it would make; `pel_x_repeat_refused_float`)"),
    ("`xselect.mc~ -n <n>`, a noise's `-ch <n>`", "refused for an `<n>` above 1: the flag sets what the method of its "
     "`v:` entry does (`v:n=1`, `v:ch=1`; `pel_x_xselect_refused_n`); other symbol creation arguments build "
     "(`pel_sy_white_seed`)"),
)
# The shapes of the classes whose inlets and outlets a creation value sets (manifest.txt's `letvalues`) or the number
# of their creation arguments (vectors of 0..3 atoms: a `variadic table`), (form, its rows or why pdlang refuses it),
# and the channel count of each one's output (none of them is multichannel in pdlang's one-channel build).
LETVALUES_FORMS = (
    ("`xfade~`, `rotate~`, `spread~`, `mtx~`, `select~`, `unmerge~`, `xgate2~`, `xselect2~`, `pan~`, `autofade~`, "
     "`autofade2~` with no creation argument, or with the one that sets their lets at a value that gives the "
     "descriptor's lets (`xfade~ 1 0.3`, `rotate~ 2 0.3`, `spread~ 2 2 0.4`, `xselect2~ 2 0.6`, `select~ 2`), "
     "including a value Pd clips or truncates to those lets (`xfade~ 0`, `xfade~ 1.5`, `rotate~ -1`)",
     "exact: `pel_s_xfade`, `pel_s_xfade_ctor`, `pel_s_rotate`, `pel_s_rotate_ctor`, `pel_s_spread`, "
     "`pel_s_spread_ctor`, `pel_s_mtx`, `pel_s_select`, `pel_s_unmerge`, `pel_s_xgate2`, `pel_s_xselect2`, "
     "`pel_s_xselect2_ctor`, `pel_s_pan`, `pel_s_autofade`, `pel_s_autofade2`, `pel_z_xfade_0`, "
     "`pel_z_xfade_1p5`, `pel_z_rotate_m1`"),
    ("`xfade~ <n>` (`arg0=<2`: 2n signal inlets and the mix, n outlets, n truncated), `rotate~ <n>` (`arg0=<3`: "
     "values below 2 are 2), `spread~ <ins> <outs>` (`arg0=<3 arg1=<3`), `mtx~ <ins> <outs>` (`arg0=<2 arg1=<2`), "
     "`select~ <n>` (`arg0=2..<3`: n signal inlets, below 1 one), `unmerge~ <n>`, `xselect2~ <n>` (`arg0=<3`), "
     "`xgate2~ <n>`, `pan~ <n>` (`arg0=<=2`: the float itself counts the outlets, so 2.5 makes three), "
     "`autofade~ <ms> <ch>` (`arg1=<2`), `autofade2~ <in> <out> <ch>` (`arg2=<2`), `xgate~ <n>`, `xselect~ <n>` "
     "(`arg0=<2`), with another value up to 8: the manifest lists the eleven of one atom under `letshapes`, and each "
     "descriptor's `letshapes` line has the lets, heap and inlet scalars of each other value of the grid "
     "(`xfade~ 2`: five signal inlets, the mix's scalar on inlet 4, two outlets)",
     "exact, a signal into the last inlet and the last outlet read: `pel_ys_xfade_2`, `pel_ys_xfade_2p5`, "
     "`pel_ys_rotate_3`, `pel_ys_select_1`, `pel_ys_select_3`, `pel_ys_select_7`, `pel_ys_lib_select_3` (also "
     "linked with the classes' library), `pel_ys_unmergesig_3`, `pel_ys_xgate2_3`, `pel_ys_xselect2_3`, "
     "`pel_ys_pan_3`, `pel_ys_autofade_2`, `pel_ys_autofade2_2`, `pel_ys_xgate_2`, `pel_ys_xselect_2`"),
    ("`spread~ <ins> <outs>`, `mtx~ <ins> <outs>` with a value outside the ranges",
     "refused: Pd's box has other inlets and outlets than the descriptor's, which pdlang builds (the descriptor's "
     "`letvalues` line, of two atoms, has no `letshapes` rows: their joint heap is not measured; "
     "`pel_y_spread_refused_3_2`, `pel_y_spread_refused_2_3`, `pel_y_mtx_refused_2`). The ranges were measured on a "
     "grid, the integers -2 to 8, each +- 2^-8, and -100; a range ends at 8, past which nothing was measured"),
    ("`delace`, `shift`, `unmerge`, `selector` with no creation argument or one that gives the descriptor's lets "
     "(`delace 2`, `selector 2`)", "exact: `pel_c_delace`, `pel_c_shift`, `pel_c_unmerge`, `pel_v_selector`"),
    ("`delace <n>`, `unmerge <n>`, `selector <n>` (`arg0=<3`), `shift <n>` (`arg0=<2`), `router <n>` (`arg0=<3`), "
     "`robin <n>` (`arg0=<2`), `listspread <n>` (`arg0=<1,2..<3`: 1 makes one outlet) with another value up to 8: "
     "the manifest lists the seven under `letshapes`, and each descriptor's `letshapes` line has the lets, heap, "
     "proxies and sends of each other value of the grid (`router 5`: five outlets; `selector 6`: six proxy inlets, "
     "the last the control one)",
     "exact: `pel_yl_shift_2`, `pel_yl_delace_3` and `pel_yl_unmerge_3` (floats into them), `pel_yl_selector_3`, "
     "`pel_yl_selector_6`, and `pel_yl_robin_3`, `pel_yl_router_3`, `pel_yl_router_5`, `pel_yl_listspread_1`, "
     "`pel_yl_listspread_4` (the two `listspread` rows leave its outlets unconnected: the `pel_lsp_*` rows print them)"),
    ("a float, a bang, a list or a message with names into `robin`, `router` or `changed`, whose data method is "
     "`anything`: the manifest lists the three under `echoparts`, and each descriptor's `echoparts` line says which "
     "outlets send the message whole (`*`, every one of a box of any size); a bang into `changed` sends the last "
     "message either inlet got, its creation atoms before any (the manifest's `stored`)",
     "exact: `pel_c_robin`, `pel_c_router`, `pel_c_changed`, `pel_rob_f`, `pel_rob_mix`, `pel_rob_set`, "
     "`pel_rob_type` and `pel_rob_one` (the kind of each message, through a `route`), `pel_rob_six`, "
     "`pel_rob_names` (12 names), `pel_rou_f`, `pel_rou_mix`, `pel_rou_off`, `pel_rou_one`, `pel_rou_six`, "
     "`pel_chg_f`, `pel_chg_mix`, `pel_chg_twice` (one message sent twice), `pel_chg_rin` and `pel_chg_rkinds` (the "
     "right inlet), `pel_chg_one`, `pel_chg_init` and `pel_chg_fresh` (the creation atoms), `pel_chg_chain` (one "
     "after another), `pel_v_changed`, `pel_v_chg_out1`; a symbol made at run time is refused "
     "(`pel_rob_refused_runsym`)"),
    ("a list of two or more floats into `unmerge`, `delace`, `sort`, `routeall` with no creation argument or one, or "
     "a one-outlet class that sends each float of the list it got changed (`ceil`, `floor`, `rint`, `trunc`, "
     "`sign`, `tanh`, `hz2rad`, `rad2hz`, `rescale`, `cents2ratio`, `ratio2cents`, `fold`, `wrap2`, `quantizer`; "
     "the empty list of `cents2ratio`, `ratio2cents`, `fold` and `wrap2` sends one float, `quantizer`'s the empty "
     "list): the manifest lists the 18 under `listsends`, and each descriptor's `listsends` "
     "line has the rule that gives what each outlet sends for a list of every length (`unmerge`'s groups, "
     "`delace`'s deal, `sort`'s indexes then the sorted list, `routeall`'s one outlet)",
     "exact: `pel_ll_unmerge_3`, `pel_ll_unmerge_2_0`, `pel_ll_unmerge_3_1`, `pel_ll_unmerge_4_3`, "
     "`pel_ll_unmerge_bare`, `pel_ll_delace_2`, `pel_ll_delace_3`, `pel_ll_delace_4` (lists of 2 to 12 or 14 "
     "floats), `pel_ll_ceil`, `pel_ll_rescale`, `pel_ll_fold` (its empty list too), `pel_ll_sort`, "
     "`pel_ll_routeall` (its unmatched outlet), `pel_ll_quantizer_bang` (a bang and the empty list, each the "
     "empty list on)"),
    ("a list with names into `delace`, `unmerge`, `slice` or `listspread`, `symbol <name>` into them (Pd's list of one "
     "name), and a message of another selector into `unmerge`, which takes the selector as the list's first atom: the "
     "manifest lists the four under `symatoms`; each name leaves from the outlet the rule of `delace`'s, `unmerge`'s or "
     "`slice`'s `listsends` line gives its atom, and `listspread` sends it as a symbol (its `outshapes` line)",
     "exact: `pel_del_mix`, `pel_unm_mix` and `pel_lsp_sym` (a name first, in the middle and last; also linked with the "
     "classes' library), `pel_del_one`, `pel_unm_one`, `pel_lsp_one` (one atom, the empty symbol), `pel_unm_any`, "
     "`pel_unm_six`, `pel_del_post` (`foo` into `delace`: Pd's post) and `pel_lsp_bad` (a name first into "
     "`listspread`: its own post), `pel_del_run`, `pel_unm_run` and `pel_lsp_run` (floats known only at run time "
     "beside the names), `pel_del_chain` and `pel_unm_chain` (into `changed`, which tells a list of one name from the "
     "name), `pel_sl_mix` (also linked with the library), `pel_sl_names_neg` and `pel_sl_names_zero` (`slice 2`, "
     "`slice -2`, a bare `slice`), `pel_sl_one`, `pel_sl_run`, `pel_sl_chain` and `pel_sl_rin_sym` (one name with the "
     "count inlet fed); a name made at run time is refused (`pel_del_refused_runsym`)"),
    ("a word a class has no method for, with names after it (`foo 1 a`): nothing is called, and Pd posts "
     "`<class>: no method for 'foo'`, as for floats after it",
     "exact: `pel_del_word`, `pel_lsp_word`, `pel_sl_post`, `pel_ceil_word`"),
    ("a message with names, a bang, a float or a symbol into `routeall` with no creation argument or one, a float or a "
     "name: it sends the message on whole, from the outlet its C picks by the atom its index inlet names; the manifest "
     "lists it under `echoparts` and `symatoms`, and its descriptor's `echoparts` line says that both outlets send the "
     "message whole",
     "exact: `pel_rta_mix` (`routeall foo`, `routeall 1` and a bare one; also linked with the library), `pel_rta_one` "
     "(one atom or none), `pel_rta_types` (`routeall list`, `symbol`, `bang` and `float`), `pel_rta_index` (the index "
     "inlet fed), `pel_rta_run` (floats known only at run time beside the names), `pel_rta_chain` (each outlet into a "
     "`changed`, which tells `list 5` from the float); a name made at run time is refused (`pel_rta_refused_runsym`); "
     "with two to five creation arguments too, the row below"),
    ("a float or a list of floats into `op` whose right inlet is not fed: it sends max(L, k) atoms, k its right "
     "operand's floats (`op + 10 20` given a float sends two): the manifest lists it under `listsends`, and its "
     "descriptor's `listsends` line has that rule (`float=widest:0 list=widest:0`) and its `msgheap` line the "
     "buffer it grows to the message it sends",
     "exact: `pel_ll_op_2_float` (floats into `op + 10 20`), `pel_ll_op_1` and `pel_ll_op_3` (the empty list, a "
     "float and lists of 1 to 6 floats into `op * 10` and `op - 10 20 30`)"),
    ("a float or a list of floats into `slice`: it cuts the list in two at its count n (creation atom 0 or its "
     "inlet 1's float, truncated), the atoms past n out of outlet 1 and then the first n out of outlet 0 (the last "
     "-n atoms out of outlet 1 for a negative n), all of it out of one outlet when n is 0 or not below the list's "
     "length, a float out of outlet 0 at n >= 0 and outlet 1 below: the manifest lists it under `listsends`, and "
     "its descriptor's `listsends` line has that rule (`list=split:0:1`)",
     "exact: `pel_sl_pos`, `pel_sl_neg` (the empty list, a float and lists of 1 to 6 floats into `slice 2` and "
     "`slice -2`), `pel_sl_zero` (a float and a list into a bare `slice`), `pel_sl_rin_float` (floats with the "
     "count inlet fed, the count's sign picking the outlet)"),
    ("a bang into `sort` after a list of two or more floats: it sends that list again, whose length the queue "
     "does not keep across calls",
     "dropped with one post (`ext-outlet-shape`, pdlang's docs/DESIGN-compat.md): `pel_ll_sort_drop`, its trace "
     "judged with the post left out (`trace-extra`) and its audio exact"),
    ("a list of two or more floats into `unmerge` whose group-size inlet is fed, into `op` whose right inlet is "
     "fed, into `slice` whose count inlet is fed, or into `loop`",
     "refused: the lengths `unmerge`, `op` and `slice` then send are known only at run time "
     "(`pel_ll_unmerge_refused_rin`, `pel_ll_op_refused_rin`, `pel_sl_refused_rin`); `loop` sends as many "
     "messages as its values say, which no rule gives (`pel_ll_loop_refused_list`)"),
    ("one of those seven, or of the eleven signal classes above, with a value above 8",
     "refused: the grid ends at 8, past which nothing was measured (`pel_yl_router_refused_9`, "
     "`pel_ys_select_refused_9`)"),
    ("`chance~`, `match~`, `chance`, `routeall`, `limit` with no or one creation argument, `pack2` with none or two",
     "exact: `pel_s_chance`, `pel_s_match`, `pel_c_chance`, `pel_c_routeall`, `pel_c_limit`, `pel_c_pack2`, "
     "`pel_v_pack2`"),
    ("`chance~ <p> <p>...`, `match~ <v> <v>...`, `chance`, `routeall` with two to five creation arguments, `pack2` "
     "with one or three to eight: the number of arguments sets their lets, the manifest lists the five under "
     "`tablelets`, and each descriptor's `variadic table` has a row per number with its lets, heap, proxies and sends "
     "(`routeall`'s take a float or a name at each argument)",
     "exact: `p392t_rta_2`, `p392t_rta_3`, `p392t_rta_4`, `p392t_rta_5` (numbers and names), `p392t_rta_mix` (both in "
     "one box, and `symbol`, `list` and `bang`; also linked with the library), `p392t_rta_index` (the index inlet "
     "fed), `p392t_chance_2` to `p392t_chance_5`, `p392t_chance_t_2` to `p392t_chance_t_5` (`chance~`), "
     "`p392t_match_2` to `p392t_match_5` (`p392t_match_3` also linked with the library), `p392t_pack2_1`, "
     "`p392t_pack2_3`, `p392t_pack2_8`"),
    ("those four with six or more creation arguments, `pack2` with nine or more",
     "refused: the table has no row of so many (`pel_y_chance_t_refused_6`, `pel_y_match_refused_6`, "
     "`pel_y_chance_refused_6`, `pel_y_routeall_refused_6`, `pel_y_pack2_refused_9`)"),
    ("`limit` with two creation arguments",
     "refused: the value of the second one, not the number of arguments, sets its outlets (`limit 100 1` has two, "
     "`limit 100 0` one), and a table row is matched by the number and the kinds of the arguments "
     "(`pel_y_limit_refused_2`)"),
    ("the channels of their output", "one: of these classes only `select~` calls `signal_setmultiout`, giving its "
     "outlet the channels of the selected input, which in pdlang's build is one signal of one channel; "
     "`xfade~`, `rotate~`, `spread~`, `mtx~`, `autofade~`, `autofade2~` and `chance~` never make a multichannel "
     "outlet (their sources hold no `signal_setmultiout`, `s_nchans` or `CLASS_MULTICHANNEL`)"),
)
# The classes whose output Pd makes multichannel for one float of a value above one that pdlang compiles with one
# channel: (message, classes). The `multiout` line's value entries refuse each such shape the probe found.
MULTIOUT_BY_VALUE = ()
# The signal-inlet "magic" (Source/Shared/magic.c) hosted by the runtime, a scope of its own, its worker hours (wall time) counted apart: the runtime's m_imp.h and g_canvas.h, the connection traverser and the
# classes it describes, with their rows, and the inventory of the classes both headers held back.
MAGIC_HOURS = 1.1


def cell(text):
    return text.replace("|", "\\|")


def tests_section():
    """The lines of docs/INVENTORY.md's "The tests": the rows per class (scripts/gen_probes.py, scripts/gen_suite.py),
    the rows held out (`HELD_OUT`) and the ones judged with a trace exception (`TRACE_EXCEPT`), the classes with no row
    (`NO_ROW`) with their reasons, and the worker hours."""
    sys.path.insert(0, os.path.join(ROOT, "scripts"))
    import gen_probes
    import gen_suite
    kinds = {}
    with open(MANIFEST) as f:
        for ln in f:
            if "|" in ln and not ln.lstrip().startswith("#"):
                c = [x.strip() for x in ln.split("|")]
                kinds[c[0]] = c[5]
    with_row = [c for c in kinds if c not in no_row(gen_probes)]
    by_kind = Counter(kinds[c] for c in with_row if gen_probes.row_name(c) not in gen_suite.HELD_OUT)
    rows = gen_suite.rows()
    out = []
    w = out.append
    w("## The tests")
    w("")
    w("`scripts/gen_probes.py` writes one test patch per class from its descriptor's lets, and `scripts/gen_suite.py` makes")
    w("them the `else` family of pdlang's compliance suite (`tests/suite/`; README.md, \"The tests\"): each row's `-libpd` and")
    w("`-pdlang` builds are judged exact, audio and trace, against vanilla Pd running the class's C.")
    w("")
    w("Of the %d described classes, %d have a row; the family has %d rows (with `tests/lib`'s). The manifest's kind of a" % (
        len(kinds), len(with_row), len(rows)))
    w("class whose row is in the family is the one pdlang derives from its descriptor: %s; the class of a row held out" %
      ", ".join("%d `%s`" % (by_kind[k], k) for k in ("signal", "mixed", "control") if by_kind.get(k)))
    w("and a class with no row are `described`.")
    w("")
    w("The family's rows beside the classes' own are the method rows (`scripts/gen_probes.py` `METHOD_ROWS`), which drive")
    w("a signal class's message inlets: %s." % ", ".join("`%s`" % r for r in gen_probes.METHOD_ROWS))
    w("")
    w("The ctor rows (`scripts/gen_probes.py` `CTOR_ROWS`) give a class whose descriptor records an inlet's scalar as the")
    w("constructor's own (`<inlet>=ctor`: a value the generator cannot compute from the creation arguments, which pdlang's")
    w("runtime supplies to the inlet when nothing reaches it) creation arguments that set it, and leave that inlet unconnected: %s."
      % ", ".join("`%s` (`%s`)" % (r, b) for r, b in gen_probes.CTOR_ROWS.items()))
    w("")
    w("The rows of the classes pdlang lowers itself with no descriptor (`scripts/gen_suite.py` `LOWERED_BY_PDLANG`, their")
    w("C linked into the oracle), each patch with its abstractions beside it: %s." % ", ".join(
        "`%s`" % r for r, kind, path in rows if gen_suite.abstractions(kind, path)
        and gen_suite.boxes(gen_suite.row_text(kind, path))[0] & set(gen_suite.LOWERED_BY_PDLANG)))
    w("")
    w("The forms of `lb` / `loadbanger`, which pdlang's desugaring lowers to vanilla boxes (its C not called; pdlang")
    w("docs/DESIGN-externals.md, \"ELSE's `lb` / `loadbanger`\"), with their rows or the reason pdlang refuses them:")
    w("")
    w("| Form | Outcome |")
    w("|---|---|")
    for form, what in LB_FORMS:
        w("| %s | %s |" % (form, cell(what)))
    w("")
    w("The forms of `initmess`, `sr~`, `nyquist~`, `message` and `click`, which pdlang's desugaring also lowers to")
    w("vanilla boxes or drops (their C not called; pdlang docs/DESIGN-externals.md, \"ELSE's `initmess`, `sr~` and")
    w("`nyquist~`\" and \"ELSE's `message` and `click`\"), with their rows or the reason pdlang refuses them:")
    w("")
    w("| Form | Outcome |")
    w("|---|---|")
    for form, what in INIT_FORMS:
        w("| %s | %s |" % (form, cell(what)))
    w("")
    w("The creation-argument vectors of `manifest.txt` that hold a symbol atom (pdlang's generator takes them: a symbol")
    w("position gives no `argI` rule), and the vectors left out, with what they give:")
    w("")
    w("| Class: vectors | Outcome |")
    w("|---|---|")
    for form, what in SYMBOL_VECTORS:
        w("| %s | %s |" % (form, cell(what)))
    w("")
    w("The shapes for which Pd's `dsp` gives a class's output more than one channel (`signal_setmultiout`), which pdlang's")
    w("one-channel signals do not have: the generator probes them for the classes `manifest.txt` lists under `multiout`")
    w("(the descriptor's `multiout` line; pdlang docs/DESIGN-externals.md 2.3), and pdlang refuses each by name:")
    w("")
    w("| Form | Outcome |")
    w("|---|---|")
    for form, what in MULTIOUT_FORMS:
        w("| %s | %s |" % (form, cell(what)))
    w("")
    w("The classes whose inlets and outlets a creation value or the number of creation arguments sets: pdlang builds")
    w("only the lets of a descriptor's `inlets` / `outlets` lines, so the generator probes the first three float creation")
    w("atoms of the classes `manifest.txt` lists under `letvalues` at a grid of values, and the descriptor's `letvalues`")
    w("line lists the ranges of values that give those lets (`arg0=<2`, `arg0=<=2`, `arg0=<1,2..<3`); it probes the")
    w("vectors of 0 to 3 atoms of those whose argument count sets them (a `variadic table`); pdlang refuses each other")
    w("shape by name (pdlang docs/DESIGN-externals.md 2.3):")
    w("")
    w("| Form | Outcome |")
    w("|---|---|")
    for form, what in LETVALUES_FORMS:
        w("| %s | %s |" % (form, cell(what)))
    w("")
    w("A probe of every described class with the runtime, at 0 to 5 float creation atoms and at each value 1 to 4, 0,")
    w("-1, 0.5, 1.5 and 2.5 of its first five (pdlang's `tests/tools/ext_descgen.py --survey --manifest manifest.txt")
    w("--desc-dir descriptors`), found no other shape whose lets pdlang neither builds nor refuses; one class's")
    w("constructor, `rand.hist`'s, crashes at a negative weight from its third atom on, whatever its lets.")
    w("")
    w("Vanilla Pd running ELSE's C crashes there too. `rand.hist`'s constructor keeps each float creation atom, truncated")
    w("to an integer, as a weight with no clamp, then fills an array of the weights' sum, one entry per unit of weight.")
    w("So a weight of -1 or below crashes it whenever the weights do not sum to 0: with a positive sum the fill counts")
    w("that weight down from below 0 and writes on past the array (`rand.hist 1 1 -1`), and with a negative sum the")
    w("array's allocation fails and the fill writes through a null pointer (`rand.hist -1`); pdlang's build crashes at")
    w("`rand.hist 1 1 -1` as Pd does and runs silently at `rand.hist -1`. Weights summing to 0 (`rand.hist 1 -1`) make")
    w("no array, and each bang posts `[rand.hist]: probabilities are null`, in pdlang's build as in Pd's (`pel_rh_zero_sum`,")
    w("exact). With `-u` the constructor leaves the fill to the first bang, which crashes the same way")
    w("(`rand.hist -u 1 1 -1`; pdlang builds the box, whose first bang runs that fill in ELSE's C; `pel_sy_randhist_u`")
    w("draws with `-u` and weights of 1). A `list` clamps each negative")
    w("weight to 0 (`pel_rh_zero_sum`'s `1 -1` then draws 0), so no message crashes it this way.")
    w("")
    w("A creation flag whose float sizes the heap is measured from the manifest's `ctorflag` lines: the descriptor's")
    w("`flags` line holds its rule over the flag's float, which pdlang counts in the box's heap (`rand.hist -size 1000`,")
    w("`mov.avg~ -size 3000`, `ffdelay~ -size 3000`, whose `-size` is a duration; `pel_sz_*`), and the rule of two such")
    w("flags together (`rand.hist -size 1000 -eq 1`: its `-eq` table holds `eq` entries per element, 12,000 bytes, past")
    w("the 1,024 measured with no flag). A flag that gives the instance other outlet messages is refused by name")
    w("(`rand.f -n 3` and `rand.i -n 3` send lists of three from a float outlet: `pel_sz_refused_randf_n`,")
    w("`pel_sz_refused_randi_n`). The flags the manifest measures, by class:")
    w("")
    for name, flags in sorted(manifest_flags().items()):
        w("- `%s`: %s" % (name, ", ".join("`%s`" % f for f in flags)))
    w("")
    w("A float creation atom that sizes the heap (`mov.avg~ 5000`, `comb.rev~ 2000`) is measured from the class's")
    w("manifest vectors, the empty one and vectors that differ at that atom alone: the descriptor's `heap_ctor` is the")
    w("empty vector's and its `heap_args` line (descriptor format 3) the atom's rule, which pdlang reads at the box's")
    w("largest float from that atom on and counts in the box's heap, `sr` for a duration; for a size the C caps, the")
    w("largest heap measured `upto` the largest value, past which pdlang refuses the box by name (`allpass.filt~")
    w("200000`: `pel_hf_refused_filt`). The rows `pel_hf_avg5000` and `pel_hf_comb2000` build such boxes exactly, their")
    w("library rows too. The classes measured so: %s." % ", ".join("`%s`" % c for c in sorted(heap_args_classes())))
    w("")
    w("A heap that grows with the sample rate with no creation atom (a default buffer of `ms * sr / 1000` samples:")
    w("`comb.rev~`, `fbdelay~`) is measured at 48, 96 and 192 kHz: the descriptor's `heap_sr` line (descriptor")
    w("format 4) is the least step per 48 kHz above 48 kHz that covers each rate's heap, which pdlang adds to")
    w("`heap_ctor` at a `--max-sample-rate` above 48 kHz; the C externals library build ran out of heap at 96 kHz")
    w("without it. The rows `pel_hs_comb` and `pel_hs_fbdel` build such boxes exactly, their library rows too (the")
    w("suite renders at 48 kHz; run with `SR=96000` the same rows pass). The classes measured so, with their step in")
    w("bytes:")
    w("%s." % ", ".join("`%s` %d" % (c, d) for c, d in heap_sr_classes()))
    w("")
    w("Every class a probe of every class with the runtime showed multichannel for two or more float atoms (creation")
    w("arguments or a method's message), or for one atom of a value above one (a creation atom, a method's first atom,")
    w("each given 1 to 4), is listed.")
    if MULTIOUT_BY_VALUE:
        w("These classes give their output more than one channel for one float above one, a shape pdlang compiles with")
        w("one channel:")
        w("")
        w("| Message | Classes |")
        w("|---|---|")
        for form, what in MULTIOUT_BY_VALUE:
            w("| %s | %s |" % (form, cell(what)))
    else:
        w("No such shape is left that pdlang compiles with one channel where Pd has more.")
    w("")
    if gen_suite.HELD_OUT:
        w("Rows held out of the family (`scripts/gen_suite.py` `HELD_OUT`):")
        w("")
        w("| Row | Why |")
        w("|---|---|")
        for row, why in sorted(gen_suite.HELD_OUT.items()):
            w("| `%s` | %s |" % (row, cell(why)))
    else:
        w("No row is held out of the family (`scripts/gen_suite.py` `HELD_OUT` is empty).")
    w("")
    w("Rows whose trace check leaves out a post (`TRACE_EXCEPT`, a `trace-except` line of `tests/suite/deviations.tsv`;")
    w("their audio is exact):")
    w("")
    w("| Row | Post left out | Why |")
    w("|---|---|---|")
    for row, (text, why) in sorted(gen_suite.TRACE_EXCEPT.items()):
        w("| `%s` | `%s` | %s |" % (row, cell(text), cell(why)))
    w("")
    w("The classes whose rows are their own, not `scripts/gen_probes.py`'s (`OWN_ROWS`: `scripts/gen_suite.py` builds")
    w("them from hand-made patches): a gate or a trigger through attack, sustain and release and a retrigger, their")
    w("status messages sent from the perform routine (`adsr~`, `asr~`, `susloop~`); `envgen~`'s envelopes, its status")
    w("sent from a method, from the perform routine and from its clock; `ramp~`'s three modes, its clock's bang at each")
    w("wrap, clip or reset, messages into its main inlet and signals into its increment, minimum and maximum.")
    w("`envgen~`'s sustain point (`-suspoint`, `suspoint`) is refused by name (`pel_egs_*`, its descriptor's `leaks`")
    w("line): each attack then takes a block of the heap for its release segments, never freed, which a heap sized for")
    w("the constructor cannot serve (README.md):")
    w("")
    w("| Class | Rows |")
    w("|---|---|")
    for cls, rows_of in OWN_ROWS.items():
        w("| `%s` | %s |" % (cls, ", ".join("`%s`" % r for r in rows_of.split(", "))))
    w("")
    w("The other classes with no row (`scripts/gen_probes.py` `NO_ROW`), with pdlang's error for the patch:")
    w("")
    w("| Classes | pdlang's error |")
    w("|---|---|")
    groups = {}
    for cls, why in no_row(gen_probes).items():
        groups.setdefault(why, []).append(cls)
    for why, classes in groups.items():
        w("| %s | %s |" % (", ".join("`%s`" % c for c in classes), cell(why)))
    w("")
    total = sum(h for _, h in WORKER_HOURS)
    w("Worker hours (wall time): %s; %.2f in all." % (
        ", ".join("%.2f for %s" % (h, what) for what, h in WORKER_HOURS), total))
    w("")
    w("Worker hours (wall time) of the signal-inlet magic, counted apart: %.2f for the runtime's own" % MAGIC_HOURS)
    w("`m_imp.h` and `g_canvas.h`, its connection traverser answered from the compiled patch, `Source/Shared/magic.c`")
    w("and the classes it lets the generator describe, with their rows, and the outcome of each class those two")
    w("headers held back (\"Pd's internal headers\").")
    w("")
    return out


def commit():
    for k, v in read_header(MANIFEST):
        if k == "commit":
            return v
    return "?"


def check():
    bad = 0
    with open(DOC) as f:
        if f.read() != doc():
            print("inventory: docs/INVENTORY.md is not what `inventory.py doc` writes", file=sys.stderr)
            bad += 1
    described = set(manifest_classes(MANIFEST))
    rows = read_table()
    in_table = {r["class"] for r in rows if r["outcome"] == "described"}
    for name in sorted(in_table ^ described):
        print("inventory: %s: described in %s but not in the other" % (
            name, "the table" if name in in_table else "manifest.txt"), file=sys.stderr)
        bad += 1
    for name in sorted(described):
        if not os.path.exists(os.path.join(DESCRIPTORS, name + ".desc")):
            print("inventory: %s: no descriptors/%s.desc" % (name, name), file=sys.stderr)
            bad += 1
    for r in rows:
        if r["outcome"] not in ("described", "refused", "lowered by pdlang", "not tried") or not r["reason"]:
            print("inventory: %s: outcome `%s` or no reason" % (r["class"], r["outcome"]), file=sys.stderr)
            bad += 1
    if bad:
        return 1
    print("inventory: PASS (%d classes; docs/INVENTORY.md is the table's; %d described, each in manifest.txt with its "
          "descriptor)" % (len(rows), len(described)))
    return 0


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("mode", choices=("probe", "inputs", "table", "doc"))
    ap.add_argument("--else", dest="else_dir", help="the pd-else checkout")
    ap.add_argument("--out", help="probe: the directory to write (new)")
    ap.add_argument("--log", help="inputs: the generator's log of the probe run")
    ap.add_argument("--check", action="store_true",
                    help="table: check census/inventory.tsv against the committed inputs; doc: check "
                         "docs/INVENTORY.md and the table against the manifest")
    a = ap.parse_args()
    if a.mode == "probe":
        if not (a.else_dir and a.out):
            ap.error("probe needs --else and --out")
        probe(a.else_dir, a.out)
    elif a.mode == "inputs":
        if not (a.else_dir and a.log):
            ap.error("inputs needs --else and --log")
        sys.stdout.write(inputs_text(a.else_dir, a.log))
    elif a.mode == "table":
        if a.else_dir or a.log:
            ap.error("table reads census/inventory-inputs.tsv: write it with `inputs --else DIR --log FILE`")
        if a.check:
            return table_check()
        sys.stdout.write(table_text(*read_inputs(INPUTS)))
    elif a.check:
        return check()
    else:
        sys.stdout.write(doc())
    return 0


if __name__ == "__main__":
    sys.exit(main())
