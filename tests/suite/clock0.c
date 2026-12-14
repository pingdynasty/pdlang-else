/* tests/suite/clock0.c: written by scripts/gen_suite.py (do not edit; run the script again). The oracle's
 * clock of a row whose class seeds its generator with random.c's `get_seed` and has no `seed` method:
 * `get_seed` then reads `time(NULL)`, which pdlang's externals runtime reads as 0 and vanilla Pd as the
 * wall clock. Linked into the oracle alone (the row's ORACLE_ONLY argument), this `time` reads 0 there,
 * as the runtime's does in pdlang's build. */
#include <time.h>

time_t time(time_t *t) {
    if (t) *t = 0;
    return 0;
}
