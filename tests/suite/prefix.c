/* tests/suite/prefix.c: written by scripts/gen_suite.py (do not edit; run the script again). The linked-C oracle's
 * creators `else/<class>` for the classes the rows' boxes write with the library prefix: Pd gives an external
 * it loads from a library's folder that longer name too (src/m_class.c:467-478 at f009fd8d), the oracle calls
 * the classes' setups instead. Each creator creates `<class>` with the box's arguments. */
#include <stdio.h>
#include <string.h>
#include "m_pd.h"

static void *prefix_new(t_symbol *s, int argc, t_atom *argv) {
    typedmess(&pd_objectmaker, gensym(strchr(s->s_name, '/') + 1), argc, argv);
    return pd_newest();
}

static const char *const names[] = {
    "args",
    "canvas.edit",
    "canvas.setname",
    "ceil~",
    "click",
    "closebang",
    "default",
    "dollsym",
    "format",
    "initmess",
    "lb",
    "loadbanger",
    "message",
    "nyquist~",
    "order",
    "receiver",
    "sender",
    "sr~",
    "var",
    "vsaw~",
    0,
};

void pel_prefix_setup(void) {
    char buf[MAXPDSTRING];
    for (const char *const *n = names; *n; n++) {
        snprintf(buf, sizeof buf, "else/%s", *n);
        class_addcreator((t_newmethod)prefix_new, gensym(buf), A_GIMME, 0);
    }
}
