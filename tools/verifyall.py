#!/usr/bin/env python3
"""Configure (when needed) and build all 25 BIOS targets in parallel, checking every SHA1.

    tools/verifyall.py                   # incremental parallel build of all 25 targets
    tools/verifyall.py -r                # reconfigure all 25 targets first (after deleting .s files)
    tools/verifyall.py -r --readme       # reconfigure, verify all 25, and update README.md
    tools/verifyall.py scph5501 scph7000 # verify specific targets only
"""
import argparse
import concurrent.futures
import os
import re
import subprocess
import sys
import time

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, ROOT)
import configure  # noqa: E402

PY = os.path.join(ROOT, ".venv/bin/python")
if not os.path.exists(PY):
    PY = sys.executable


def ninja_path(target):
    return "build.ninja" if target == configure.DEFAULT else f"build/{target}/build.ninja"


def ok_path(target):
    return os.path.join(ROOT, "build/scph5501.ok" if target == configure.DEFAULT else f"build/{target}/{target}.ok")


def build_one(target, reconfigure, ninja_jobs):
    t0 = time.monotonic()
    nf = ninja_path(target)
    if reconfigure or not os.path.exists(os.path.join(ROOT, nf)):
        cmd = [PY, "configure.py"] + ([] if target == configure.DEFAULT else ["--bios", target])
        rc = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True)
        if rc.returncode != 0:
            return target, False, f"configure failed: {(rc.stderr or rc.stdout).strip()[-200:]}", time.monotonic() - t0
    r = subprocess.run(["ninja", "-j", str(ninja_jobs), "-f", nf], cwd=ROOT, capture_output=True, text=True)
    out = r.stdout + "\n" + r.stderr
    m = re.findall(r".*\.bin: (?:OK|FAILED).*", out)
    dt = time.monotonic() - t0
    if r.returncode == 0:
        if m:
            verdict = m[-1].strip()
            return target, verdict.endswith(": OK"), verdict, dt
        if os.path.exists(ok_path(target)):
            return target, True, "OK (up to date)", dt
        return target, False, f"no verdict ({out.strip()[-160:]})", dt
    err_lines = [ln for ln in out.splitlines() if "FAILED" in ln or "error" in ln.lower() or "Error" in ln]
    detail = err_lines[-1].strip() if err_lines else out.strip()[-200:]
    return target, False, detail, dt


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("targets", nargs="*", help="BIOS targets (default: all 25)")
    ap.add_argument("-r", "--reconfigure", action="store_true", help="re-run configure.py for each target")
    ap.add_argument("-j", "--jobs", type=int, default=min(8, os.cpu_count() or 4),
                    help="concurrent BIOS builds (default: min(8, cpus))")
    ap.add_argument("--ninja-jobs", type=int, default=2, help="per-target ninja -j (default: 2)")
    ap.add_argument("--readme", action="store_true", help="update README.md via tools/progress.py --readme on success")
    args = ap.parse_args()

    targets = args.targets or list(configure.TARGETS)
    for t in targets:
        if t not in configure.TARGETS:
            sys.exit(f"unknown target: {t}")

    t_start = time.monotonic()
    # scph5903 depends on scph5000 via tools/frombios.py; run scph5903 after wave 1
    wave1 = [t for t in targets if t != "scph5903"]
    wave2 = ["scph5903"] if "scph5903" in targets else []

    results = {}
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as ex:
        futs = {ex.submit(build_one, t, args.reconfigure, args.ninja_jobs): t for t in wave1}
        for f in concurrent.futures.as_completed(futs):
            t, ok, msg, dt = f.result()
            results[t] = (ok, msg, dt)
        for t in wave2:
            t, ok, msg, dt = build_one(t, args.reconfigure, args.ninja_jobs)
            results[t] = (ok, msg, dt)

    failed = 0
    for t in targets:
        ok, msg, dt = results[t]
        tag = "OK  " if ok else "FAIL"
        if not ok:
            failed += 1
        print(f"[{tag}] {t:14s} ({dt:4.1f}s)  {msg}")

    elapsed = time.monotonic() - t_start
    print(f"\n{len(targets) - failed}/{len(targets)} targets OK in {elapsed:.1f}s")
    if failed:
        sys.exit(1)
    if args.readme:
        subprocess.run([PY, "tools/progress.py", "--readme"], cwd=ROOT, check=True)
        print("Updated README.md progress tables.")


if __name__ == "__main__":
    main()
