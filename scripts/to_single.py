"""scripts/to_single.py SOURCE.c: convert an ELSE class to single precision in place (a spike).

`double` becomes PL_REAL (float unless defined otherwise), the libm calls their float forms (sin -> sinf, ...), and the
floating literals float (1.5 -> 1.5f). Pd's own types (t_float, t_sample) and the class's interface are untouched.
Judge the result against the double build (pdlang's harness/inexact/tolerance.py) before keeping it.
"""
import re, sys

FUNCS = ("pow", "exp", "log", "log2", "log10", "fabs", "copysign", "sin", "cos", "tan", "sqrt", "floor", "ceil",
         "atan", "atan2", "tanh", "sinh", "cosh", "fmod", "round", "trunc", "asin", "acos", "exp2", "hypot")


def convert(s):
    s = re.sub(r"\bdouble\b", "PL_REAL", s)
    # the math.h constants are double: float where they are used, not in a preprocessor line (#ifndef M_PI)
    s = "\n".join(l if l.lstrip().startswith("#") else
                  re.sub(r"\b(M_PI|M_PI_2|M_PI_4|M_2_PI|M_1_PI|M_SQRT2|M_SQRT1_2|M_E|M_LN2|M_LN10|M_LOG2E)\b",
                         r"((float)\1)", l) for l in s.split("\n"))
    for f in FUNCS:
        s = re.sub(r"(?<![\w.])%s\(" % f, f + "f(", s)
    s = re.sub(r"(?<![\w.%])((?:\d+\.\d*|\.\d+)(?:[eE][+-]?\d+)?|\d+[eE][+-]?\d+)(?![\w.])", r"\1f", s)
    # first in the file, so that no comment or condition encloses it
    return "#ifndef PL_REAL\n#define PL_REAL float /* this class in single precision */\n#endif\n" + s


if __name__ == "__main__":
    for p in sys.argv[1:]:
        src = open(p).read()
        open(p, "w").write(convert(src))
