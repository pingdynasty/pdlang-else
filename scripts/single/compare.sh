#!/bin/bash
# scripts/single/compare.sh: every suite patch rendered (native, 2 s) with the double and the single-precision library,
# (ELSE_SUITE=tests/single for the precision probes) each pair bit-identical or judged by judge.py (pdlang's harness/inexact/tolerance.py); results.tsv in $OUT.
# Env: PDLANG_BIN, PDLANG (a pdlang checkout), HOST_O, EXTRT_LIB, LIB_DOUBLE, LIB_SINGLE; attribute.py then lists the
# converted classes a failing patch uses.
P=${PDLANG_BIN:?the pdlang binary}
ROOT=$(cd "$(dirname "$0")/../.." && pwd)
D=${ELSE_DESCRIPTORS:-$ROOT/descriptors}
S=${ELSE_SUITE:-$ROOT/tests/suite/patches/else}
H=${HOST_O:?pdlang tests/host.c compiled}
RT=${EXTRT_LIB:?libpdlang_extrt.a, native}
LD=${LIB_DOUBLE:?the double native library}
LS=${LIB_SINGLE:?the single native library}
JUDGE=$ROOT/scripts/single/judge.py
mkdir -p "${OUT:-build/single}"; cd "${OUT:-build/single}"
: > results.tsv
for pd in $S/*.pd; do
  n=$(basename $pd .pd)
  ev=""; [ -f $S/$n.events ] && ev=$S/$n.events
  hr=""; [ -n "$ev" ] && hr=--host-receive-all
  if ! $P -c -O2 -fcompat=pdlang -fextrt=external $hr --ext-path=$D -I $S $pd -o $n.o > $n.clog 2>&1; then
    printf "%s\trefused\n" $n >> results.tsv; continue; fi
  ok=1
  for k in d s; do lib=$LD; [ $k = s ] && lib=$LS
    cc $H $n.o $lib $RT -lm -Wl,-dead_strip -o $n-$k 2> $n-$k.llog || { ok=0; break; }
    ./$n-$k $n-$k.f32 $n-$k.trace 48000 96000 $ev > $n-$k.rlog 2>&1 || ok=0
  done
  [ $ok = 1 ] || { printf "%s\trender-failed\n" $n >> results.tsv; continue; }
  if cmp -s $n-d.f32 $n-s.f32 && cmp -s $n-d.trace $n-s.trace; then
    printf "%s\tidentical\n" $n >> results.tsv
  else
    python3 "$JUDGE" $n >> results.tsv
  fi
  rm -f $n-d $n-s $n.o
done
echo done
