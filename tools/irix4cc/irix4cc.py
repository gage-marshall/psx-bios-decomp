#!/usr/bin/env python3
"""irix4cc: run IRIX 4.x (MIPS ECOFF, big-endian) compiler binaries on a modern host.

    irix4cc.py [--root SYSROOT] [--trace] /usr/lib/driver -c -EL -O2 foo.c -o foo.o
    irix4cc.py cc -c ...          # shorthand for /usr/lib/driver, argv[0] = cc

The binaries run in a Unicorn MIPS32 CPU. IRIX/SVR3 system calls are handled
here. fork/vfork + exec (used by the `cc` driver to start cpp/ccom/uopt/ugen/as1)
is emulated by running the exec'd program to completion in a fresh CPU, then
resuming the parent with the child's exit status.

Guest paths under /usr, /lib, /bin, /tmp map into SYSROOT; every other path is
passed through to the host unchanged (so relative and host-absolute paths work).

The sysroot is built from the user's own SGI media; nothing SGI ships with this tool.
"""
import argparse
import os
import struct
import sys
import time

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "sgi"))
from ecoff import ECOFF  # noqa: E402

from unicorn import (UC_ARCH_MIPS, UC_HOOK_CODE, UC_HOOK_INTR, UC_MODE_BIG_ENDIAN, UC_MODE_LITTLE_ENDIAN, UC_MODE_MIPS32,
                     UC_PROT_ALL, Uc, UcError)
from unicorn.mips_const import (UC_CPU_MIPS32_24KF, UC_MIPS_REG_A0, UC_MIPS_REG_A1, UC_MIPS_REG_A2,
                                UC_MIPS_REG_A3, UC_MIPS_REG_PC, UC_MIPS_REG_SP,
                                UC_MIPS_REG_V0, UC_MIPS_REG_V1)

PAGE = 0x1000
STACK_TOP = 0x7FFF0000
PARK = 0x00001000  # page holding `b .; nop`: where the CPU idles after emu_stop()
STACK_SIZE = 0x01000000
SYS = 1000  # SYSVoffset

EPERM, ENOENT, EBADF, ECHILD, EACCES, EEXIST = 1, 2, 9, 10, 13, 17
ENOTDIR, EISDIR, EINVAL, EMFILE, ENOTTY, ESPIPE = 20, 21, 22, 24, 25, 29

# IRIX open(2) flags -> host
O_MAP = [(0x08, os.O_APPEND), (0x100, os.O_CREAT), (0x200, os.O_TRUNC), (0x400, os.O_EXCL)]
ACC = {0: os.O_RDONLY, 1: os.O_WRONLY, 2: os.O_RDWR}

# IRIX4_OS=newsos: run Sony NEWS-OS 4.x (4.3BSD) binaries, e.g. its MIPS compilers 2.11.
NEWSOS = os.environ.get("IRIX4_OS") == "newsos"
# IRIX4_OS=osf1: DEC OSF/1 1.x MIPS binaries (little-endian ECOFF, BSD/Mach numbering without +1000)
OSF1 = os.environ.get("IRIX4_OS") == "osf1"
E = "<" if OSF1 else ">"
# IRIX4_OS=riscos5: MIPS RISC/os 5.x SVR3 binaries (SVR3 numbering like IRIX; different struct stat)
RISCOS5 = os.environ.get("IRIX4_OS") == "riscos5"
if NEWSOS or OSF1:
    O_MAP = [(0x08, os.O_APPEND), (0x200, os.O_CREAT), (0x400, os.O_TRUNC), (0x800, os.O_EXCL)]


class GuestError(Exception):
    def __init__(self, errno):
        self.errno = errno


class FDTable:
    def __init__(self, fds=None):
        self.fds = dict(fds) if fds else {0: 0, 1: 1, 2: 2}

    def fork(self):
        return FDTable({g: os.dup(h) for g, h in self.fds.items()})

    def host(self, g):
        if g not in self.fds:
            raise GuestError(EBADF)
        return self.fds[g]

    def add(self, h, lowest=0):
        g = lowest
        while g in self.fds:
            g += 1
        self.fds[g] = h
        return g

    def close(self, g):
        h = self.fds.pop(g, None)
        if h is None:
            raise GuestError(EBADF)
        if h > 2:
            os.close(h)

    def close_all(self):
        for g in list(self.fds):
            self.close(g)


class Process:
    next_pid = 1000

    def __init__(self, rt, path, argv, envp, fds):
        self.rt, self.argv, self.envp, self.fds = rt, argv, envp, fds
        Process.next_pid += 1
        self.pid = Process.next_pid
        self.exe_path = path
        self.uc = Uc(UC_ARCH_MIPS, UC_MODE_MIPS32 | (UC_MODE_LITTLE_ENDIAN if OSF1 else UC_MODE_BIG_ENDIAN))
        # Default is a 1 GiB JIT buffer per instance; a few live at once (driver + stage)
        # exhaust the host's JIT mapping on macOS and crash the translator.
        self.uc.ctl_set_tcg_buffer_size(64 << 20)
        self.uc.ctl_set_cpu_model(UC_CPU_MIPS32_24KF)  # has an FPU (uopt uses floats)
        self.mapped = set()
        self.texts = []
        self.splits = []
        self.hit_split = None
        self.children = []  # (pid, status)
        self.fork_state = None
        self.pending_exec = None
        self.exit_code = None
        exe = ECOFF(rt.host_path(path))
        self._load(exe)
        for lib in exe.libs:
            self._load(ECOFF(rt.host_path(lib)))
        if any(n == ".liblist" for n, *_ in exe.sections):
            self._load_quickstart(exe)
        self.brk = (exe.end + PAGE - 1) & ~(PAGE - 1)
        self._map(STACK_TOP - STACK_SIZE, STACK_SIZE)
        self._map(PARK, PAGE)
        self.uc.mem_write(PARK, bytes.fromhex("1000ffff00000000"))
        self.entry = exe.entry
        self.sp = self._setup_stack()
        self.uc.hook_add(UC_HOOK_INTR, self._on_intr)
        self._install_splits()
        blocklog = os.environ.get("IRIX4_BLOCKLOG")
        if blocklog and os.path.basename(path) == os.environ.get("IRIX4_BLOCKLOG_PROG", os.path.basename(path)):
            from unicorn import UC_HOOK_BLOCK
            fd = os.open(blocklog, os.O_WRONLY | os.O_CREAT | os.O_TRUNC)
            ring = []

            def _blk(uc, addr, size, _u):
                ring.append(addr)
                if len(ring) > 16:
                    ring.pop(0)
                os.pwrite(fd, (" ".join(f"{a:#x}" for a in ring) + "\n").ljust(256).encode(), 0)
            self.uc.hook_add(UC_HOOK_BLOCK, _blk)
        cover = os.environ.get("IRIX4_COVER")  # write every executed block address (hex, sorted)
        if cover and os.path.basename(path) == os.environ.get("IRIX4_COVER_PROG", os.path.basename(path)):
            import atexit
            from unicorn import UC_HOOK_BLOCK
            seen = set()
            self.uc.hook_add(UC_HOOK_BLOCK, lambda uc, addr, size, _u: seen.add(addr))
            atexit.register(lambda: open(cover, "w").write("".join(f"{a:x}\n" for a in sorted(seen))))

    # -- Unicorn workaround ---------------------------------------------------
    # Unicorn 2.1.x leaks a TCG temporary per translated MIPS instruction, so a
    # straight-line block of ~500 instructions overflows TCG_MAX_TEMPS and crashes
    # the host process. IRIX binaries have a few such runs (big table initialisers
    # in uopt). We cut them with Unicorn "exits" every SPLIT_EVERY instructions.
    # PC is not reliable after stopping at an exit, so a code hook on the
    # instruction before each split records where we are.
    SPLIT_MIN, SPLIT_EVERY = 256, 200

    @staticmethod
    def _is_cti(w):
        op = w >> 26
        return op in (1, 2, 3, 4, 5, 6, 7, 20, 21, 22, 23) or (op == 0 and (w & 0x3F) in (8, 9)) \
            or (op in (16, 17, 18, 19) and ((w >> 21) & 0x1F) == 8)  # bc0/bc1/bc2/bc3

    def _install_splits(self):
        for base, data in self.texts:
            n = len(data) // 4
            words = struct.unpack(f"{E}{n}I", data[:n * 4])
            start = 0
            for i in range(n + 1):
                if i == n or self._is_cti(words[i]):
                    end = min(i + 2, n)  # run ends after the delay slot
                    if i - start >= self.SPLIT_MIN:
                        for k in range(start + self.SPLIT_EVERY, i - 2, self.SPLIT_EVERY):
                            self.splits.append(base + 4 * k)
                    start = end
        if not self.splits:
            return
        self.uc.ctl_exits_enabled(True)
        self.uc.ctl_set_exits(self.splits)
        for sp in self.splits:
            self.uc.hook_add(UC_HOOK_CODE, self._mark_split, sp, sp - 4, sp - 4)

    def _mark_split(self, uc, addr, size, nxt):
        self.hit_split = nxt

    def _start(self, pc):
        if self.splits:
            # Starting *at* an exit returns immediately: drop it for this slice.
            self.uc.ctl_set_exits([x for x in self.splits if x != pc] or [PARK + 4])
            self.uc.ctl_remove_cache(pc, pc + 4)
        self.hit_split = None
        self.uc.emu_start(pc, 0xFFFFFFFF)

    # -- memory -------------------------------------------------------------
    def _map(self, addr, size):
        start = addr & ~(PAGE - 1)
        end = (addr + size + PAGE - 1) & ~(PAGE - 1)
        run = None
        for p in range(start, end, PAGE):
            if p in self.mapped:
                if run is not None:
                    self.uc.mem_map(run, p - run, UC_PROT_ALL)
                    run = None
            else:
                self.mapped.add(p)
                if run is None:
                    run = p
        if run is not None:
            self.uc.mem_map(run, end - run, UC_PROT_ALL)

    def _load(self, exe):
        for name, vaddr, size, data in exe.sections:
            if name == ".text":
                self.texts.append((vaddr, data))
        for _, vaddr, size, data in exe.sections:
            if size:
                self._map(vaddr, size)
                if data:
                    self.uc.mem_write(vaddr, data)

    # -- RISC/os 5 (SVR4-style) shared objects ---------------------------------
    # Executables with .dynamic/.liblist are "quickstarted": every library has a fixed
    # address and the GOTs are pre-resolved. Instead of running /lib/rld we load the
    # libraries at those addresses, apply the conflict lists (symbols such as _iob or
    # exit that the executable overrides) and mark GOT[0] so crt1 skips rld.
    RLD_PATH = ("/svr3/lib", "/svr3/usr/lib", "/svr3/lib/cmplrs/cc", "/svr3/usr/lib/cmplrs/cc")

    @staticmethod
    def _dyn(obj):
        sec = {n: (v, s, d) for n, v, s, d in obj.sections}

        def rd(a, n):
            for v, s, d in sec.values():
                if d and v <= a and a + n <= v + s:
                    return d[a - v:a - v + n]
            raise KeyError(hex(a))
        v, s, d = sec[".dynamic"]
        tags = {}
        for i in range(0, s, 8):
            t, val = struct.unpack_from(">II", d, i)
            if t == 0:
                break
            tags.setdefault(t, []).append(val)
        g = tags.get
        strtab, symtab = g(5)[0], g(6)[0]

        def cstr(a):
            out = bytearray()
            while rd(a + len(out), 1)[0]:
                out += rd(a + len(out), 1)
            return out.decode()
        syms = {}
        for i in range(g(0x70000011)[0]):
            nm, val, _, _, _, sh = struct.unpack(">IIIBBH", rd(symtab + 16 * i, 16))
            syms[i] = (cstr(strtab + nm) if nm else "", val, sh)
        libs = []
        if 0x70000009 in tags:
            for i in range(g(0x70000010)[0]):
                nm = struct.unpack(">I", rd(g(0x70000009)[0] + 20 * i, 4))[0]
                libs.append(cstr(strtab + nm))
        conf = [struct.unpack(">I", rd(g(0x70000008)[0] + 4 * i, 4))[0]
                for i in range(g(0x7000000b, [0])[0])] if 0x70000008 in tags else []
        rels = [struct.unpack(">II", rd(g(0x11)[0] + i, 8)) for i in range(0, g(0x12)[0], 8)] if 0x11 in tags else []
        return dict(got=g(3)[0], lgot=g(0x7000000a)[0], gotsym=g(0x70000013)[0], syms=syms, libs=libs,
                    conf=conf, rels=rels)

    def _load_quickstart(self, exe):
        objs, todo, seen = [self._dyn(exe)], list(self._dyn(exe)["libs"]), set()
        while todo:
            name = todo.pop(0)
            if name in seen:
                continue
            seen.add(name)
            path = next((self.rt.host_path(d + "/" + name) for d in self.RLD_PATH
                         if os.path.exists(self.rt.host_path(d + "/" + name))), None)
            if path is None:
                raise SystemExit(f"{self.exe_path}: shared library {name} not found in sysroot")
            lib = ECOFF(path)
            self._load(lib)
            dyn = self._dyn(lib)
            objs.append(dyn)
            todo += dyn["libs"]
        # rld's own entry points: libc's exit calls _rld_new_interface(0) to run fini code
        self.uc.mem_write(PARK + 8, bytes.fromhex("03e0000800001025"))  # jr ra; move v0,zero
        defs = {"_rld_new_interface": PARK + 8}
        for d in objs:  # first definition in load order wins
            for n, v, sh in d["syms"].values():
                if n and sh not in (0, 0xfff2):
                    defs.setdefault(n, v)

        def gotslot(d, i):
            return d["got"] + 4 * (d["lgot"] + i - d["gotsym"])
        for o in objs:
            for i in range(o["gotsym"], len(o["syms"])):  # undefined references not prelinked (_end, environ)
                n, _, sh = o["syms"][i]
                if sh == 0 and n in defs and self.rd32(gotslot(o, i)) == 0:
                    self.uc.mem_write(gotslot(o, i), struct.pack(">I", defs[n]))
            for off, inf in o["rels"]:  # R_MIPS_REL32 against such symbols (libc: _curbrk = _end)
                n, _, sh = o["syms"].get(inf >> 8, ("", 0, 0))
                if inf & 0xFF == 3 and sh == 0 and n in defs and self.rd32(off) == 0:
                    self.uc.mem_write(off, struct.pack(">I", defs[n]))
            for idx in o["conf"]:  # symbols the executable (or a later library) overrides
                n = o["syms"][idx][0]
                if n not in defs:
                    continue
                for d in objs:
                    for i in range(d["gotsym"], len(d["syms"])):
                        if d["syms"][i][0] == n:
                            self.uc.mem_write(gotslot(d, i), struct.pack(">I", defs[n]))
        self.uc.mem_write(objs[0]["got"], struct.pack(">I", PARK))  # "rld present": crt1 skips loading it

    def rd(self, addr, n):
        return bytes(self.uc.mem_read(addr, n))

    def rd32(self, addr):
        return struct.unpack(E + "I", self.rd(addr, 4))[0]

    def rdstr(self, addr):
        out = bytearray()
        while True:
            chunk = self.rd(addr + len(out), 64)
            i = chunk.find(b"\0")
            if i >= 0:
                return (out + chunk[:i]).decode("latin1")
            out += chunk

    def rdvec(self, addr):
        out = []
        while addr:
            p = self.rd32(addr)
            if not p:
                break
            out.append(self.rdstr(p))
            addr += 4
        return out

    def _setup_stack(self):
        strs, ptrs = bytearray(), []
        base = STACK_TOP - 0x10000
        for s in self.argv + self.envp:
            ptrs.append(base + len(strs))
            strs += s.encode("latin1") + b"\0"
        self.uc.mem_write(base, bytes(strs))
        vec = [len(self.argv)] + ptrs[:len(self.argv)] + [0] + ptrs[len(self.argv):] + [0]
        sp = (base - 4 * len(vec) - 64) & ~15
        self.uc.mem_write(sp, struct.pack(f"{E}{len(vec)}I", *vec))
        return sp

    # -- execution ----------------------------------------------------------
    def run(self):
        self.uc.reg_write(UC_MIPS_REG_SP, self.sp)
        pc = self.entry
        while self.exit_code is None:
            try:
                self._start(pc)
            except UcError as e:
                if self.exit_code is not None:
                    break
                if self.pending_exec is None:
                    epc = self.uc.reg_read(UC_MIPS_REG_PC)
                    raise RuntimeError(f"{self.exe_path}: CPU fault at {epc:#x}: {e}\n{self.dump_regs()}") from None
            if self.pending_exec is not None:
                # Unicorn can't nest emu_start, so exec'd children run here, between slices.
                path, args, env = self.pending_exec
                self.pending_exec = None
                child = Process(self.rt, path, args, env, self.fds)
                self.fds = FDTable({})  # ownership moved to the child
                code = child.run()
                child.release()
                del child
                self._finish(code)
            if self.exit_code is None:
                if self.hit_split is not None and self.pending_exec is None \
                        and self.uc.reg_read(UC_MIPS_REG_PC) != PARK:
                    pc = self.hit_split
                else:
                    pc = self.uc.reg_read(UC_MIPS_REG_PC)
        self.fds.close_all()
        return self.exit_code

    def dump_regs(self):
        from unicorn import mips_const as m
        names = ["zero", "at", "v0", "v1", "a0", "a1", "a2", "a3", "t0", "t1", "t2", "t3", "t4",
                 "t5", "t6", "t7", "s0", "s1", "s2", "s3", "s4", "s5", "s6", "s7", "t8", "t9",
                 "k0", "k1", "gp", "sp", "s8", "ra"]
        vals = [self.uc.reg_read(getattr(m, f"UC_MIPS_REG_{i}")) for i in range(32)]
        rows = [" ".join(f"{n:>4}={v:08x}" for n, v in zip(names[i:i + 8], vals[i:i + 8]))
                for i in range(0, 32, 8)]
        return "\n".join(rows) + f"\n  brk={self.brk:08x}"

    def _on_intr(self, uc, intno, _user):
        pc = uc.reg_read(UC_MIPS_REG_PC)
        if intno != 17:  # EXCP_SYSCALL
            ctx = " ".join(f"{a:#x}:{self.rd32(a):08x}" for a in range(pc - 12, pc + 8, 4))
            raise SystemExit(f"{self.exe_path}: unexpected exception {intno} at {pc:#x}\n  {ctx}\n{self.dump_regs()}")
        num = uc.reg_read(UC_MIPS_REG_V0) - (0 if OSF1 else SYS)
        args = [uc.reg_read(r) for r in (UC_MIPS_REG_A0, UC_MIPS_REG_A1, UC_MIPS_REG_A2, UC_MIPS_REG_A3)]
        sp = uc.reg_read(UC_MIPS_REG_SP)
        args += [self.rd32(sp + 16 + 4 * i) for i in range(2)]
        table = OSF1_SYSCALLS if OSF1 else BSD_SYSCALLS if NEWSOS else SYSCALLS
        handler = getattr(self, f"sys_{table.get(num, num)}", None)
        # Unicorn reports PC already past the syscall instruction; nothing to skip.
        if handler is None:
            self.rt.log(f"[{self.pid}] unimplemented syscall {num} args={[hex(a) for a in args[:4]]}")
            self._ret(err=EINVAL)
            return
        try:
            r = handler(*args)
        except GuestError as e:
            self.rt.trace(f"[{self.pid}] {SYSCALLS.get(num, num)}(...) -> errno {e.errno}")
            self._ret(err=e.errno)
            return
        if r is None:  # handler set registers itself (fork/exit)
            return
        v0, v1 = r if isinstance(r, tuple) else (r, None)
        self.rt.trace(f"[{self.pid}] {SYSCALLS.get(num, num)} -> {v0:#x}")
        self._ret(v0, v1)

    def _ret(self, v0=0, v1=None, err=None):
        # The kernel only writes v1 for two-value calls (fork, wait, getpid, pipe...);
        # libc relies on it surviving otherwise (e.g. sbrk keeps the old break in v1).
        uc = self.uc
        if err is not None:
            uc.reg_write(UC_MIPS_REG_V0, err)
            uc.reg_write(UC_MIPS_REG_A3, 1)
        else:
            uc.reg_write(UC_MIPS_REG_V0, v0 & 0xFFFFFFFF)
            if v1 is not None:
                uc.reg_write(UC_MIPS_REG_V1, v1 & 0xFFFFFFFF)
            uc.reg_write(UC_MIPS_REG_A3, 0)

    # -- process control ----------------------------------------------------
    def release(self):
        """Free the CPU (and its JIT buffer) now rather than whenever GC gets to it."""
        import gc
        self.uc = None
        gc.collect()

    def _park(self):
        self.uc.reg_write(UC_MIPS_REG_PC, PARK)
        self.uc.emu_stop()

    def _finish(self, code):
        """exit(), or exec() completing, inside a forked child: resume the parent."""
        if self.fork_state is None:
            self.exit_code = code
            self._park()
            return
        ctx, mem, brk, fds, child_pid = self.fork_state
        self.fork_state = None
        self.fds.close_all()
        self.fds = fds
        for addr, data in mem:
            self.uc.mem_write(addr, data)
        self.brk = brk
        self.uc.context_restore(ctx)
        self.children.append((child_pid, (code & 0xFF) << 8))
        self._ret(child_pid, 0)

    def sys_exit(self, code, *_):
        self.rt.trace(f"[{self.pid}] exit({code})")
        self._finish(code)

    def sys_fork(self, *_):
        if self.fork_state is not None:
            raise GuestError(EINVAL)  # nested fork before exec: not supported
        ctx = self.uc.context_save()
        # vfork semantics: the child shares memory until exec, so snapshot it all and
        # restore when the child execs or exits.
        mem = [(b, self.rd(b, e - b + 1)) for b, e, _ in self.uc.mem_regions()]
        Process.next_pid += 1
        child_pid = Process.next_pid
        self.fork_state = (ctx, mem, self.brk, self.fds, child_pid)
        self.fds = self.fds.fork()
        self.rt.trace(f"[{self.pid}] fork -> child {child_pid}")
        self._ret(self.pid, 1)  # child side: v1 = 1
        return None

    sys_vfork = sys_fork

    def sys_execve(self, path, argv, envp=0, *_):
        p = self.rdstr(path)
        args = self.rdvec(argv)
        env = self.rdvec(envp) if envp else list(self.envp)
        hp = self.rt.host_path(p)
        if not os.path.isfile(hp):
            raise GuestError(ENOENT)
        self.rt.log(f"exec: {p} {' '.join(args[1:])}")
        self.pending_exec = (p, args, env)
        self._park()
        return None

    def sys_execv(self, path, argv, *_):
        return self.sys_execve(path, argv, 0)

    def sys_wait(self, *_):
        if not self.children:
            raise GuestError(ECHILD)
        pid, status = self.children.pop(0)
        return pid, status

    def sys_getpid(self, *_):
        return self.pid, 1

    # -- files ----------------------------------------------------------------
    def sys_open(self, path, flags, mode=0o644, *_):
        p = self.rdstr(path)
        hf = ACC.get(flags & 3, os.O_RDONLY)
        for g, h in O_MAP:
            if flags & g:
                hf |= h
        hp = self.rt.host_path(p)
        try:
            if os.path.isdir(hp):
                if flags & 3:
                    raise GuestError(EISDIR)
                h = os.open(hp, os.O_RDONLY)
            else:
                h = os.open(hp, hf, mode & 0o777)
        except FileNotFoundError:
            raise GuestError(ENOENT)
        except PermissionError:
            raise GuestError(EACCES)
        except FileExistsError:
            raise GuestError(EEXIST)
        self.rt.trace(f"[{self.pid}] open({p!r}, {flags:#x})")
        return self.fds.add(h)

    def sys_creat(self, path, mode, *_):
        return self.sys_open(path, 0x1 | 0x100 | 0x200, mode)

    def sys_close(self, fd, *_):
        self.fds.close(fd)
        return 0

    def sys_read(self, fd, buf, n, *_):
        try:
            data = os.read(self.fds.host(fd), n)
        except IsADirectoryError:
            raise GuestError(EISDIR)
        self.uc.mem_write(buf, data)
        return len(data)

    def sys_write(self, fd, buf, n, *_):
        self.rt.trace(f"[{self.pid}] write({fd}, {buf:#x}, {n}) = {self.rd(buf, n)[:40]!r}")
        return os.write(self.fds.host(fd), self.rd(buf, n)) if n else 0

    def sys_lseek(self, fd, off, whence, *_):
        off = off - (1 << 32) if off & 0x80000000 else off
        try:
            return os.lseek(self.fds.host(fd), off, whence)
        except OSError:
            raise GuestError(ESPIPE)

    def sys_dup(self, fd, *_):
        return self.fds.add(os.dup(self.fds.host(fd)))

    def sys_fcntl(self, fd, cmd, arg, *_):
        h = self.fds.host(fd)
        if cmd == 0:  # F_DUPFD
            return self.fds.add(os.dup(h), arg)
        if cmd in (1, 2):  # F_GETFD / F_SETFD
            return 0
        if cmd == 3:  # F_GETFL
            return 2
        return 0

    def sys_ioctl(self, *_):
        raise GuestError(ENOTTY)

    def _stat(self, st, buf):
        if RISCOS5:  # o_dev_t dev; ino_t ino; ushort mode; short nlink; ushort uid, gid; o_dev_t rdev; off_t size; ...
            self.uc.mem_write(buf, struct.pack(
                ">hxxIHhHHhxxiiii", st.st_dev & 0x7FFF, st.st_ino & 0xFFFFFFFF, st.st_mode & 0xFFFF,
                min(st.st_nlink, 0x7FFF), 0, 0, 0, min(st.st_size, 0x7FFFFFFF),
                int(st.st_atime), int(st.st_mtime), int(st.st_ctime)))
            return 0
        self.uc.mem_write(buf, struct.pack(
            ">IhHhHHhiiii", st.st_ino & 0xFFFFFFFF, st.st_dev & 0x7FFF, st.st_mode & 0xFFFF,
            min(st.st_nlink, 0x7FFF), 0, 0, 0, min(st.st_size, 0x7FFFFFFF),
            int(st.st_atime), int(st.st_mtime), int(st.st_ctime)))
        return 0

    def sys_stat(self, path, buf, *_):
        try:
            return self._stat(os.stat(self.rt.host_path(self.rdstr(path))), buf)
        except FileNotFoundError:
            raise GuestError(ENOENT)

    sys_lstat = sys_stat

    def sys_fstat(self, fd, buf, *_):
        return self._stat(os.fstat(self.fds.host(fd)), buf)

    def sys_access(self, path, mode, *_):
        if not os.access(self.rt.host_path(self.rdstr(path)), mode & 7 or os.F_OK):
            raise GuestError(ENOENT if not os.path.exists(self.rt.host_path(self.rdstr(path))) else EACCES)
        return 0

    def sys_unlink(self, path, *_):
        try:
            os.unlink(self.rt.host_path(self.rdstr(path)))
        except FileNotFoundError:
            raise GuestError(ENOENT)
        return 0

    def sys_rename(self, a, b, *_):
        os.rename(self.rt.host_path(self.rdstr(a)), self.rt.host_path(self.rdstr(b)))
        return 0

    def sys_chmod(self, path, mode, *_):
        try:
            os.chmod(self.rt.host_path(self.rdstr(path)), mode & 0o7777)
        except FileNotFoundError:
            raise GuestError(ENOENT)
        return 0

    # -- misc -----------------------------------------------------------------
    def sys_brk(self, addr, *_):
        self.rt.trace(f"[{self.pid}] brk({addr:#x}) cur={self.brk:#x}")
        if addr > self.brk:
            self._map(self.brk, addr - self.brk)
        self.brk = max(self.brk, addr)
        return 0

    def sys_time(self, *_):
        fixed = os.environ.get("IRIX4_TIME")  # reproducible object timestamps
        return int(fixed, 0) if fixed else int(time.time())

    def sys_times(self, buf, *_):
        if buf:
            self.uc.mem_write(buf, b"\0" * 16)
        return int(time.monotonic() * 100) & 0x7FFFFFFF

    def sys_getuid(self, *_):
        return 0, 0

    sys_getgid = sys_getuid

    def sys_umask(self, *_):
        return 0o022

    def sys_ulimit(self, cmd, *_):
        return 0x7FFFFFFF

    def sys_signal(self, *_):
        return 0

    def sys_sysmips(self, *_):
        return 0

    def sys_syssgi(self, *_):
        return 0

    def sys_sginap(self, *_):
        return 0

    def sys_kill(self, *_):
        return 0

    def sys_utime(self, *_):
        return 0

    def sys_sigprocmask(self, *_):
        return 0

    def sys_riscos_wait3(self, statp=0, *_):
        # MIPS RISC/os BSD-compatible wait3(&status, options, rusage)
        pid, status = self.sys_wait()
        if statp:
            self.uc.mem_write(statp, struct.pack(E + "I", status))
        return pid, status

    def sys_riscos_indirect(self, num, a, b, *_):
        # RISC/os syscall(2), used by its libc for BSD-compatible calls (2000 + 4.3BSD number)
        if num == 2089:  # getdtablesize
            return 64
        raise GuestError(EINVAL)

    def sys_riscos169(self, *args):
        if RISCOS5:
            return self.sys_fcntl(*args)  # RISC/os 5 libc's fcntl
        return 0  # RISC/os signal-mask style call made by its driver

    def sys_riscos158(self, *args):
        # MIPS RISC/os extension used by its libc at startup (only for running RISC/os tools)
        self.rt.trace(f"[{self.pid}] riscos158{tuple(hex(a) for a in args[:4])}")
        return 4096

    # -- NEWS-OS (4.3BSD) ------------------------------------------------------
    def _bsd_stat(self, st, buf):
        # 4.3BSD MIPS struct stat (64 bytes)
        self.uc.mem_write(buf, struct.pack(
            ">hhIHhhhhhiiiiiiiiii", st.st_dev & 0x7FFF, 0, st.st_ino & 0xFFFFFFFF, st.st_mode & 0xFFFF,
            min(st.st_nlink, 0x7FFF), 0, 0, 0, 0, min(st.st_size, 0x7FFFFFFF),
            int(st.st_atime), 0, int(st.st_mtime), 0, int(st.st_ctime), 0, 4096,
            (st.st_size + 511) // 512, 0))
        return 0

    def sys_bsd_stat(self, path, buf, *_):
        try:
            return self._bsd_stat(os.stat(self.rt.host_path(self.rdstr(path))), buf)
        except FileNotFoundError:
            raise GuestError(ENOENT)

    sys_bsd_lstat = sys_bsd_stat

    def sys_bsd_fstat(self, fd, buf, *_):
        return self._bsd_stat(os.fstat(self.fds.host(fd)), buf)

    def sys_bsd_creat(self, path, mode, *_):
        return self.sys_open(path, 0x1 | 0x200 | 0x400, mode)

    def sys_getpagesize(self, *_):
        return PAGE

    def sys_getdtablesize(self, *_):
        return 64

    def sys_bsd_fcntl(self, fd, cmd, arg, *_):
        return self.sys_fcntl(fd, cmd, arg)

    def sys_dup2(self, fd, fd2, *_):
        h = os.dup(self.fds.host(fd))
        if fd2 in self.fds.fds:
            self.fds.close(fd2)
        self.fds.fds[fd2] = h
        return fd2

    def sys_osf1_nostat(self, *_):
        raise GuestError(EINVAL)  # OSF/1 stat layout not modelled: stdio falls back to BUFSIZ

    def sys_bsd_zero(self, *_):
        return 0

    def sys_gettimeofday(self, tv, *_):
        if tv:
            self.uc.mem_write(tv, struct.pack(E + "ii", self.sys_time(), 0))
        return 0

    def sys_getrusage(self, who, buf, *_):
        if buf:
            self.uc.mem_write(buf, b"\0" * 72)
        return 0

    def sys_writev(self, fd, iov, n, *_):
        total = 0
        for i in range(n):
            base, ln = struct.unpack(E + "II", self.rd(iov + 8 * i, 8))
            total += self.sys_write(fd, base, ln)
        return total

    def sys_bsd_wait(self, _pid=0, statp=0, *_):
        # NEWS-OS: syscall 7 is wait4(pid, &status, options, rusage)
        pid, status = self.sys_wait()
        if statp:
            try:
                self.uc.mem_write(statp, struct.pack(E + "I", status))
            except Exception:
                pass
        return pid, status


SYSCALLS = {1: "exit", 2: "fork", 3: "read", 4: "write", 5: "open", 6: "close", 7: "wait",
            8: "creat", 10: "unlink", 11: "execv", 13: "time", 15: "chmod", 17: "brk",
            18: "stat", 19: "lseek", 20: "getpid", 24: "getuid", 28: "fstat", 30: "utime",
            33: "access", 37: "kill", 40: "syssgi", 41: "dup", 43: "times", 47: "getgid",
            48: "signal", 50: "sysmips", 54: "ioctl", 59: "execve", 60: "umask", 62: "fcntl",
            63: "ulimit", 82: "sginap", 114: "rename", 117: "lstat", 0: "riscos_indirect", 154: "riscos_wait3", 158: "riscos158", 169: "riscos169"}

OSF1_SYSCALLS = {1: "exit", 2: "fork", 3: "read", 4: "write", 6: "close", 7: "bsd_wait", 10: "unlink",
                 17: "brk", 19: "lseek", 20: "getpid", 24: "getuid", 33: "access", 37: "kill", 41: "dup",
                 45: "open", 46: "bsd_zero", 47: "getgid", 48: "bsd_zero", 54: "ioctl", 59: "execve",
                 63: "bsd_zero", 64: "getpagesize", 66: "vfork", 67: "osf1_nostat", 89: "getdtablesize",
                 90: "dup2", 91: "osf1_nostat", 92: "bsd_fcntl", 103: "bsd_zero", 116: "gettimeofday",
                 117: "getrusage"}

BSD_SYSCALLS = {1: "exit", 2: "fork", 3: "read", 4: "write", 5: "open", 6: "close", 7: "bsd_wait",
                8: "bsd_creat", 10: "unlink", 11: "execv", 15: "chmod", 17: "brk", 19: "lseek",
                20: "getpid", 24: "getuid", 33: "access", 37: "kill", 38: "bsd_stat", 40: "bsd_lstat",
                41: "dup", 47: "getgid", 54: "ioctl", 59: "execve", 60: "umask", 62: "bsd_fstat",
                64: "getpagesize", 66: "vfork", 84: "bsd_wait", 89: "getdtablesize", 90: "dup2",
                92: "bsd_fcntl", 103: "bsd_zero", 108: "bsd_zero", 109: "bsd_zero", 110: "bsd_zero",
                112: "bsd_zero", 116: "gettimeofday", 117: "getrusage", 121: "writev", 128: "rename"}


class Runtime:
    def __init__(self, root, trace=False):
        import atexit
        import shutil
        import tempfile
        self.root = os.path.abspath(root)
        self.verbose = trace
        # Private /tmp per invocation: the driver names temp files after its pid, and
        # every invocation's pids start from the same number, so parallel builds would
        # collide in a shared directory.
        self.tmp = tempfile.mkdtemp(prefix="irix4cc-")
        atexit.register(shutil.rmtree, self.tmp, True)

    def host_path(self, p):
        if p == "/tmp" or p.startswith("/tmp/"):
            return self.tmp + p[4:]
        if p.startswith("/") and p.split("/")[1] in ("usr", "lib", "bin", "svr3"):
            return self.root + p
        return p

    def log(self, msg):
        if self.verbose:
            print(f"irix4cc: {msg}", file=sys.stderr)

    def trace(self, msg):
        if self.verbose:
            print(f"irix4cc: {msg}", file=sys.stderr)


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    default_root = os.environ.get("IRIX4_ROOT", os.path.join(here, "../../ref/irix4-root"))
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--root", default=default_root)
    ap.add_argument("--trace", action="store_true")
    ap.add_argument("prog")
    ap.add_argument("args", nargs=argparse.REMAINDER)
    a = ap.parse_args()
    rt = Runtime(a.root, a.trace)
    prog, argv0 = a.prog, a.prog
    if prog == "cc":
        prog, argv0 = "/usr/lib/driver", "cc"
    env = ["PATH=/usr/bin:/bin", "TMPDIR=/tmp"]
    sys.exit(Process(rt, prog, [argv0] + a.args, env, FDTable()).run())


if __name__ == "__main__":
    main()
