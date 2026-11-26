#!/usr/bin/env python3
"""Statically recompile an IRIX 4 MIPS ECOFF executable (plus its static shared
libraries, e.g. /lib/libc_s) into portable C, for tools/recomp/runtime.c.

    recomp.py --root SYSROOT /usr/lib/uopt OUTDIR [--chunks N]

Everything is translated, the program *and* libc_s, so only system calls need a
native implementation (runtime.c). Control flow model:
  * each discovered function is `uint32_t f_X(uint32_t pc)`, enterable at its entry
    or any resume point (return addresses, jump-table targets, code pointers);
  * `jr ra` returns the target; after every call the caller checks it got its own
    return address back, and otherwise re-dispatches (own resume point) or returns
    it upward. That makes longjmp, tail jumps and computed jumps work without
    special cases, because all guest state lives in emulated registers/memory.
"""
import re
import argparse
import os
import struct
import sys

import rabbitizer

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "sgi"))
from ecoff import ECOFF  # noqa: E402  (no Unicorn needed)


def s16(x):
    return x - 0x10000 if x & 0x8000 else x


class Program:
    def __init__(self, root, guest_path):
        self.guest_path = guest_path
        exe = ECOFF(root + guest_path)
        self.images = [exe] + [ECOFF(root + lib) for lib in exe.libs]
        self.entry = exe.entry
        self.image_end = (exe.end + 0xFFF) & ~0xFFF
        self.code = {}       # addr -> word
        self.regions = []    # (start, end) of executable code
        self.data_words = []  # words found in non-code sections (for pointer scan)
        self.sections = []   # (vaddr, bytes) to load
        self.lib_syms = {}
        for img in self.images:
            for name, vaddr, size, data in img.sections:
                if not size or not data:
                    continue
                self.sections.append((vaddr, data))
                if name in (".text", ".init"):
                    self.regions.append((vaddr, vaddr + len(data)))
                    for i in range(0, len(data) - 3, 4):
                        self.code[vaddr + i] = struct.unpack_from(">I", data, i)[0]
                else:
                    for i in range(0, len(data) - 3, 4):
                        self.data_words.append(struct.unpack_from(">I", data, i)[0])
        for img in self.images[1:]:
            self.lib_syms.update(img.text_symbols())
        self.regions.sort()

    def in_code(self, a):
        return a in self.code


def decode(word, pc):
    ins = rabbitizer.Instruction(word, pc)
    return ins.getOpcodeName()


BRANCHES = {"beq", "bne", "beqz", "bnez", "b", "bgez", "bltz", "blez", "bgtz", "bc1t", "bc1f",
            "bltzal", "bgezal"}


def fields(w):
    return dict(rs=(w >> 21) & 31, rt=(w >> 16) & 31, rd=(w >> 11) & 31, sa=(w >> 6) & 31,
                imm=w & 0xFFFF, fs=(w >> 11) & 31, ft=(w >> 16) & 31, fd=(w >> 6) & 31)


def branch_target(pc, w):
    return (pc + 4 + (s16(w & 0xFFFF) << 2)) & 0xFFFFFFFF


def jump_target(pc, w):
    return ((pc + 4) & 0xF0000000) | ((w & 0x3FFFFFF) << 2)


def analyse(p):
    ops = {a: decode(w, a) for a, w in p.code.items()}
    entries = {p.entry}
    entries.update(a for a in p.lib_syms if a in p.code)
    for start, _ in p.regions:
        entries.add(start)
    resume = set()
    for a, op in ops.items():
        w = p.code[a]
        if op == "jal":
            t = jump_target(a, w)
            if t in p.code:
                entries.add(t)
            resume.add(a + 8)
        elif op == "jalr":
            resume.add(a + 8)
        elif op == "lui":
            rt = (w >> 16) & 31
            for k in range(1, 6):
                b = a + 4 * k
                if b not in ops:
                    break
                w2 = p.code[b]
                if ops[b] in ("addiu", "ori") and (w2 >> 21) & 31 == rt:
                    v = ((w & 0xFFFF) << 16) + (s16(w2 & 0xFFFF) if ops[b] == "addiu" else w2 & 0xFFFF)
                    v &= 0xFFFFFFFF
                    if v in p.code:
                        resume.add(v)
                    break
    for v in p.data_words:
        if v in p.code and v % 4 == 0:
            resume.add(v)
    starts = sorted(entries)
    # function = [entry, next entry or end of its code region)
    funcs = []
    for i, s in enumerate(starts):
        region_end = next(e for (b, e) in p.regions if b <= s < e)
        e = min(starts[i + 1] if i + 1 < len(starts) else region_end, region_end)
        funcs.append((s, e))
    resume |= entries
    # branches leaving their function become tail transfers -> targets must be resumable
    fn_of = {}
    for s, e in funcs:
        for a in range(s, e, 4):
            fn_of[a] = s
    for a, op in ops.items():
        w = p.code[a]
        if op in BRANCHES:
            t = branch_target(a, w)
        elif op == "j":
            t = jump_target(a, w)
        else:
            continue
        if t in p.code and fn_of.get(t) != fn_of.get(a):
            resume.add(t)
    resume = {r for r in resume if r in p.code}
    return ops, funcs, resume, fn_of


class Emitter:
    def __init__(self, p, ops, resume, fn_of):
        self.p, self.ops, self.resume, self.fn_of = p, ops, resume, fn_of
        self.data_words = 0

    @staticmethod
    def R(n):
        return "0u" if n == 0 else f"gr[{n}]"

    def W(self, n, expr):
        return "" if n == 0 else f"gr[{n}] = {expr};"

    def simple(self, a):
        """C for a non-control-transfer instruction at address a."""
        w, op = self.p.code[a], self.ops[a]
        f = fields(w)
        rs, rt, rd, sa, imm = self.R(f["rs"]), self.R(f["rt"]), f["rd"], f["sa"], f["imm"]
        si = s16(imm)
        addr = f"({rs} + {si}u)" if si >= 0 else f"({rs} - {-si}u)"
        T = f["rt"]
        if op == "nop":
            return ""
        table = {
            "addiu": lambda: self.W(T, f"{rs} + (uint32_t){si}"),
            "addi": lambda: self.W(T, f"{rs} + (uint32_t){si}"),
            "slti": lambda: self.W(T, f"(int32_t){rs} < {si}"),
            "sltiu": lambda: self.W(T, f"{rs} < (uint32_t){si}"),
            "andi": lambda: self.W(T, f"{rs} & {imm}u"),
            "ori": lambda: self.W(T, f"{rs} | {imm}u"),
            "xori": lambda: self.W(T, f"{rs} ^ {imm}u"),
            "lui": lambda: self.W(T, f"{imm << 16}u"),
            "addu": lambda: self.W(rd, f"{rs} + {rt}"),
            "add": lambda: self.W(rd, f"{rs} + {rt}"),
            "subu": lambda: self.W(rd, f"{rs} - {rt}"),
            "sub": lambda: self.W(rd, f"{rs} - {rt}"),
            "negu": lambda: self.W(rd, f"0u - {rt}"),
            "neg": lambda: self.W(rd, f"0u - {rt}"),
            "and": lambda: self.W(rd, f"{rs} & {rt}"),
            "or": lambda: self.W(rd, f"{rs} | {rt}"),
            "move": lambda: self.W(rd, f"{rs} | {rt}"),     # rabbitizer's name for or rd, rs, $zero
            "xor": lambda: self.W(rd, f"{rs} ^ {rt}"),
            "nor": lambda: self.W(rd, f"~({rs} | {rt})"),
            "not": lambda: self.W(rd, f"~{rs}"),
            "slt": lambda: self.W(rd, f"(int32_t){rs} < (int32_t){rt}"),
            "sltu": lambda: self.W(rd, f"{rs} < {rt}"),
            "sll": lambda: self.W(rd, f"{rt} << {sa}"),
            "srl": lambda: self.W(rd, f"{rt} >> {sa}"),
            "sra": lambda: self.W(rd, f"(uint32_t)((int32_t){rt} >> {sa})"),
            "sllv": lambda: self.W(rd, f"{rt} << ({rs} & 31)"),
            "srlv": lambda: self.W(rd, f"{rt} >> ({rs} & 31)"),
            "srav": lambda: self.W(rd, f"(uint32_t)((int32_t){rt} >> ({rs} & 31))"),
            "mult": lambda: f"{{ int64_t m = (int64_t)(int32_t){rs} * (int32_t){rt}; lo = (uint32_t)m; hi = (uint32_t)((uint64_t)m >> 32); }}",
            "multu": lambda: f"{{ uint64_t m = (uint64_t){rs} * {rt}; lo = (uint32_t)m; hi = (uint32_t)(m >> 32); }}",
            "div": lambda: (f"{{ int32_t n = (int32_t){rs}, d = (int32_t){rt}; if (d == -1 && n == INT32_MIN) {{ lo = (uint32_t)n; hi = 0; }} "
                            f"else if (d) {{ lo = (uint32_t)(n / d); hi = (uint32_t)(n % d); }} }}"),
            "divu": lambda: f"{{ uint32_t d = {rt}; if (d) {{ lo = {rs} / d; hi = {rs} % d; }} }}",
            "mfhi": lambda: self.W(rd, "hi"),
            "mflo": lambda: self.W(rd, "lo"),
            "mthi": lambda: f"hi = {rs};",
            "mtlo": lambda: f"lo = {rs};",
            "lw": lambda: self.W(T, f"MEM32{addr}"),
            "lh": lambda: self.W(T, f"(uint32_t)(int16_t)MEM16{addr}"),
            "lhu": lambda: self.W(T, f"MEM16{addr}"),
            "lb": lambda: self.W(T, f"(uint32_t)(int8_t)MEM8{addr}"),
            "lbu": lambda: self.W(T, f"MEM8{addr}"),
            "lwl": lambda: self.W(T, f"lwl({rt}, {addr})"),
            "lwr": lambda: self.W(T, f"lwr({rt}, {addr})"),
            "sw": lambda: f"MEM32{addr} = {rt};",
            "sh": lambda: f"MEM16{addr} = (uint16_t){rt};",
            "sb": lambda: f"MEM8{addr} = (uint8_t){rt};",
            "swl": lambda: f"swl({rt}, {addr});",
            "swr": lambda: f"swr({rt}, {addr});",
            "lwc1": lambda: f"fr[{f['ft']}] = MEM32{addr};",
            "swc1": lambda: f"MEM32{addr} = fr[{f['ft']}];",
            "mtc1": lambda: f"fr[{f['fs']}] = {rt};",
            "mfc1": lambda: self.W(T, f"fr[{f['fs']}]"),
            "ctc1": lambda: f"fcsr = {rt};" if f["fs"] == 31 else "",
            "cfc1": lambda: self.W(T, "fcsr" if f["fs"] == 31 else "0x00000300u"),
            "syscall": lambda: "do_syscall();",
            "break": lambda: f"do_break({(w >> 16) & 0x3FF}u, 0x{a:08x}u);",
        }
        if op in table:
            return table[op]()
        # FPU arithmetic
        fs, ft, fd = f["fs"], f["ft"], f["fd"]
        fp = {
            "add.s": f"setf({fd}, getf({fs}) + getf({ft}));", "add.d": f"setd({fd}, getd({fs}) + getd({ft}));",
            "sub.s": f"setf({fd}, getf({fs}) - getf({ft}));", "sub.d": f"setd({fd}, getd({fs}) - getd({ft}));",
            "mul.s": f"setf({fd}, getf({fs}) * getf({ft}));", "mul.d": f"setd({fd}, getd({fs}) * getd({ft}));",
            "div.s": f"setf({fd}, getf({fs}) / getf({ft}));", "div.d": f"setd({fd}, getd({fs}) / getd({ft}));",
            "mov.s": f"fr[{fd}] = fr[{fs}];", "mov.d": f"fr[{fd}] = fr[{fs}]; fr[{fd} + 1] = fr[{fs} + 1];",
            "neg.s": f"setf({fd}, -getf({fs}));", "neg.d": f"setd({fd}, -getd({fs}));",
            "abs.s": f"setf({fd}, fabsf(getf({fs})));", "abs.d": f"setd({fd}, fabs(getd({fs})));",
            "cvt.d.w": f"setd({fd}, (double)(int32_t)fr[{fs}]);",
            "cvt.s.w": f"setf({fd}, (float)(int32_t)fr[{fs}]);",
            "cvt.d.s": f"setd({fd}, (double)getf({fs}));",
            "cvt.s.d": f"setf({fd}, (float)getd({fs}));",
            "cvt.w.d": f"fr[{fd}] = (uint32_t)cvt_w(getd({fs}));",
            "cvt.w.s": f"fr[{fd}] = (uint32_t)cvt_w((double)getf({fs}));",
            "c.eq.s": f"fcc = getf({fs}) == getf({ft});", "c.eq.d": f"fcc = getd({fs}) == getd({ft});",
            "c.lt.s": f"fcc = getf({fs}) < getf({ft});", "c.lt.d": f"fcc = getd({fs}) < getd({ft});",
            "c.le.s": f"fcc = getf({fs}) <= getf({ft});", "c.le.d": f"fcc = getd({fs}) <= getd({ft});",
        }
        m = re.match(r"c\.(\w+)\.([sd])$", op)
        if m and op not in fp:
            cond, t = m.groups()
            g = "getf" if t == "s" else "getd"
            a, b = f"{g}({fs})", f"{g}({ft})"
            un = f"({a} != {a} || {b} != {b})"
            rel = {"f": "0", "un": un, "eq": f"{a} == {b}", "ueq": f"({un} || {a} == {b})",
                   "olt": f"{a} < {b}", "ult": f"({un} || {a} < {b})", "ole": f"{a} <= {b}",
                   "ule": f"({un} || {a} <= {b})", "sf": "0", "ngle": un, "seq": f"{a} == {b}",
                   "ngl": f"({un} || {a} == {b})", "lt": f"{a} < {b}", "nge": f"({un} || {a} < {b})",
                   "le": f"{a} <= {b}", "ngt": f"({un} || {a} <= {b})"}[cond]
            return f"fcc = {rel};"
        if op in fp:
            return fp[op]
        # Not a MIPS I instruction the tools can execute: data in .text (NEWS-OS libc keeps
        # tables there). Trap if control ever really gets here.
        self.data_words += 1
        return f"do_break(0xDA7A, {a:#x}u);"

    def cond(self, a):
        w, op = self.p.code[a], self.ops[a]
        f = fields(w)
        rs, rt = self.R(f["rs"]), self.R(f["rt"])
        return {"beq": f"{rs} == {rt}", "bne": f"{rs} != {rt}", "beqz": f"{rs} == 0", "bnez": f"{rs} != 0",
                "b": "1", "bgez": f"(int32_t){rs} >= 0", "bltz": f"(int32_t){rs} < 0",
                "blez": f"(int32_t){rs} <= 0", "bgtz": f"(int32_t){rs} > 0",
                "bc1t": "fcc", "bc1f": "!fcc"}[op]

    def transfer(self, t, fstart, fend):
        """Jump to t: local goto, or tail-transfer out of this function."""
        if fstart <= t < fend:
            return f"goto L_{t:08x};"
        return f"return dispatch(0x{t:08x}u);"

    def after_call(self, ret):
        return f"if (v != 0x{ret:08x}u) {{ pc = v; goto top; }}"

    def function(self, s, e):
        code, ops = self.p.code, self.ops
        # labels this function needs: local branch targets + resume points
        need = {r for r in self.resume if s <= r < e}
        for a in range(s, e, 4):
            op = ops[a]
            if op in BRANCHES or op == "j":
                t = branch_target(a, code[a]) if op in BRANCHES else jump_target(a, code[a])
                if s <= t < e:
                    need.add(t)
        lines = [f"uint32_t f_{s:08x}(uint32_t pc) {{", "top:", "    switch (pc) {"]
        for r in sorted(x for x in self.resume if s <= x < e):
            lines.append(f"    case 0x{r:08x}u: goto L_{r:08x};")
        lines.append("    default: return pc;")
        lines.append("    }")
        delay_of = set()
        skip = 0
        for a in range(s, e, 4):
            if a in delay_of:
                if a in need:  # something jumps straight into this delay slot
                    skip += 1
                    lines += [f"    goto S_{skip};", f"L_{a:08x}:", "    " + self.simple(a), f"S_{skip}:;"]
                continue
            if a in need:
                lines.append(f"L_{a:08x}:")
            op, w = ops[a], code[a]
            if not (op in BRANCHES or op in ("j", "jal", "jr", "jalr")):
                lines.append("    " + self.simple(a))
                continue
            d = a + 4
            delay = self.simple(d) if d in code else ""
            if d < e:
                delay_of.add(d)
            if op in BRANCHES:
                if op in ("bltzal", "bgezal"):
                    raise SystemExit(f"unhandled {op} at {a:#x}")
                t = branch_target(a, w)
                lines.append(f"    {{ int c = {self.cond(a)}; {delay} if (c) {{ {self.transfer(t, s, e)} }} }}")
            elif op == "j":
                lines.append(f"    {{ {delay} {self.transfer(jump_target(a, w), s, e)} }}")
            elif op == "jal":
                t = jump_target(a, w)
                call = f"f_{t:08x}(0x{t:08x}u)" if self.fn_of.get(t) == t else f"dispatch(0x{t:08x}u)"
                lines.append(f"    {{ gr[31] = 0x{a + 8:08x}u; {delay} uint32_t v = {call}; {self.after_call(a + 8)} }}")
            elif op == "jalr":
                f = fields(w)
                lines.append(f"    {{ uint32_t t = {self.R(f['rs'])}; {self.W(f['rd'], f'0x{a + 8:08x}u')} {delay} "
                             f"uint32_t v = dispatch(t); {self.after_call(a + 8)} }}")
            else:  # jr
                f = fields(w)
                if f["rs"] == 31:
                    lines.append(f"    {{ uint32_t t = gr[31]; {delay} return t; }}")
                else:
                    lines.append(f"    {{ uint32_t t = {self.R(f['rs'])}; {delay} pc = t; goto top; }}")
        lines.append(f"    return dispatch(0x{e:08x}u);")
        lines.append("}")
        return "\n".join(lines)


def generate(p, outdir, chunks):
    ops, funcs, resume, fn_of = analyse(p)
    em = Emitter(p, ops, resume, fn_of)
    os.makedirs(outdir, exist_ok=True)
    proto = "\n".join(f"uint32_t f_{s:08x}(uint32_t pc);" for s, _ in funcs)
    hdr = "#include \"runtime.h\"\n#include <math.h>\n" + proto + "\n"
    open(os.path.join(outdir, "funcs.h"), "w").write(hdr)
    per = (len(funcs) + chunks - 1) // chunks
    for c in range(chunks):
        part = funcs[c * per:(c + 1) * per]
        with open(os.path.join(outdir, f"code_{c:02d}.c"), "w") as f:
            f.write("#include \"funcs.h\"\n\n")
            for s, e in part:
                f.write(em.function(s, e) + "\n\n")
    with open(os.path.join(outdir, "image.c"), "w") as f:
        f.write("#include \"funcs.h\"\n\n")
        for i, (v, data) in enumerate(p.sections):
            data = data + b"\0" * (-len(data) % 4)
            words = struct.unpack(f">{len(data) // 4}I", data)
            f.write(f"static const uint32_t sec{i}[] = {{\n")
            for k in range(0, len(words), 8):
                f.write("  " + ", ".join(f"0x{x:08x}u" for x in words[k:k + 8]) + ",\n")
            f.write("};\n")
        f.write("const struct section_image guest_sections[] = {\n")
        for i, (v, data) in enumerate(p.sections):
            n = (len(data) + 3) // 4
            f.write(f"  {{0x{v:08x}u, {len(data)}u, sec{i}, {n}u}},\n")
        f.write("};\n")
        f.write(f"const uint32_t guest_section_count = {len(p.sections)};\n")
        f.write("const struct fn_entry guest_functions[] = {\n")
        for s, e in funcs:
            f.write(f"  {{0x{s:08x}u, 0x{e:08x}u, f_{s:08x}}},\n")
        f.write("};\n")
        f.write(f"const uint32_t guest_function_count = {len(funcs)};\n")
        rs = sorted(resume)
        f.write("const uint32_t guest_resume_points[] = {\n")
        for k in range(0, len(rs), 8):
            f.write("  " + ", ".join(f"0x{x:08x}u" for x in rs[k:k + 8]) + ",\n")
        f.write("};\n")
        f.write(f"const uint32_t guest_resume_count = {len(rs)};\n")
        f.write(f"const uint32_t guest_entry = 0x{p.entry:08x}u;\n")
        f.write(f"const uint32_t guest_image_end = 0x{p.image_end:08x}u;\n")
        f.write(f"const char guest_name[] = \"{p.guest_path}\";\n")
    return len(funcs), len(resume), em.data_words


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--root", required=True)
    ap.add_argument("guest_path")
    ap.add_argument("outdir")
    ap.add_argument("--chunks", type=int, default=8)
    a = ap.parse_args()
    p = Program(os.path.abspath(a.root), a.guest_path)
    nf, nr, dw = generate(p, a.outdir, a.chunks)
    print(f"{a.guest_path}: {len(p.code)} instructions, {nf} functions, {nr} resume points"
          + (f", {dw} data words in .text" if dw else "") + f" -> {a.outdir}")


if __name__ == "__main__":
    main()
