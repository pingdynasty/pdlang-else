# The inventory of ELSE's compiled classes

Every class ELSE's C makes (`class_new` with a name, or a second name by `class_addcreator`), at pd-else
ea4610c, with what this repository does with it. `census/inventory.tsv` has one row per class (its source, setup
function, role and outcome); this page is its summary, written by `python3 census/inventory.py doc` (README.md,
"The inventory"). No ELSE patch or box text is read: the table comes from ELSE's C and the descriptor generator.

## Outcomes

| Outcome | Classes |
|---|---:|
| described | 268 |
| lowered by pdlang | 14 |
| refused | 102 |
| not tried | 24 |
| all | 408 |

By role: 388 box classes, 1 alias (a second name of a class), 19 internal classes (proxies and helper classes
with no box of their own).

## Described classes

Each has its row in `manifest.txt` and its descriptor in `descriptors/`:

`above~`, `add~`, `adsr~`, `allpass.2nd~`, `allpass.filt~`, `allpass.rev~`, `asr~`, `atan2~`, `autofade.mc~`, `autofade2.mc~`, `autofade2~`, `autofade~`, `balance~`, `bandpass~`, `bandstop~`, `biquads~`, `bitnormal~`, `bl.imp2~`, `bl.imp~`, `bl.saw2~`, `bl.saw~`, `bl.square~`, `bl.tri~`, `bl.vsaw~`, `brown~`, `car2pol~`, `cartopol~`, `ceil~`, `cents2ratio~`, `chance~`, `changed2~`, `changed~`, `comb.filt~`, `comb.rev~`, `conv.filt~`, `cosine~`, `crackle~`, `crossover~`, `cusp~`, `db2lin~`, `dbgain~`, `dcblock~`, `decay~`, `detect~`, `downsample~`, `drive~`, `dust2~`, `dust~`, `envgen~`, `eq~`, `fader~`, `fbdelay2~`, `fbdelay~`, `fbsine2~`, `fbsine~`, `fdn.rev~`, `ffdelay~`, `filterdelay~`, `floor~`, `fm~`, `fold~`, `follow~`, `formant~`, `formlet~`, `freq.shift~`, `function~`, `gate2imp~`, `gatedelay~`, `gaussian~`, `gbman~`, `gendyn~`, `get~`, `giga.rev~`, `glide2~`, `glide~`, `gray~`, `group~`, `henon~`, `highpass~`, `highshelf~`, `hip2~`, `ikeda~`, `impseq~`, `impulse2~`, `impulse~`, `lag2~`, `lag~`, `lastvalue~`, `latoocarfian~`, `lfnoise~`, `limit~`, `lin2db~`, `lincong~`, `logistic~`, `lop2~`, `lop3~`, `lorenz~`, `lowpass~`, `lowshelf~`, `match~`, `median~`, `mix~`, `moog~`, `mov.avg~`, `mov.rms~`, `mtx.mc~`, `mtx~`, `op~`, `paf~`, `pan.stereo~`, `pan2~`, `pan4~`, `pan~`, `parabolic~`, `peak~`, `phaseseq~`, `pick~`, `pimpmul~`, `pimp~`, `pink~`, `pluck~`, `pm2~`, `pm4~`, `pm6~`, `pm~`, `pol2car~`, `poltocar~`, `power~`, `pulsecount~`, `pulsediv~`, `pulse~`, `quad~`, `quantizer~`, `rampnoise~`, `ramp~`, `rand.f~`, `rand.i~`, `randpulse2~`, `randpulse~`, `range~`, `ratio2cents~`, `repeat~`, `rescale~`, `resonant~`, `resonator2~`, `resonator~`, `rint~`, `rms~`, `rotate.mc~`, `rotate~`, `saw2~`, `saw~`, `schmitt~`, `select~`, `sequencer~`, `shaper~`, `sh~`, `sig2float~`, `s2f~`, `sign~`, `sine~`, `sin~`, `slew2~`, `slew~`, `slice~`, `smooth2~`, `smooth~`, `spread~`, `square~`, `standard~`, `status~`, `stepnoise~`, `sum~`, `susloop~`, `svfilter2~`, `svfilter~`, `tabreader~`, `tanh~`, `tempo~`, `timed.gate~`, `toggleff~`, `trig.delay~`, `trighold~`, `tri~`, `trunc~`, `unmerge~`, `velvet~`, `vosim~`, `vsaw~`, `vu~`, `wavetable~`, `white~`, `width~`, `wrap2~`, `wt2d~`, `xfade.mc~`, `xfade~`, `xgate.mc~`, `xgate2~`, `xgate~`, `xmod2~`, `xmod~`, `xselect.mc~`, `xselect2.mc~`, `xselect2~`, `xselect~`, `zerocross~`, `bicoeff2`, `break`, `car2pol`, `cartopol`, `ceil`, `cents2ratio`, `chance`, `changed`, `closebang`, `delace`, `elapsed`, `factor`, `float2bits`, `floor`, `fold`, `gcd`, `hot`, `hz2rad`, `initmess`, `limit`, `listspread`, `loadbanger`, `loop`, `noteinfo`, `op`, `order`, `pack2`, `panic`, `pol2car`, `poltocar`, `quantizer`, `rad2hz`, `rand.f`, `rand.hist`, `rand.i`, `rand.u`, `ratio2cents`, `rescale`, `rint`, `robin`, `routeall`, `router`, `selector`, `separate`, `shift`, `sign`, `slice`, `sort`, `suspedal`, `symbol2any`, `tabreader`, `tanh`, `tempo`, `trunc`, `unmerge`, `wrap2`, `imp2~`, `imp~`, `lb`, `trig.delay2~`, `wt~`

## Refusals

The generator's reasons, grouped (a compile error by the header it lacks), most common first:

| Reason | Classes | Examples |
|---|---:|---|
| calls pd_bind | 9 | `nchs~`, `bend.in`, `ctl.in`, `keycode` |
| a list outlet whose length is not one constant | 7 | `lace`, `merge`, `osc.route`, `route2` |
| does not compile: needs s_stuff.h | 7 | `blocksize~`, `bend.out`, `ctl.out`, `note.out` |
| dsp method failed | 6 | `delace~`, `lace~`, `merge~`, `pan.mc~` |
| calls binbuf_add | 5 | `dict.define`, `dict`, `midi`, `nlist.define` |
| calls cJSONUtils_GetPointerCaseSensitive | 5 | `dict.add`, `dict.delete`, `dict.get`, `dict.has` |
| calls canvas_getrootfor | 5 | `del.in~`, `del.out~`, `fonts`, `metronome` |
| calls nlist_get | 4 | `nlist.depth`, `nlist.iter`, `nlist.len`, `nlist.traverse` |
| does not compile: needs libavcodec/avcodec.h | 4 | `play.file~`, `streamin~`, `sfinfo`, `sfload` |
| calls nlist_dirty | 3 | `nlist.append`, `nlist.insert`, `nlist.prepend` |
| calls atom_string | 2 | `osc.format`, `pipe2` |
| calls cJSON_GetArraySize | 2 | `dict.keys`, `dict.size` |
| calls garray_class | 2 | `tabplayer~`, `tabwriter~` |
| calls gettimeofday | 2 | `datetime`, `osc.parse` |
| calls nlist_clear_nodes | 2 | `nlist.delete`, `nlist.set` |
| calls nlist_count_leaves | 2 | `nlist.flat`, `nlist.get` |
| calls __fprintf_chk | 1 | `rec` |
| calls __strcat_chk | 1 | `messcoll` |
| does not compile: bicoeff.c:128:29: error: ‘THISGUI’ undeclared (first use in this function) | 1 | `bicoeff` |
| does not compile: buffer.c:94:5: error: unknown type name ‘t_template’; did you mean ‘t_sample’? | 1 | `buffer` |
| does not compile: button.c:102:38: error: ‘THISGUI’ undeclared (first use in this function) | 1 | `button` |
| does not compile: canvas.active.c:187:25: error: invalid use of undefined type ‘struct _glist’ | 1 | `canvas.active` |
| does not compile: canvas.bounds.c:56:33: error: invalid use of undefined type ‘struct _glist’ | 1 | `canvas.bounds` |
| does not compile: canvas.gop.c:15:29: error: invalid use of undefined type ‘struct _glist’ | 1 | `canvas.gop` |
| does not compile: canvas.mouse.c:33:35: error: invalid use of undefined type ‘struct _glist’ | 1 | `canvas.mouse` |
| does not compile: canvas.name.c:22:32: error: invalid use of undefined type ‘struct _glist’ | 1 | `canvas.name` |
| does not compile: canvas.pos.c:14:29: error: invalid use of undefined type ‘struct _glist’ | 1 | `canvas.pos` |
| does not compile: canvas.vis.c:56:33: error: invalid use of undefined type ‘struct _glist’ | 1 | `canvas.vis` |
| does not compile: canvas.zoom.c:23:62: error: invalid use of undefined type ‘struct _glist’ | 1 | `canvas.zoom` |
| does not compile: else.c:30:44: error: invalid use of undefined type ‘struct _class’ | 1 | `else` |
| does not compile: fontsize.c:59:29: error: invalid use of undefined type ‘struct _glist’ | 1 | `fontsize` |
| does not compile: function.c:96:38: error: ‘THISGUI’ undeclared (first use in this function) | 1 | `function` |
| does not compile: keyboard.c:222:52: error: invalid use of undefined type ‘struct _glist’ | 1 | `keyboard` |
| does not compile: messbox.c:74:27: error: ‘IOWIDTH’ undeclared (first use in this function); did you mean ‘MIN_WIDTH’? | 1 | `messbox` |
| does not compile: mouse.c:28:25: error: invalid use of undefined type ‘struct _glist’ | 1 | `mouse` |
| does not compile: needs ../Extra/else_tcl_utils.h | 1 | `colors` |
| does not compile: needs aubio/src/aubio.h | 1 | `beat~` |
| does not compile: needs fftease/fftease.h | 1 | `pvretune~` |
| does not compile: needs kiss_fft/kiss_fft.h | 1 | `conv~` |
| does not compile: needs opus.h | 1 | `pdlink~` |
| does not compile: needs vorbis/codec.h | 1 | `streamout~` |
| does not compile: note.c:117:35: error: ‘THISGUI’ undeclared (first use in this function) | 1 | `note` |
| does not compile: numbox~.c:187:18: error: invalid use of undefined type ‘struct _glist’ | 1 | `numbox~` |
| does not compile: openfile.c:26:13: error: invalid use of undefined type ‘struct _glist’ | 1 | `openfile` |
| does not compile: pad.c:90:38: error: ‘THISGUI’ undeclared (first use in this function) | 1 | `pad` |
| does not compile: pdlink.c:20:5: error: unknown type name ‘t_link_handle’ | 1 | `pdlink` |
| does not compile: pic.c:70:28: error: ‘THISGUI’ undeclared (first use in this function) | 1 | `pic` |
| does not compile: popmenu.c:331:20: error: ‘IOWIDTH’ undeclared (first use in this function) | 1 | `popmenu` |
| does not compile: properties.c:153:22: error: invalid use of undefined type ‘struct _glist’ | 1 | `properties` |
| does not compile: scope~.c:113:45: error: ‘THISGUI’ undeclared (first use in this function) | 1 | `scope~` |
| its outlets, one per creation word, each send the messages of that word's type: no line of a descriptor says so, and the one the generator writes counts them alone | 1 | `routetype` |

Reading them:

- `s_stuff.h` is Pd's internal header of the MIDI and scheduler internals, which pdlang's `externals/include`
  does not have. Its `m_imp.h` and `g_canvas.h` are the runtime's own (pdlang's `externals/include`): the functions
  a class's connection test needs (`obj_findsignalscalar`, the connection traverser that ELSE's
  `Source/Shared/magic.c` walks, answered from the inlets the compiled patch connects) and a few canvas functions
  declared only, with `t_class` and `t_glist` opaque, so a source that reads a class's or a canvas's fields does
  not compile (`invalid use of undefined type`) and a call the runtime does not define is refused by its name. What
  became of each class those two headers held back is under "Pd's internal headers" below.
- A call into `Source/Shared` (the file is named in the row) is a function the class's source does not define. A
  manifest row has one source, and a second one would not admit these classes as the runtime stands:
  `Source/Shared/buffer.c` also calls Pd's array functions (`garray_*`), which the runtime does not define, and
  `Source/Shared/random.c`'s `get_seed` reads the wall clock (`time`).
- `calls free`, `malloc`, `realloc`: memory outside Pd's `getbytes`, which the runtime meters.
- `calls garray_class`: a class that reads a Pd table, which the runtime lets reach its table calls only when the
  manifest lists it on a `tables` line (README.md, "The tests"). `tabplayer~` and `tabwriter~` need more than
  that line: a bound name and `value_getfloat`, a writer at perform time (pdlang's docs/DESIGN-extrt-tables.md).
- The rest are the generator's own measurements: a crash or a failed constructor or `dsp` method under the runtime with
  no creation argument, a list outlet of several lengths, a signal inlet's scalar it cannot explain.
  `fdn.rev~`, refused by the generator's run over every class with the runtime's post (`heap full (33554448 bytes
  requested)`: its constructor mallocs 2^size floats, `-size 23` by default, 32 MiB, past the runtime's 8 MiB
  heap), is described from the vector `-size 16`: the manifest's two `heappow2` lines give the defaults and
  bounds its source reads (`-size n` clipped to 16..30, `-max m` raised to 4) and the values the generator
  measures the grid of both flags at (`-size` 16, 17, 18; `-max` 16, 256, 1024), which its descriptor's
  `heap_pow2` line (format 9) fits exactly at 48 and 96 kHz: 4 x 2^n + 28 x m + 112 bytes, with the runtime's block
  headers. Its `heap_ctor` is the line's sum at the defaults, 33583216 bytes, and its `upto` the runtime's heap,
  8388608 bytes: pdlang builds up to `-size 20` at the default `-max` (`pel_fdn_16`, `pel_fdn_20`, and
  `pel_fdn_msg` with `-max 16` and floats into its `time` and `damping` inlets) and refuses the bare box and
  `-size 21` by name (`pel_fdn_refused_bare`, `pel_fdn_refused_21`). Its constructor never moves past `-exp`, so
  its loop over the creation atoms never ends, in Pd too: the manifest's `ctorhang` line has the generator measure
  that (the constructor still running after 10 s), its `flags` line's `-exp hangs` entry has pdlang refuse the
  flag by name (`pel_fdn_refused_exp`), and its `exp` message sets the mode. The native build's `t_int` is 8
  bytes, wasm32's and thumbv7em's 4, so the rule measured natively is an upper bound there.
  `xmod~`, whose perform routine reads Source/Shared/buffer.c's sine table (`read_sintab`) and whose setup never makes
  it (`init_sine_table`, which `fm~`, `pm~`, `rotate~`, `xgate~` and others call in theirs), is described: the
  manifest's `needs xmod~ init_sine_table` line has the generator make the table before its setup, and its
  descriptor's `needs` line names the function and the 27 classes of the manifest whose code calls it. ELSE's build
  links every class into one library (`else_shared`, CMakeLists.txt), so in Pd a box of one of them makes the table
  for `xmod~`, and a lone `xmod~` reads a null table and crashes: pdlang builds it beside a box of such a class
  (`pel_xm_fm`, `pel_xm_args`) and refuses a patch with none by name (`pel_xm_refused_alone`). Its main inlet,
  like `fm~`'s and `pm~`'s, is a `CLASS_MAINSIGNALIN` field the constructor sets to the first frequency: unconnected,
  it reads that frequency in Pd and in pdlang's build (`pel_mi_xmod`, `pel_mi_fm`, `pel_mi_pm`).
  `xgate~` and `xselect~`, refused before for a list outlet the `sends` measurement does not cover, are described: their
  status list (`<channel> 0`, sent from the perform routine when a channel's fade ends) is measured from the
  perform routine (pdlang's docs/DESIGN-externals.md 2.7), and a box of two channels or more is refused by name
  (their rows are their own: OWN_ROWS below).

## Pd's internal headers

The classes whose source, or a `Source/Shared` header it includes, includes Pd's `m_imp.h` (75, 71 of them
through `magic.h`) or `g_canvas.h` (68, through `nlist.h`, `dict.h`, `del.h` or their own source), which pdlang's
`externals/include` did not have, and their outcome with the runtime's own headers, grouped ("held out" is a
described class whose row is not exact, "no row" one pdlang does not build: "The tests" has each reason):

| Header | Outcome | Classes |
|---|---|---|
| `m_imp.h` | described, its row exact | `allpass.2nd~`, `allpass.filt~`, `bandpass~`, `bandstop~`, `bl.imp2~`, `bl.imp~`, `bl.saw2~`, `bl.saw~`, `bl.square~`, `bl.tri~`, `bl.vsaw~`, `cosine~`, `cusp~`, `dust~`, `eq~`, `fbsine2~`, `fbsine~`, `ffdelay~`, `formant~`, `formlet~`, `gaussian~`, `gbman~`, `gendyn~`, `henon~`, `highpass~`, `highshelf~`, `ikeda~`, `impulse2~`, `impulse~`, `latoocarfian~`, `lfnoise~`, `lincong~`, `logistic~`, `lorenz~`, `lowpass~`, `lowshelf~`, `mix~`, `moog~`, `op~`, `paf~`, `pan.stereo~`, `pan2~`, `pan~`, `parabolic~`, `pimp~`, `pluck~`, `pulse~`, `quad~`, `rampnoise~`, `randpulse2~`, `randpulse~`, `resonant~`, `saw2~`, `saw~`, `sine~`, `square~`, `standard~`, `stepnoise~`, `tempo~`, `tri~`, `vosim~`, `vsaw~`, `wavetable~`, `width~`, `wt2d~`, `imp2~`, `imp~`, `wt~` |
| `m_imp.h` | refused: calls garray_class | `tabplayer~`, `tabwriter~` |
| `m_imp.h` | refused: does not compile: bicoeff.c:128:29: error: ‘THISGUI’ undeclared (first use in this function) | `bicoeff` |
| `m_imp.h` | refused: does not compile: else.c:30:44: error: invalid use of undefined type ‘struct _class’ | `else` |
| `m_imp.h` | refused: does not compile: needs ../Extra/else_tcl_utils.h | `colors` |
| `m_imp.h` | refused: does not compile: needs opus.h | `pdlink~` |
| `m_imp.h` | refused: does not compile: numbox~.c:187:18: error: invalid use of undefined type ‘struct _glist’ | `numbox~` |
| `g_canvas.h` | described, its row exact | `brown~`, `closebang`, `initmess`, `loadbanger`, `lb` |
| `g_canvas.h` | refused: calls cJSONUtils_GetPointerCaseSensitive | `dict.add`, `dict.delete`, `dict.get`, `dict.has`, `dict.set` |
| `g_canvas.h` | refused: calls canvas_getrootfor | `del.in~`, `del.out~`, `fonts`, `metronome`, `del~` |
| `g_canvas.h` | refused: calls binbuf_add | `dict.define`, `dict`, `nlist.define`, `nlist` |
| `g_canvas.h` | refused: calls nlist_get | `nlist.depth`, `nlist.iter`, `nlist.len`, `nlist.traverse` |
| `g_canvas.h` | refused: calls nlist_dirty | `nlist.append`, `nlist.insert`, `nlist.prepend` |
| `g_canvas.h` | refused: calls cJSON_GetArraySize | `dict.keys`, `dict.size` |
| `g_canvas.h` | refused: calls nlist_clear_nodes | `nlist.delete`, `nlist.set` |
| `g_canvas.h` | refused: calls nlist_count_leaves | `nlist.flat`, `nlist.get` |
| `g_canvas.h` | lowered by pdlang: pdlang's control layer reads the name of a box with nothing wired into it as a canvas's and removes the box: the GUI methods sent there (vis, dirty, goprect, donecanvasdialog) are dropped with a warning, every other message is refused by name (pdlang docs/DESIGN-else-canvas.md); its rows link canvas.setname.c into the oracle | `canvas.setname` |
| `g_canvas.h` | lowered by pdlang: pdlang's desugaring drops the box with its connections and a never-fires warning: only Pd's editor sends its canvas the click it bangs on (pdlang docs/DESIGN-externals.md); its rows link click.c into the oracle | `click` |
| `g_canvas.h` | lowered by pdlang: pdlang's desugaring replaces a box fed only bangs, its right inlet free, with a vanilla message box of its arguments' messages (pdlang docs/DESIGN-externals.md); its rows link message.c into the oracle | `message` |
| `g_canvas.h` | lowered by pdlang: pdlang's desugaring replaces the box with an init bang into samplerate~ and its arithmetic, a [value] name argument refused (its C calls value_get; pdlang docs/DESIGN-externals.md); its rows link nyquist~.c into the oracle | `nyquist~` |
| `g_canvas.h` | lowered by pdlang: pdlang's desugaring replaces the box with an init bang into samplerate~ and its arithmetic, a [value] name argument refused (its C calls value_get; pdlang docs/DESIGN-externals.md); its rows link sr~.c into the oracle | `sr~` |
| `g_canvas.h` | lowered by pdlang: pdlang's loader replaces a box fed only bangs with an init number box of value 0, which sends 0 at load and on a bang as canvas.edit does with no editor (pdlang docs/DESIGN-else-canvas.md); its rows link canvas.edit.c into the oracle | `canvas.edit` |
| `g_canvas.h` | lowered by pdlang: pdlang's loader replaces a box whose names are creation arguments, with nothing wired into it, with a vanilla [r] per name it binds (realised against the canvas its depth walks to, -local per canvas) into a route giving a list of one atom as its atom, and a box fed `symbol` messages or lists of one or two names, at load or while the patch runs, with the plain [r] of each name they may bind into either of its two name slots, bound after the patch's boxes and passing on while that slot holds that name, the boxes bound to one name newest bind first; `clear` empties both slots and `bang` sends them out (pdlang docs/DESIGN-else-canvas.md); its rows link receiver.c into the oracle | `receiver` |
| `g_canvas.h` | lowered by pdlang: pdlang's loader replaces a box whose names are creation arguments, with nothing wired into its name inlets, with a vanilla [s] per name, the first name sent first (pdlang docs/DESIGN-else-canvas.md); its rows link sender.c into the oracle | `sender` |
| `g_canvas.h` | lowered by pdlang: pdlang's loader replaces a box with a free right inlet with vanilla boxes that send the stored message on a bang and pass every other message through (pdlang docs/DESIGN-externals.md); its rows link default.c into the oracle | `default` |
| `g_canvas.h` | lowered by pdlang: pdlang's loader replaces the box with vanilla boxes that send the instance's arguments (pdlang docs/DESIGN-externals.md); its rows link args.c into the oracle | `args` |
| `g_canvas.h` | lowered by pdlang: pdlang's loader writes the canvas environment its depth walks to into the box, whose symbols its control layer realises against it: a constant at compile time, a run-time symbol from a finite set by a lookup (pdlang docs/DESIGN-else-canvas.md); its rows link dollsym.c into the oracle | `dollsym` |
| `g_canvas.h` | refused: calls __strcat_chk | `messcoll` |
| `g_canvas.h` | refused: does not compile: buffer.c:94:5: error: unknown type name ‘t_template’; did you mean ‘t_sample’? | `buffer` |
| `g_canvas.h` | refused: does not compile: button.c:102:38: error: ‘THISGUI’ undeclared (first use in this function) | `button` |
| `g_canvas.h` | refused: does not compile: canvas.active.c:187:25: error: invalid use of undefined type ‘struct _glist’ | `canvas.active` |
| `g_canvas.h` | refused: does not compile: canvas.bounds.c:56:33: error: invalid use of undefined type ‘struct _glist’ | `canvas.bounds` |
| `g_canvas.h` | refused: does not compile: canvas.gop.c:15:29: error: invalid use of undefined type ‘struct _glist’ | `canvas.gop` |
| `g_canvas.h` | refused: does not compile: canvas.mouse.c:33:35: error: invalid use of undefined type ‘struct _glist’ | `canvas.mouse` |
| `g_canvas.h` | refused: does not compile: canvas.name.c:22:32: error: invalid use of undefined type ‘struct _glist’ | `canvas.name` |
| `g_canvas.h` | refused: does not compile: canvas.pos.c:14:29: error: invalid use of undefined type ‘struct _glist’ | `canvas.pos` |
| `g_canvas.h` | refused: does not compile: canvas.vis.c:56:33: error: invalid use of undefined type ‘struct _glist’ | `canvas.vis` |
| `g_canvas.h` | refused: does not compile: canvas.zoom.c:23:62: error: invalid use of undefined type ‘struct _glist’ | `canvas.zoom` |
| `g_canvas.h` | refused: does not compile: fontsize.c:59:29: error: invalid use of undefined type ‘struct _glist’ | `fontsize` |
| `g_canvas.h` | refused: does not compile: function.c:96:38: error: ‘THISGUI’ undeclared (first use in this function) | `function` |
| `g_canvas.h` | refused: does not compile: keyboard.c:222:52: error: invalid use of undefined type ‘struct _glist’ | `keyboard` |
| `g_canvas.h` | refused: does not compile: messbox.c:74:27: error: ‘IOWIDTH’ undeclared (first use in this function); did you mean ‘MIN_WIDTH’? | `messbox` |
| `g_canvas.h` | refused: does not compile: mouse.c:28:25: error: invalid use of undefined type ‘struct _glist’ | `mouse` |
| `g_canvas.h` | refused: does not compile: needs s_stuff.h | `blocksize~` |
| `g_canvas.h` | refused: does not compile: needs vorbis/codec.h | `streamout~` |
| `g_canvas.h` | refused: does not compile: note.c:117:35: error: ‘THISGUI’ undeclared (first use in this function) | `note` |
| `g_canvas.h` | refused: does not compile: openfile.c:26:13: error: invalid use of undefined type ‘struct _glist’ | `openfile` |
| `g_canvas.h` | refused: does not compile: pad.c:90:38: error: ‘THISGUI’ undeclared (first use in this function) | `pad` |
| `g_canvas.h` | refused: does not compile: pic.c:70:28: error: ‘THISGUI’ undeclared (first use in this function) | `pic` |
| `g_canvas.h` | refused: does not compile: popmenu.c:331:20: error: ‘IOWIDTH’ undeclared (first use in this function) | `popmenu` |
| `g_canvas.h` | refused: does not compile: properties.c:153:22: error: invalid use of undefined type ‘struct _glist’ | `properties` |
| `g_canvas.h` | refused: does not compile: scope~.c:113:45: error: ‘THISGUI’ undeclared (first use in this function) | `scope~` |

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

Of the 268 described classes, 267 have a row; the family has 742 rows (with `tests/lib`'s). The manifest's kind of a
class whose row is in the family is the one pdlang derives from its descriptor: 203 `signal`, 5 `mixed`, 56 `control`; the class of a row held out
and a class with no row are `described`.

The family's rows beside the classes' own are the method rows (`scripts/gen_probes.py` `METHOD_ROWS`), which drive
a signal class's message inlets: `pel_m_follow_reset_loadbang`, `pel_m_follow_reset_metro`, `pel_m_follow_times`, `pel_m_lastvalue_float`, `pel_m_xfade_ctor_float`, `pel_m_xfade_ctor_metro`, `pel_m_sine_sync_float`, `pel_m_sine_sync_metro`, `pel_m_saw_sync_metro`, `pel_m_pm6_wired`, `pel_m_pm6_free`, `pel_m_pm6_pan6`, `pel_m_pm4_free`, `pel_m_pm2_free`, `pel_m_ffdelay_time_metro`, `pel_m_ffdelay_freeze_clear`, `pel_m_ffdelay_size_time`.

The ctor rows (`scripts/gen_probes.py` `CTOR_ROWS`) give a class whose descriptor records an inlet's scalar as the
constructor's own (`<inlet>=ctor`: a value the generator cannot compute from the creation arguments, which pdlang's
runtime supplies to the inlet when nothing reaches it) creation arguments that set it, and leave that inlet unconnected: `pel_s_rand_f_ctor` (`rand.f~ -3.7 5.5`), `pel_s_rand_i_ctor` (`rand.i~ -3.7 5.5`), `pel_s_fold_ctor` (`fold~ -0.3 0.4`), `pel_s_wrap2_ctor` (`wrap2~ -0.3 0.4`), `pel_s_rotate_ctor` (`rotate~ 2 0.3`), `pel_s_spread_ctor` (`spread~ 2 2 0.4`), `pel_s_xfade_ctor` (`xfade~ 1 0.3`), `pel_s_xselect2_ctor` (`xselect2~ 2 0.6`), `pel_s_sine_ctor` (`sine~ 440 0.25`), `pel_s_saw_ctor` (`saw~ 330`), `pel_s_tri_ctor` (`tri~ 220`), `pel_s_square_ctor` (`square~ 220`), `pel_s_pulse_ctor` (`pulse~ 220`), `pel_s_impulse_ctor` (`impulse~ 110`).

The rows of the classes pdlang lowers itself with no descriptor (`scripts/gen_suite.py` `LOWERED_BY_PDLANG`, their
C linked into the oracle), each patch with its abstractions beside it: `pel_a_args_bare`, `pel_a_args_break`, `pel_a_args_print`, `pel_a_args_route`, `pel_a_args_sig`, `pel_d_default_args`, `pel_d_default_pass`, `pel_d_default_print`, `pel_d_default_sig`, `pel_f_dsym`, `pel_i_args_lb2`, `pel_ic_f`, `pel_ic_insert`, `pel_ic_lsplit`, `pel_ic_refused_hot`, `pel_j_ny`, `pel_j_refused_sr_out`, `pel_j_sr`, `pel_j_sr_abs`, `pel_k_msg_abs`, `pel_l_ce_bang`, `pel_n_depth`, `pel_n_local`, `pel_o_abs`, `pel_o_sel`, `pel_o_static`, `pel_q_abs`, `pel_r_local`, `pel_t_d1`, `pel_t_d2`.

The forms of `lb` / `loadbanger`, which pdlang's desugaring lowers to vanilla boxes (its C not called; pdlang
docs/DESIGN-externals.md, "ELSE's `lb` / `loadbanger`"), with their rows or the reason pdlang refuses them:

| Form | Outcome |
|---|---|
| `[lb]`, `[lb N]`, `[loadbanger N]` (N truncated, clipped to 1..64) | exact: `pel_c_lb`, `pel_c_loadbanger`, `pel_h_lb_order`, `pel_h_loadbanger`, `pel_i_lb_n`, `pel_i_loadbanger_n`, `pel_i_args_lb2` (into `args`); a connection from an outlet past N is dropped with a `dropped-connection` warning |
| `-init`, `-init N` in the root file and its sub-patches | exact: `pel_i_init_root` |
| `-init` inside an abstraction, its bang staying inside the instance | exact: `pel_i_init_abs` |
| `-init` inside an abstraction, its bang ending in an inlet inside the instance that only stores (the right inlet of `f`, `list split`, `list prepend`, ...), read later by the parent's message | exact: `pel_ic_f`, `pel_ic_lsplit`, `pel_ic_insert` (`insert.pd`'s init: `else/lb -init` into `else/args`) |
| `-init` inside an abstraction, its bang reaching a box outside the instance (an outlet into the parent) or a send to a receiver outside it, or a send named at run time | refused: Pd sends LB_INIT before the parent's connections and later boxes exist, which pdlang does not model (`pel_i_refused_init_out`; through a `[f]`'s hot inlet, `pel_ic_refused_hot`) |
| `-fin`, `-fin N` | exact: `pel_i_fin` (beside `[loadbang]`s and a `[del 0]`) |
| a third argument, a symbol after the count, a symbol other than `-init` / `-fin` | refused: ELSE's constructor posts "[loadbanger]: improper args" and creates no box |

The forms of `initmess`, `sr~`, `nyquist~`, `message` and `click`, which pdlang's desugaring also lowers to
vanilla boxes or drops (their C not called; pdlang docs/DESIGN-externals.md, "ELSE's `initmess`, `sr~` and
`nyquist~`" and "ELSE's `message` and `click`"), with their rows or the reason pdlang refuses them:

| Form | Outcome |
|---|---|
| `initmess` with a float, a list, a selector with atoms, a lone selector, `,` and `;` parts, no arguments, among `[loadbang]`s | exact: `pel_j_im_order`, `pel_j_im_parts`, `pel_c_initmess` |
| `initmess` inside an abstraction, `$` arguments the instance's, its output into the parent | exact: `pel_j_im_abs` |
| a bang into `initmess` (from `loadbang`, `lb`, `bng`, `metro`, `del`, `bang`, a trigger's `b` or `[bang(`) | exact: `pel_j_im_bang`, `pel_c_initmess` |
| `sr~` / `nyquist~` bare, `-khz`, `-ms`, `-sec` (`-khz -sec` is `-ms`), `else/` prefixed, a bang into it | exact: `pel_j_sr`, `pel_j_ny` (inside an abstraction, printing inside it) |
| `sr~` inside two abstraction instances beside a root `lb -init` and `[loadbang]` (Pd's LB_INIT order) | exact: `pel_j_sr_abs` |
| `sr~` / `nyquist~` in the root file | lowered by the desugaring; pdlang's driver knows the prefixed class there, and the bare one with a descriptor of this library on `--ext-path` |
| `sr~` / `nyquist~` inside an abstraction, its output reaching the parent | refused: Pd sends LB_INIT before that connection exists (`pel_j_refused_sr_out`) |
| a message into any of the three that may be more than a bang (`hz`, `khz`, `ms`, `sec`, `click`, a float) | refused: their other methods and Pd's "no method" post are not lowered |
| a `[value]` name argument of `sr~` / `nyquist~`; a float or a third argument to `sr~` | refused: `value_setfloat` on each output is not lowered; the constructor posts "improper args" |
| `sr~` / `nyquist~` in a canvas resampled by a `block~` / `switch~` | refused: its `dsp` method outputs the canvas's rate again when DSP starts |
| an `initmess` `;` part to a name no `[r]` holds, an argument holding a `$` that is not the instance's | refused: the C sends to a name only when something holds it; a message box reads a `$` at message time |
| `message` (`else/message`, the bare name) with a float, a list, a selector with atoms, `bang`, no arguments (a bang), bangs from `loadbang` and a trigger's two `b` outlets | exact: `pel_k_msg` |
| `message` with `,` and `;` parts, banged twice | exact: `pel_k_msg_parts` |
| `message` inside an abstraction, `$` arguments the instance's, its output into the parent | exact: `pel_k_msg_abs` |
| a message into `message` that may be more than a bang (`anything`, `click`, a float), a connection into its right inlet; its `;` parts and arguments as `initmess`'s | refused: the stored message replaced (`anything`, the right inlet's proxy) is not lowered (`pel_k_refused_msg_in`) |
| `click` (`else/click`, the bare name, `click 1`) beside a `[loadbang]` | exact: `pel_k_click` (the box and its connections dropped with a `never-fires` warning; what only it feeds stays and never fires) |
| `click` in a patch with a send to a canvas name (`[s pd-...]`, a `; pd-...` part) | refused: a `click` message to a canvas bangs its `click` boxes |

The creation-argument vectors of `manifest.txt` that hold a symbol atom (pdlang's generator takes them: a symbol
position gives no `argI` rule), and the vectors left out, with what they give:

| Class: vectors | Outcome |
|---|---|
| `pluck~`: `-in` | its descriptor's `variadic` table has the row `[-in] in s s s s s out s` (a fifth signal inlet, the noise that excites the string) beside `[-]` and `[0 400 3000]`, the `inlets` / `outlets` lines' lets; refused: an instance whose lets are a row other than those lines is not lowered (`pel_s_pluck_refused_in`) |
| `lb`: `2`, `-init`, `-init 2`; `loadbanger`: `2`, `-init`, `-fin 2` | a `variadic` table of rows of distinct kinds; the desugaring replaces each box (the forms above), so the table changes no build. Their outlets follow argument 0's value (`lb 3` has three, the `[2]` row two), which a row of the table cannot say: pdlang lowers them by the desugaring, never by their descriptor |
| `initmess`: `-2.5 foo` | a float before a symbol keeps the heap rule of the float vectors (`count * 16`). The messages whose first atom is a symbol measured beside them (`bar`, `foo 1 2`, `symbol x`: 16, 32 and 16 bytes for 1, 3 and 2 atoms) fit no heap rule with them, so those vectors stay out; the desugaring does not call its C |
| `order`: `3`, left out | its lets do not change, but its list outlet's length follows the argument (2 atoms with none, 4 with `3`): the generator refuses the class with that vector (a list outlet of one constant length only) |

The shapes for which Pd's `dsp` gives a class's output more than one channel (`signal_setmultiout`), which pdlang's
one-channel signals do not have: the generator probes them for the classes `manifest.txt` lists under `multiout`
(the descriptor's `multiout` line; pdlang docs/DESIGN-externals.md 2.3), and pdlang refuses each by name:

| Form | Outcome |
|---|---|
| `ffdelay~` with no or one float creation argument, a one-atom `time`, `set`, `size`, `freeze`, `clear`, a float into its right inlet | exact: `pel_s_ffdelay`, `pel_m_ffdelay_time_metro`, `pel_m_ffdelay_freeze_clear`, `pel_m_ffdelay_size_time` |
| `ffdelay~` with two or more float creation arguments and a signal into its right inlet | exact: `pel_w_ffdelay_sig2` (Pd's channel count is then that signal's, one) |
| `ffdelay~` with two or more float creation arguments (`-samps` and `-size`'s value among them) and no signal into its right inlet | refused: Pd's output has one channel per delay time, pdlang's signals one (the descriptor's `multiout` line `args=1`; `pel_w_ffdelay_refused_args`). `-size <f>`'s value counts, so `ffdelay~ -size 100 10` is refused though Pd's has one channel |
| a `time` message of two or more atoms that reaches `ffdelay~` with no signal into its right inlet, from a message box or at run time | refused: Pd's output then has one channel per atom (`m:time=1`; `pel_w_ffdelay_refused_time`, `pel_w_ffdelay_refused_rtime`), even where a float into the right inlet or a one-atom `time` would bring it back to one |
| a one-atom `list` into an oscillator or noise whose `list` sets its frequencies (`cosine~`, `cusp~`, `dust~`, `fbsine2~`, `gaussian~`, `gbman~`, `henon~`, `ikeda~`, `impulse~`, `impulse2~`, `latoocarfian~`, `lfnoise~`, `lincong~`, `logistic~`, `lorenz~`, `parabolic~`, `pimp~`, `pulse~`, `quad~`, `rampnoise~`, `randpulse~`, `randpulse2~`, `saw~`, `saw2~`, `sine~`, `square~`, `standard~`, `stepnoise~`, `tri~`, `vsaw~`, `imp~`, `imp2~`, the seven `bl.*`, `gendyn~`; `formant~`, `paf~`, `vosim~` too) | exact: `pel_w_saw_list1` |
| a `list` of two or more floats into one of those with no signal into its left inlet, from a message box or at run time | refused: Pd's output then has one channel per frequency (`unconnected=0 m:list=1`; `pel_w_saw_refused_list`); with a signal into the left inlet Pd's channel count is that signal's, one. `formant~`'s, `paf~`'s and `vosim~`'s `m:list=1` is refused whatever reaches their signal inlets |
| a one-atom `freq`, `reson`, `slope`, `db`, `attack` or `decay` into a filter (`allpass.2nd~`, `allpass.filt~`, `bandpass~`, `bandstop~`, `eq~`, `formlet~`, `highpass~`, `highshelf~`, `lowpass~`, `lowshelf~`, `moog~`, `resonant~`) | exact: `pel_w_bandpass_freq1` |
| one of those messages of two or more atoms into the filter | refused: Pd's output then has one channel per atom, whatever reaches its signal inlets (`m:freq=1` ...; `pel_w_bandpass_refused_freq`) |
| a one-atom `cf` or `bw` into `formant~` or `paf~` (`cf` into `vosim~`) | exact: `pel_w_formant_cf1`, `pel_w_paf_cf1` |
| a `cf` or `bw` of two or more atoms into one of them | refused: one channel per atom (`m:cf=1`, `m:bw=1`; `pel_w_formant_refused_cf`, `pel_w_paf_refused_cf`) |
| a one-atom `tempo`, `set` or `swing` into `tempo~` | exact: `pel_w_tempo_tempo1` |
| one of those of two or more atoms | refused: one channel per atom (`m:tempo=1 m:set=1 m:swing=1`; `pel_w_tempo_refused_tempo`) |
| `get~` with no or one creation argument | exact: `pel_s_get`, `pel_w_get_arg1` |
| `get~` with two or more float creation arguments or a `list` of two or more | refused: one channel per channel number (`args=1 m:list=1`; `pel_w_get_refused_args`) |
| `mtx.mc~` with two or more float creation arguments; `op~` with two or more and no signal into its right inlet | refused (`args=1`; `op~`'s `unconnected=1 args=1`): `mtx.mc~ 1 2`'s output has two channels. Every float counts, so `mtx.mc~ 2 1` and a ramp time as third argument are refused though Pd's has one channel |
| a `ch 1` into a noise whose `ch` sets its channel count (`brown~`, `dust~`, `dust2~`, `gray~`, `lfnoise~`, `pink~`, `rampnoise~`, `rand.f~`, `rand.i~`, `randpulse~`, `randpulse2~`, `stepnoise~`, `velvet~`, `white~`), an `n 1` into `group~`, `xgate.mc~` or `xselect.mc~`, an `outs 1` into `mtx.mc~` | exact: `pel_x_white_ch1`, `pel_x_group_n1`, `pel_x_mtx_outs1` |
| one of those messages whose first atom is above 1, or one only the running patch knows (a counter's `ch $1`) | refused: Pd's output then has as many channels as the value, truncated (`v:ch=1`, `v:n=1`, `v:outs=1`; `pel_x_white_refused_ch`, `pel_x_white_refused_rtch`, `pel_x_group_refused_n`, `pel_x_mtx_refused_outs`). The value is compared before Pd truncates it, so `ch 1.5` is refused though Pd's has one channel; `brown~`'s `ch` only while no signal reaches its inlet (`vunconnected=0`), the others' whatever reaches theirs |
| `repeat~`, `group~` or `xgate.mc~` with a first creation argument above 1, `mtx.mc~` with a second one | refused: Pd's output has that many channels, `repeat~`'s that many copies of its input (`arg0=1`, `mtx.mc~`'s `arg1=1` beside its `args=1`; `pel_x_repeat_refused_arg`); with none they build (`pel_s_repeat`, `pel_s_group`, `pel_s_xgate_mc`) |
| a float into `repeat~` | refused: pdlang does not lower the float method of a C external's main signal inlet (`v:float=1` names the shape it would make; `pel_x_repeat_refused_float`) |
| `xselect.mc~ -n <n>`, a noise's `-ch <n>` | refused for an `<n>` above 1: the flag sets what the method of its `v:` entry does (`v:n=1`, `v:ch=1`; `pel_x_xselect_refused_n`); other symbol creation arguments build (`pel_sy_white_seed`) |

The classes whose inlets and outlets a creation value or the number of creation arguments sets: pdlang builds
only the lets of a descriptor's `inlets` / `outlets` lines, so the generator probes the first three float creation
atoms of the classes `manifest.txt` lists under `letvalues` at a grid of values, and the descriptor's `letvalues`
line lists the ranges of values that give those lets (`arg0=<2`, `arg0=<=2`, `arg0=<1,2..<3`); it probes the
vectors of 0 to 3 atoms of those whose argument count sets them (a `variadic table`); pdlang refuses each other
shape by name (pdlang docs/DESIGN-externals.md 2.3):

| Form | Outcome |
|---|---|
| `xfade~`, `rotate~`, `spread~`, `mtx~`, `select~`, `unmerge~`, `xgate2~`, `xselect2~`, `pan~`, `autofade~`, `autofade2~` with no creation argument, or with the one that sets their lets at a value that gives the descriptor's lets (`xfade~ 1 0.3`, `rotate~ 2 0.3`, `spread~ 2 2 0.4`, `xselect2~ 2 0.6`, `select~ 2`), including a value Pd clips or truncates to those lets (`xfade~ 0`, `xfade~ 1.5`, `rotate~ -1`) | exact: `pel_s_xfade`, `pel_s_xfade_ctor`, `pel_s_rotate`, `pel_s_rotate_ctor`, `pel_s_spread`, `pel_s_spread_ctor`, `pel_s_mtx`, `pel_s_select`, `pel_s_unmerge`, `pel_s_xgate2`, `pel_s_xselect2`, `pel_s_xselect2_ctor`, `pel_s_pan`, `pel_s_autofade`, `pel_s_autofade2`, `pel_z_xfade_0`, `pel_z_xfade_1p5`, `pel_z_rotate_m1` |
| `xfade~ <n>` (`arg0=<2`: 2n signal inlets and the mix, n outlets, n truncated), `rotate~ <n>` (`arg0=<3`: values below 2 are 2), `spread~ <ins> <outs>` (`arg0=<3 arg1=<3`), `mtx~ <ins> <outs>` (`arg0=<2 arg1=<2`), `select~ <n>` (`arg0=2..<3`: n signal inlets, below 1 one), `unmerge~ <n>`, `xselect2~ <n>` (`arg0=<3`), `xgate2~ <n>`, `pan~ <n>` (`arg0=<=2`: the float itself counts the outlets, so 2.5 makes three), `autofade~ <ms> <ch>` (`arg1=<2`), `autofade2~ <in> <out> <ch>` (`arg2=<2`), `xgate~ <n>`, `xselect~ <n>` (`arg0=<2`), with another value up to 8: the manifest lists the eleven of one atom under `letshapes`, and each descriptor's `letshapes` line has the lets, heap and inlet scalars of each other value of the grid (`xfade~ 2`: five signal inlets, the mix's scalar on inlet 4, two outlets) | exact, a signal into the last inlet and the last outlet read: `pel_ys_xfade_2`, `pel_ys_xfade_2p5`, `pel_ys_rotate_3`, `pel_ys_select_1`, `pel_ys_select_3`, `pel_ys_select_7`, `pel_ys_lib_select_3` (also linked with the classes' library), `pel_ys_unmergesig_3`, `pel_ys_xgate2_3`, `pel_ys_xselect2_3`, `pel_ys_pan_3`, `pel_ys_autofade_2`, `pel_ys_autofade2_2`, `pel_ys_xgate_2`, `pel_ys_xselect_2` |
| `spread~ <ins> <outs>`, `mtx~ <ins> <outs>` with a value outside the ranges | refused: Pd's box has other inlets and outlets than the descriptor's, which pdlang builds (the descriptor's `letvalues` line, of two atoms, has no `letshapes` rows: their joint heap is not measured; `pel_y_spread_refused_3_2`, `pel_y_spread_refused_2_3`, `pel_y_mtx_refused_2`). The ranges were measured on a grid, the integers -2 to 8, each +- 2^-8, and -100; a range ends at 8, past which nothing was measured |
| `delace`, `shift`, `unmerge`, `selector` with no creation argument or one that gives the descriptor's lets (`delace 2`, `selector 2`) | exact: `pel_c_delace`, `pel_c_shift`, `pel_c_unmerge`, `pel_v_selector` |
| `delace <n>`, `unmerge <n>`, `selector <n>` (`arg0=<3`), `shift <n>` (`arg0=<2`), `router <n>` (`arg0=<3`), `robin <n>` (`arg0=<2`), `listspread <n>` (`arg0=<1,2..<3`: 1 makes one outlet) with another value up to 8: the manifest lists the seven under `letshapes`, and each descriptor's `letshapes` line has the lets, heap, proxies and sends of each other value of the grid (`router 5`: five outlets; `selector 6`: six proxy inlets, the last the control one) | exact: `pel_yl_shift_2`, `pel_yl_delace_3` and `pel_yl_unmerge_3` (floats into them), `pel_yl_selector_3`, `pel_yl_selector_6`, and `pel_yl_robin_3`, `pel_yl_router_3`, `pel_yl_router_5`, `pel_yl_listspread_1`, `pel_yl_listspread_4` (the two `listspread` rows leave its outlets unconnected: the `pel_lsp_*` rows print them) |
| a float, a bang, a list or a message with names into `robin`, `router` or `changed`, whose data method is `anything`: the manifest lists the three under `echoparts`, and each descriptor's `echoparts` line says which outlets send the message whole (`*`, every one of a box of any size); a bang into `changed` sends the last message either inlet got, its creation atoms before any (the manifest's `stored`) | exact: `pel_c_robin`, `pel_c_router`, `pel_c_changed`, `pel_rob_f`, `pel_rob_mix`, `pel_rob_set`, `pel_rob_type` and `pel_rob_one` (the kind of each message, through a `route`), `pel_rob_six`, `pel_rob_names` (12 names), `pel_rou_f`, `pel_rou_mix`, `pel_rou_off`, `pel_rou_one`, `pel_rou_six`, `pel_chg_f`, `pel_chg_mix`, `pel_chg_twice` (one message sent twice), `pel_chg_rin` and `pel_chg_rkinds` (the right inlet), `pel_chg_one`, `pel_chg_init` and `pel_chg_fresh` (the creation atoms), `pel_chg_chain` (one after another), `pel_v_changed`, `pel_v_chg_out1`; a symbol made at run time is refused (`pel_rob_refused_runsym`) |
| a list of two or more floats into `unmerge`, `delace`, `sort`, `routeall` with no creation argument or one, or a one-outlet class that sends each float of the list it got changed (`ceil`, `floor`, `rint`, `trunc`, `sign`, `tanh`, `hz2rad`, `rad2hz`, `rescale`, `cents2ratio`, `ratio2cents`, `fold`, `wrap2`, `quantizer`; the empty list of `cents2ratio`, `ratio2cents`, `fold` and `wrap2` sends one float, `quantizer`'s the empty list): the manifest lists the 18 under `listsends`, and each descriptor's `listsends` line has the rule that gives what each outlet sends for a list of every length (`unmerge`'s groups, `delace`'s deal, `sort`'s indexes then the sorted list, `routeall`'s one outlet) | exact: `pel_ll_unmerge_3`, `pel_ll_unmerge_2_0`, `pel_ll_unmerge_3_1`, `pel_ll_unmerge_4_3`, `pel_ll_unmerge_bare`, `pel_ll_delace_2`, `pel_ll_delace_3`, `pel_ll_delace_4` (lists of 2 to 12 or 14 floats), `pel_ll_ceil`, `pel_ll_rescale`, `pel_ll_fold` (its empty list too), `pel_ll_sort`, `pel_ll_routeall` (its unmatched outlet), `pel_ll_quantizer_bang` (a bang and the empty list, each the empty list on) |
| a list with names into `delace`, `unmerge`, `slice` or `listspread`, `symbol <name>` into them (Pd's list of one name), and a message of another selector into `unmerge`, which takes the selector as the list's first atom: the manifest lists the four under `symatoms`; each name leaves from the outlet the rule of `delace`'s, `unmerge`'s or `slice`'s `listsends` line gives its atom, and `listspread` sends it as a symbol (its `outshapes` line) | exact: `pel_del_mix`, `pel_unm_mix` and `pel_lsp_sym` (a name first, in the middle and last; also linked with the classes' library), `pel_del_one`, `pel_unm_one`, `pel_lsp_one` (one atom, the empty symbol), `pel_unm_any`, `pel_unm_six`, `pel_del_post` (`foo` into `delace`: Pd's post) and `pel_lsp_bad` (a name first into `listspread`: its own post), `pel_del_run`, `pel_unm_run` and `pel_lsp_run` (floats known only at run time beside the names), `pel_del_chain` and `pel_unm_chain` (into `changed`, which tells a list of one name from the name), `pel_sl_mix` (also linked with the library), `pel_sl_names_neg` and `pel_sl_names_zero` (`slice 2`, `slice -2`, a bare `slice`), `pel_sl_one`, `pel_sl_run`, `pel_sl_chain` and `pel_sl_rin_sym` (one name with the count inlet fed); a name made at run time is refused (`pel_del_refused_runsym`) |
| a word a class has no method for, with names after it (`foo 1 a`): nothing is called, and Pd posts `<class>: no method for 'foo'`, as for floats after it | exact: `pel_del_word`, `pel_lsp_word`, `pel_sl_post`, `pel_ceil_word` |
| a message with names, a bang, a float or a symbol into `routeall` with no creation argument or one, a float or a name: it sends the message on whole, from the outlet its C picks by the atom its index inlet names; the manifest lists it under `echoparts` and `symatoms`, and its descriptor's `echoparts` line says that both outlets send the message whole | exact: `pel_rta_mix` (`routeall foo`, `routeall 1` and a bare one; also linked with the library), `pel_rta_one` (one atom or none), `pel_rta_types` (`routeall list`, `symbol`, `bang` and `float`), `pel_rta_index` (the index inlet fed), `pel_rta_run` (floats known only at run time beside the names), `pel_rta_chain` (each outlet into a `changed`, which tells `list 5` from the float); a name made at run time is refused (`pel_rta_refused_runsym`); with two to five creation arguments too, the row below |
| a float or a list of floats into `op` whose right inlet is not fed: it sends max(L, k) atoms, k its right operand's floats (`op + 10 20` given a float sends two): the manifest lists it under `listsends`, and its descriptor's `listsends` line has that rule (`float=widest:0 list=widest:0`) and its `msgheap` line the buffer it grows to the message it sends | exact: `pel_ll_op_2_float` (floats into `op + 10 20`), `pel_ll_op_1` and `pel_ll_op_3` (the empty list, a float and lists of 1 to 6 floats into `op * 10` and `op - 10 20 30`) |
| a float or a list of floats into `slice`: it cuts the list in two at its count n (creation atom 0 or its inlet 1's float, truncated), the atoms past n out of outlet 1 and then the first n out of outlet 0 (the last -n atoms out of outlet 1 for a negative n), all of it out of one outlet when n is 0 or not below the list's length, a float out of outlet 0 at n >= 0 and outlet 1 below: the manifest lists it under `listsends`, and its descriptor's `listsends` line has that rule (`list=split:0:1`) | exact: `pel_sl_pos`, `pel_sl_neg` (the empty list, a float and lists of 1 to 6 floats into `slice 2` and `slice -2`), `pel_sl_zero` (a float and a list into a bare `slice`), `pel_sl_rin_float` (floats with the count inlet fed, the count's sign picking the outlet) |
| a bang into `sort` after a list of two or more floats: it sends that list again, whose length the queue does not keep across calls | dropped with one post (`ext-outlet-shape`, pdlang's docs/DESIGN-compat.md): `pel_ll_sort_drop`, its trace judged with the post left out (`trace-extra`) and its audio exact |
| a list of two or more floats into `unmerge` whose group-size inlet is fed, into `op` whose right inlet is fed, into `slice` whose count inlet is fed, or into `loop` | refused: the lengths `unmerge`, `op` and `slice` then send are known only at run time (`pel_ll_unmerge_refused_rin`, `pel_ll_op_refused_rin`, `pel_sl_refused_rin`); `loop` sends as many messages as its values say, which no rule gives (`pel_ll_loop_refused_list`) |
| one of those seven, or of the eleven signal classes above, with a value above 8 | refused: the grid ends at 8, past which nothing was measured (`pel_yl_router_refused_9`, `pel_ys_select_refused_9`) |
| `chance~`, `match~`, `chance`, `routeall`, `limit` with no or one creation argument, `pack2` with none or two | exact: `pel_s_chance`, `pel_s_match`, `pel_c_chance`, `pel_c_routeall`, `pel_c_limit`, `pel_c_pack2`, `pel_v_pack2` |
| `chance~ <p> <p>...`, `match~ <v> <v>...`, `chance`, `routeall` with two to five creation arguments, `pack2` with one or three to eight: the number of arguments sets their lets, the manifest lists the five under `tablelets`, and each descriptor's `variadic table` has a row per number with its lets, heap, proxies and sends (`routeall`'s take a float or a name at each argument) | exact: `p392t_rta_2`, `p392t_rta_3`, `p392t_rta_4`, `p392t_rta_5` (numbers and names), `p392t_rta_mix` (both in one box, and `symbol`, `list` and `bang`; also linked with the library), `p392t_rta_index` (the index inlet fed), `p392t_chance_2` to `p392t_chance_5`, `p392t_chance_t_2` to `p392t_chance_t_5` (`chance~`), `p392t_match_2` to `p392t_match_5` (`p392t_match_3` also linked with the library), `p392t_pack2_1`, `p392t_pack2_3`, `p392t_pack2_8` |
| those four with six or more creation arguments, `pack2` with nine or more | refused: the table has no row of so many (`pel_y_chance_t_refused_6`, `pel_y_match_refused_6`, `pel_y_chance_refused_6`, `pel_y_routeall_refused_6`, `pel_y_pack2_refused_9`) |
| `limit` with two creation arguments | refused: the value of the second one, not the number of arguments, sets its outlets (`limit 100 1` has two, `limit 100 0` one), and a table row is matched by the number and the kinds of the arguments (`pel_y_limit_refused_2`) |
| the channels of their output | one: of these classes only `select~` calls `signal_setmultiout`, giving its outlet the channels of the selected input, which in pdlang's build is one signal of one channel; `xfade~`, `rotate~`, `spread~`, `mtx~`, `autofade~`, `autofade2~` and `chance~` never make a multichannel outlet (their sources hold no `signal_setmultiout`, `s_nchans` or `CLASS_MULTICHANNEL`) |

A probe of every described class with the runtime, at 0 to 5 float creation atoms and at each value 1 to 4, 0,
-1, 0.5, 1.5 and 2.5 of its first five (pdlang's `tests/tools/ext_descgen.py --survey --manifest manifest.txt
--desc-dir descriptors`), found no other shape whose lets pdlang neither builds nor refuses; one class's
constructor, `rand.hist`'s, crashes at a negative weight from its third atom on, whatever its lets.

Vanilla Pd running ELSE's C crashes there too. `rand.hist`'s constructor keeps each float creation atom, truncated
to an integer, as a weight with no clamp, then fills an array of the weights' sum, one entry per unit of weight.
So a weight of -1 or below crashes it whenever the weights do not sum to 0: with a positive sum the fill counts
that weight down from below 0 and writes on past the array (`rand.hist 1 1 -1`), and with a negative sum the
array's allocation fails and the fill writes through a null pointer (`rand.hist -1`); pdlang's build crashes at
`rand.hist 1 1 -1` as Pd does and runs silently at `rand.hist -1`. Weights summing to 0 (`rand.hist 1 -1`) make
no array, and each bang posts `[rand.hist]: probabilities are null`, in pdlang's build as in Pd's (`pel_rh_zero_sum`,
exact). With `-u` the constructor leaves the fill to the first bang, which crashes the same way
(`rand.hist -u 1 1 -1`; pdlang builds the box, whose first bang runs that fill in ELSE's C; `pel_sy_randhist_u`
draws with `-u` and weights of 1). A `list` clamps each negative
weight to 0 (`pel_rh_zero_sum`'s `1 -1` then draws 0), so no message crashes it this way.

A creation flag whose float sizes the heap is measured from the manifest's `ctorflag` lines: the descriptor's
`flags` line holds its rule over the flag's float, which pdlang counts in the box's heap (`rand.hist -size 1000`,
`mov.avg~ -size 3000`, `ffdelay~ -size 3000`, whose `-size` is a duration; `pel_sz_*`), and the rule of two such
flags together (`rand.hist -size 1000 -eq 1`: its `-eq` table holds `eq` entries per element, 12,000 bytes, past
the 1,024 measured with no flag). A flag that gives the instance other outlet messages is refused by name
(`rand.f -n 3` and `rand.i -n 3` send lists of three from a float outlet: `pel_sz_refused_randf_n`,
`pel_sz_refused_randi_n`). The flags the manifest measures, by class:

- `comb.rev~`: `-size`
- `fbdelay2~`: `-size`
- `fbdelay~`: `-size`
- `ffdelay~`: `-size`
- `mov.avg~`: `-size`
- `mov.rms~`: `-size`
- `rand.f`: `-n`
- `rand.hist`: `-size`, `-eq`
- `rand.i`: `-n`
- `wavetable~`: `-mc`
- `wt2d~`: `-mc`
- `wt~`: `-mc`

A float creation atom that sizes the heap (`mov.avg~ 5000`, `comb.rev~ 2000`) is measured from the class's
manifest vectors, the empty one and vectors that differ at that atom alone: the descriptor's `heap_ctor` is the
empty vector's and its `heap_args` line (descriptor format 3) the atom's rule, which pdlang reads at the box's
largest float from that atom on and counts in the box's heap, `sr` for a duration; for a size the C caps, the
largest heap measured `upto` the largest value, past which pdlang refuses the box by name (`allpass.filt~
200000`: `pel_hf_refused_filt`). The rows `pel_hf_avg5000` and `pel_hf_comb2000` build such boxes exactly, their
library rows too. The classes measured so: `allpass.filt~`, `allpass.rev~`, `comb.rev~`, `fbdelay2~`, `fbdelay~`, `ffdelay~`, `limit~`, `mov.avg~`, `mov.rms~`, `mtx.mc~`, `rand.hist`, `rand.u`, `rms~`, `vu~`.

A heap that grows with the sample rate with no creation atom (a default buffer of `ms * sr / 1000` samples:
`comb.rev~`, `fbdelay~`) is measured at 48, 96 and 192 kHz: the descriptor's `heap_sr` line (descriptor
format 4) is the least step per 48 kHz above 48 kHz that covers each rate's heap, which pdlang adds to
`heap_ctor` at a `--max-sample-rate` above 48 kHz; the C externals library build ran out of heap at 96 kHz
without it. The rows `pel_hs_comb` and `pel_hs_fbdel` build such boxes exactly, their library rows too (the
suite renders at 48 kHz; run with `SR=96000` the same rows pass). The classes measured so, with their step in
bytes:
`comb.filt~` 768000, `comb.rev~` 768000, `fbdelay2~` 384000, `fbdelay~` 384000, `ffdelay~` 192000, `giga.rev~` 713408, `limit~` 288, `pluck~` 384000.

Every class a probe of every class with the runtime showed multichannel for two or more float atoms (creation
arguments or a method's message), or for one atom of a value above one (a creation atom, a method's first atom,
each given 1 to 4), is listed.
No such shape is left that pdlang compiles with one channel where Pd has more.

No row is held out of the family (`scripts/gen_suite.py` `HELD_OUT` is empty).

Rows whose trace check leaves out a post (`TRACE_EXCEPT`, a `trace-except` line of `tests/suite/deviations.tsv`;
their audio is exact):

| Row | Post left out | Why |
|---|---|---|

The classes whose rows are their own, not `scripts/gen_probes.py`'s (`OWN_ROWS`: `scripts/gen_suite.py` builds
them from hand-made patches): a gate or a trigger through attack, sustain and release and a retrigger, their
status messages sent from the perform routine (`adsr~`, `asr~`, `susloop~`); `envgen~`'s envelopes, its status
sent from a method, from the perform routine and from its clock; `ramp~`'s three modes, its clock's bang at each
wrap, clip or reset, messages into its main inlet and signals into its increment, minimum and maximum.
`envgen~`'s sustain point (`-suspoint`, `suspoint`) is refused by name (`pel_egs_*`, its descriptor's `leaks`
line): each attack then takes a block of the heap for its release segments, never freed, which a heap sized for
the constructor cannot serve (README.md):

| Class | Rows |
|---|---|
| `adsr~` | `pel_pf_adsr_sig`, `pel_pf_adsr_ctl` |
| `asr~` | `pel_pf_asr` |
| `susloop~` | `pel_pf_susloop` |
| `envgen~` | `pel_egn_list`, `pel_egn_pf`, `pel_egn_retrig`, `pel_egn_sig`, `pel_egs_flag`, `pel_egs_flagm`, `pel_egs_msg` |
| `ramp~` | `pel_rmp_clip`, `pel_rmp_loop`, `pel_rmp_reset`, `pel_rmp_sig` |
| `xgate~` | `pel_xg_gate`, `pel_ys_xgate_2` |
| `xselect~` | `pel_xs_sel`, `pel_ys_xselect_2` |

The other classes with no row (`scripts/gen_probes.py` `NO_ROW`), with pdlang's error for the patch:

| Classes | pdlang's error |
|---|---|
| `selector` | a message into a C external other than a bang, a float, a list of floats or a message of one of its methods with float arguments (a symbol, `anything` or a run-time symbol: not lowered yet) is not lowered in libpd / pdlang mode (its main inlet's only method is `anything`; `tests/pd/pel_v_selector` drives its proxy inlets) |

Worker hours (wall time): 0.45 for the library's first part, 0.40 for the tests, 1.20 for pdlang's generic fixes and their rows, 0.50 for the runtime's error prefix, separate's row and the method rows, 1.00 for the last-argument inlet scalar, the runtime's allocator and further objects, and their 17 rows, 2.40 for pdlang's shared sources (a manifest's `shared` lines, followed per section by the generator), the runtime's setup pool, its `time` that reads 0 and its 4 MiB heap and 1 MiB object pool, ext_pool_check's per-class known lines, 37 classes described and 3 rows, 0.75 for the compliance suite's shared sources of a row's classes (`ORACLE_SHARED`) and the 29 rows of the classes that call them, a random one seeded by its `seed` method, and a tests/lib row linking them, 0.70 for pdlang's inlet scalar the constructor alone knows (`<inlet>=ctor`, filled by the runtime) and the 6 classes it describes, with their 12 rows, 0.90 for a float into that inlet (the runtime's write of its scalar) and its 2 rows, the runtime's 8 MiB heap and filterdelay~ it describes, and the four classes that stay refused, 0.50 for pdlang's bang outlet of a C external (`c:bang`, sent as a bang on the queue), the rows of chance and tempo it lets through and rand.u's and rand.hist's bang outlets printed, 0.35 for rand.hist's row (a histogram set at load and drawn by bangs, both outlets printed), the result written for the operator, and pm6~ left out: its 9 signal lets are past the arm runtime's 8 and else-ext measures every manifest class on arm, 1.20 for pdlang's library prefix (`else/<class>` is ELSE's class, 2 rows with the oracle's prefix creators) and a C external's load-time `loadbang` call (the runtime's LB_* defines): lb and loadbanger described with 4 rows, initmess described, refused for its `anything` outlet, 1.00 for `args` lowered by pdlang's loader (no descriptor: args.c linked into the oracle) and its 4 rows, 1.00 for `default` lowered by pdlang's loader (no descriptor: default.c linked into the oracle), its 4 rows, and `make check` holding docs/INVENTORY.md to the table, 0.75 for the generator's libm and compiler-runtime symbols (fmin, remainder, cexpf, __divsc3, __mulsc3): the seven bl.* classes (blep.h vendored), gendyn~ and vosim~ described with their 18 rows, bl.imp~'s, bl.imp2~'s and bl.vsaw~'s driven at a positive frequency, and a tests/lib row of vosim~ and gendyn~, 1.50 for lb and loadbanger lowered by pdlang's desugaring (the outlet count, `-init` in Pd's init walk, `-fin` after the load walk), a C external's missing outlet dropped with a warning, and 7 rows, 1.10 for initmess, sr~ and nyquist~ lowered by pdlang's desugaring (initmess at LB_LOAD into the message of its arguments, sr~ / nyquist~ at LB_INIT into samplerate~ and ELSE's float arithmetic), their refusals by name, and 9 rows, 1.00 for message lowered by pdlang's desugaring to a vanilla message box and click dropped with a never-fires warning (no descriptors: message.c and click.c linked into the oracle), their refusals by name, and 5 rows, 1.00 for var and canvas.edit lowered by pdlang's loader (no descriptors: var.c and canvas.edit.c linked into the oracle), their refusals by name, and 10 rows, 0.80 for receiver and sender with creation names lowered by pdlang's loader (no descriptors: receiver.c and sender.c linked into the oracle), their refusals by name, and 17 rows, 1.50 for dollsym lowered by pdlang's loader and control layer (no descriptor: dollsym.c linked into the oracle), its refusals by name, and 6 rows, 2.00 for format lowered by pdlang's control layer (no descriptor: format.c linked into the oracle), its refusals by name, and 8 rows, 0.60 for canvas.setname lowered by pdlang's control layer (no descriptor: canvas.setname.c linked into the oracle), its refusals by name, and 7 rows, 0.85 for the runtime's `obj_list` (Pd's list rule) and pluck~ it describes, with 3 rows and the 4 refused ones of its list trigger and `-in` flag, 0.55 for pdlang's call of a float or list into a main signal inlet whose scalar is the constructor's: pluck~'s list, float and midi trigger rows exact, and `check-inventory` regenerating the table from the inputs it read of the ELSE checkout and the generator's log, committed, 1.00 for pm6~ measured and left out: the generator describes 64 of its 66 methods (pan5 and pan6 dropped); with that limit lifted its class row and two method rows are exact, and its free signal inlets read 0 where Pd's read its constructor's 1, 1.00 for pm6~ described with all 66 methods (pdlang's generator holds 256 a class and refuses a setup past them) and its inlet scalars, with pm2~'s, pm4~'s, fold~'s and wrap2~'s (the probe vectors cut to the arguments a constructor takes): pel_m_pm6_free back in the family, and 4 rows of their free inlets, 1.50 for proxy inlets in pdlang's runtime (an inlet to an object the instance owns forwards its messages): op, pack2 and selector lowered with 5 pel_v_* rows and pel_c_op, pel_c_pack2, changed described with 2 refused rows, lace and merge refused by their list outlets, 0.50 for the generator's repeated probe and a bang outlet described by what it sends: changed's right outlet `c:anything`, and its refused row, 0.50 for moog~'s row measured: the class has no `seed` method, so `get_seed` seeds its noise from the wall clock and vanilla Pd's renders differ from each other second to second, and the suite's clock0.c (a `time` reading 0, as pdlang's runtime's) linked into both builds makes pel_s_moog exact, 1.00 for the generator's vectors with symbol atoms: pluck~'s `-in`, lb's and loadbanger's `-init` / `-fin` and initmess's `-2.5 foo` probed, pel_s_pluck_refused_in pinned to the variadic table's other lets, 1.00 for pdlang's unit with a clock and only signal outlets: ffdelay~ described with its 4 rows, its clock firing measured (Pd's DSP re-sort makes its output two channels, which the runtime has not), and ramp~ kept refused for its message outlet beside them, 0.75 for pdlang's `multiout` descriptor line (the shapes Pd makes multichannel, probed for a class the manifest lists): ffdelay~'s two-time creation and `time` lists refused by name with 3 rows, its two-time box with a signal into its right inlet exact, and a probe of every class for those shapes, 0.60 for the 59 other classes of that probe listed under `multiout` (oscillators' and noises' lists, filters' coefficient lists, formant~'s, paf~'s and vosim~'s `cf` / `bw`, tempo~'s lists, get~'s, mtx.mc~'s and op~'s creation arguments), refused by name with 6 rows and their one-atom shapes exact with 6, and a probe of every class for the shapes a float's value makes multichannel, 1.40 for the `multiout` line's value entries (a creation atom's `arg<i>`, a method's first atom's `v:`, their own `vunconnected` condition): the 19 classes whose `ch`, `n`, `outs` or float sets their channels listed, repeat~'s, group~'s, xgate.mc~'s and mtx.mc~'s creation values with them, refused by name with 7 rows and their value-1 shapes exact with 3, 0.60 for the `letvalues` line and the argument-count vectors: a probe of every described class for the lets a creation value or the argument count sets, the 18 and 6 classes it found refused by name at those shapes with 22 rows, 1.10 for the `letvalues` ranges: each atom measured on a grid of values, the 18 lines written as ranges, `xfade~ 0`, `xfade~ 1.5` and `rotate~ -1` exact and `xfade~ 2.5` refused with 4 rows, 1.00 for rand.hist's negative weights measured in vanilla Pd (its crashes and their rule), `rand.hist 1 -1` exact with 1 row, and the creation-value lets survey kept as the generator's `--survey`, 1.00 for pdlang's suite building a row's classes with the runtime's clock (`-Dtime=pdlang_ext_time`), clock0.c linked into the oracle alone (`ORACLE_ONLY`), the header check taking `setup_<class>`, and 2 rows: moog~ unseeded beside a seeded white~, and a tests/lib row of comb.filt~, 0.70 for names computed once at load folded by pdlang's control layer: a nameless `value` named by `dollsym` and its count named into a nameless `s` through `makefilename` and `dollsym`, and a nameless `s` named by `format` through a `-local` `sender` / `receiver` pair, with 2 rows, 0.90 for a `receiver` with a box wired into it lowered by pdlang's control layer: one symbol once at load binds its name at that load point (a `format`'s, a `symbol` box's, a constant beside a creation name a send reaches before the bind), a second refused by name, with 4 rows, 1.00 for a `receiver` named at load in two instances of one module through a shared `value`'s count: pdlang's walk of the load takes only the arm of a test the load's own values decide, with 1 row, 0.50 for a `receiver` re-bound by `symbol` messages at load or while the patch runs, over the names the run-time queue bounds, first in the new name's bus: 3 refused rows built and 6 new ones, 2 of them refused by name (an open set, a shared name), 1.00 for a `receiver` re-bound by lists of one or two names, emptied by `clear` and asked for its names by `bang`, at load or while the patch runs, in two name slots: 3 refused rows built and 8 new ones, 3 of them refused by name (each list ELSE posts an error for), 1.50 for two or more `receiver`s bound to one name after creation, ordered by their binds while the patch runs: 1 refused row built and 5 new ones, 2 of them refused by name (a nameless `value`'s name, more than 8 slots), 0.80 for the externals runtime's in-place shrink and its undone method calls, with mov.avg~'s shrinking `size`: 1 new row and its -extlib rows, 1.00 for the externals runtime's getbytes with malloc's header for a manifest's `getbytes-header` class, so limit reallocs its getbytes block: limit's descriptor (its header unit and a 1,024-byte `heap_msg`), 1 new row and its -extlib rows, 0.75 for a run-time `size` into mov.avg~ past pdlang's heap minimum: dropped in its -extlib rows and served with a larger host heap (pdlang's `HOST_HEAP`), 2 new rows of one patch and their -extlib rows, 1.50 for the float creation atoms that size the heap (pdlang's `heap_args` descriptor line): a measured census of the described classes, 14 classes' manifest vectors and descriptors, op~'s `heap_ctor`, 3 new rows and their -extlib rows, 1.00 for a heap that grows with the sample rate with no creation atom (pdlang's `heap_sr` descriptor line): the 8 classes' descriptors measured at 48, 96 and 192 kHz, 2 new rows and their -extlib rows, 1.10 for pdlang's table registry (a class's `tables creation` descriptor line, the runtime's `garray_*` over the patch's tables and its `fprintf`): tabreader~ and tabreader described with 9 rows, 4 of them refused by name, and a tests/lib row of tabreader~, 0.55 for conv.filt~ described over the table registry with 7 rows, 1 of them refused by name, and a tests/lib row; each table registered where Pd makes it among the constructors, with 2 rows of a reader made before its table, 0.45 for each table placed among the constructors by its own `#X array` record (several arrays of a graph, a graph beside an empty sub-patch, two canvases deep or in an abstraction), with 6 rows, 0.65 for shaper~, wavetable~ and wt~ described over the table registry (a `tables` line's channel, `ch` for tabreader~ and tabreader, and the `multiout` line's `f:-mc` entry) with 17 rows, 3 of them refused by name, and a tests/lib row of shaper~, 0.75 for wt2d~ described over the table registry with 10 rows, 3 of them refused by name (its `n` by pdlang's refusal of a method that reads an argument Pd does not pass), and a tests/lib row; a tests/lib row of bl.saw~, its wasm32 row judged within a measured tolerance (pdlang's `EXT_LIB_WASM32_TOL`); ext_pool_check making an instance of every class, 0.80 for tabreader's control row kept to indices below its table's last point (its spline mode reads the point after), sort described with 2 rows, 1 of them refused by name (a list of several floats), and closebang refused (its descriptor has no inlets), 0.70 for pdlang's class with no inlet (an empty `inlets` line, CLASS_NOINLET: its load-time `loadbang` call and a connection into it refused by name): closebang described with 3 rows, 1 of them refused, and tabreader's spline row kept below its table's last point, 0.65 for pdlang's `close_sends` descriptor line (the `loadbang` call with LB_CLOSE, measured on the object itself): closebang refused by name in a sub-patch or an abstraction, with 2 rows, 1.10 for pdlang's messages sent from a perform routine (run at the tick end through the instance's perform target, into control boxes, a print or a delay; any other box refused by name): adsr~, asr~ and susloop~ with 4 rows of their own, envgen~ refused by its clock, with 2 refused rows, 0.85 for pdlang's clock that sends beside a signal outlet (its firing queued at the next tick start, its messages its outlet's downstream; the main inlet's float a call): ramp~ and envgen~ lowered with 8 rows of their own, envgen~'s sustain point left without a row, 0.85 for pdlang's `leaks` descriptor line (format 7, measured from a manifest's `leak` lines: a call that takes a heap block it never frees once a creation flag or a message turns that on) and the runtime's inert instance after a call it could not undo: envgen~'s sustain point refused by name with 3 rows, 0.40 for the generator's list outlet sent from a perform routine (its length measured from the routine) and a failed constructor's refusal holding the runtime's post: xgate~ and xselect~ described with 4 rows, 2 of them refused by name, fdn.rev~ and xmod~ refused with their causes measured, 0.45 for pdlang's `needs` descriptor line (format 8, measured from a manifest's `needs` line: a class reading what only other classes' code makes): xmod~ described with 4 rows, 2 of them refused by name, and fdn.rev~'s heap over its two flags read from its source, 0.20 for pdlang's unconnected main signal inlet of a C external read from its CLASS_MAINSIGNALIN field: xmod~, fm~ and pm~ at their creation frequency with 3 rows, and what fdn.rev~'s heap rule takes written down, 1.60 for pdlang's `heap_pow2` descriptor line (format 9, measured from a manifest's `heappow2` lines: a flag's float as a power of two beside a second flag's line, with their defaults and bounds) and the `flags` line's `hangs` entry (a manifest's `ctorhang` line): fdn.rev~ described with 6 rows, 3 of them refused by name, 0.95 for an `lb -init` inside an abstraction whose bang ends in an inlet that only stores, inside the instance, lowered by pdlang's desugaring (insert.pd's init into `list split $1` and `list prepend`), with 4 rows, 1 of them refused (a hot inlet), 0.45 for a C external's outlet that stores into a cold inlet beside a nameless `s` named at load by `makefilename`, lowered by pdlang's run-time queue (the state the outlet writes is any value to the names' interval analysis), with 3 rows, 1 of them refused (an outlet that starts a `del`), 0.50 for the seven control classes of one `letvalues` entry listed under `letshapes` (pdlang's per-value lets: shift, robin, router, selector, listspread, delace and unmerge built at the values of their descriptors' rows), with 12 rows, 2 of them refused (a list into `unmerge 3`, `router 9`), and 4 refused rows built, 0.50 for the eleven signal classes of one `letvalues` entry listed under `letshapes` (pdlang's per-value lets for units: xfade~, rotate~, select~, unmerge~, xgate2~, xselect2~, pan~, autofade~, autofade2~, xgate~ and xselect~ built at the values of their descriptors' rows), with 16 rows, 1 of them refused (`select~ 9`), and 12 refused rows built, 0.30 for the 17 classes that send the list they got listed under `listsends` (pdlang's arms of a list call from the descriptor's rule: unmerge, delace, sort, routeall and 13 one-outlet classes), with 15 rows, 2 of them refused (a fed group size, `loop`), and 2 refused rows built, 0.65 for `quantizer` listed under `listsends` (its empty list sends the empty list) and pdlang's post of an outlet message no arm takes, with 2 rows (`quantizer`'s bang, `sort`'s bang after a list), 0.45 for `op` listed under `listsends` (a float or a list sends max(L, k) atoms) and pdlang's heap of the buffer it grows, with 4 rows, 1 of them refused (its right inlet fed), 0.40 for `slice` vendored and listed under `listsends` (pdlang's rule `split`: a list cut in two at a count, the generator's negative counts), with 5 rows, 1 of them refused (its count inlet fed), 1.75 for `float2bits` listed under `outshapes` (pdlang's shape arms matching each message's selector, the runtime's atom hook `pdlang_ext_call_a`, the generator's measured shapes), with 4 rows, 0.65 for `factor` and `listspread` listed under `outshapes` (the manifest's `outprobes` floats measuring factor's lists of each length and a bang from each of listspread's outlets, a `letshapes` row's own `outshapes`, pdlang's shape arms of a box's row), with 6 rows, 0.95 for `symbol2any` listed under `outshapes` and `symatoms` (the generator's `(s)` selector, a slot admitted by its outlet's shapes, pdlang's given-selector arm and sorted symbol index, plain names echoed), with 7 rows, 3 of them refused (a space, `float`, `inf`), 0.65 for `break` listed under `echoparts` and `symatoms` (pdlang's arm per part of a call's message, a bang and a list into an `anything` method, the generator's measured parts), with 8 rows, 2 of them refused (ten names after the selector, a run-time symbol), 0.75 for `hot` described and `limit` given its messages with names, both listed under `stored` (the runtime's pointer methods, its proxies made before a box's object and its clocks' atom hook, pdlang's arm per message a box can keep, the generator's measured line), with 12 rows, 1 of them refused (a name made from a number), 0.80 for `robin`, `router` and `changed` listed under `echoparts`, `changed` under `stored` too (whole messages, every outlet of a box of any size, what a bang sends of the messages either inlet kept), with 25 rows, 1 of them refused (a run-time symbol), and 2 refused rows built, 1.50 for `delace`, `unmerge` and `listspread` listed under `symatoms` (names in a list placed by the rule of the class's `listsends` line, the generator's probes of it, a heap rule over run-time atoms), with 16 rows, 1 of them refused (a run-time symbol), 0.50 for `slice` listed under `symatoms` and `routeall` under `echoparts` and `symatoms` (a message with names sent on whole beside its `listsends` line, a creation atom that is a name, Pd's post for a word with names after it), with 18 rows, 1 of them refused (a run-time symbol), 0.80 for `chance~`, `match~`, `chance`, `routeall` and `pack2` listed under `tablelets` (the lets, heap, proxies and sends of each argument count), with 21 rows, and 5 refused rows moved to more arguments; 71.25 in all.

Worker hours (wall time) of the signal-inlet magic, counted apart: 1.10 for the runtime's own
`m_imp.h` and `g_canvas.h`, its connection traverser answered from the compiled patch, `Source/Shared/magic.c`
and the classes it lets the generator describe, with their rows, and the outcome of each class those two
headers held back ("Pd's internal headers").
