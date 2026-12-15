"""perf_double.py OBJ: software double calls and double libm calls inside the object's perform functions (M4 build)"""
import re, subprocess, sys
LIBM = {"sin", "cos", "tan", "exp", "log", "pow", "sqrt", "atan", "atan2", "tanh", "fabs", "floor", "fmod", "copysign",
        "log10", "log2", "exp2", "sinh", "cosh", "asin", "acos", "ceil", "round", "trunc", "hypot", "exp10"}
def count(obj):
    out = subprocess.run(["arm-none-eabi-objdump", "-dr", obj], capture_output=True, text=True).stdout
    fn, n, m = None, 0, 0
    for l in out.split("\n"):
        h = re.match(r"^[0-9a-f]+ <([^>]+)>:", l)
        if h: fn = h.group(1); continue
        if fn and "perform" in fn:
            r = re.search(r"R_ARM_THM_CALL\s+(\S+)", l) or re.search(r"R_ARM_THM_JUMP24\s+(\S+)", l)
            if r:
                s = r.group(1)
                if s.startswith("__aeabi_d") or s in ("__aeabi_f2d", "__aeabi_i2d", "__aeabi_ui2d", "__aeabi_l2d"): n += 1
                elif s in LIBM: m += 1
    return n, m
if __name__ == "__main__":
    for o in sys.argv[1:]:
        print("%s\t%d\t%d" % (o, *count(o)))
