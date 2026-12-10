"""Shared code for asm-view and guess-check (CYB307 Week 3).

compile_asm()  runs gcc -S for x86-64 or ARM64 with the same options every time.
normalise()    keeps only what a reader needs: function names, instructions and the labels
               that jumps use. Directives and comments go; local labels become L1, L2, ... (counted afresh in each function)
behaviour()    compiles a C file with a small test program, runs it and returns its output.
flag_for()     turns that output into a flag. Correct behaviour gives the right flag.
"""
import hashlib
import json
import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMPILERS = {"x86": "x86_64-linux-gnu-gcc", "arm": "aarch64-linux-gnu-gcc"}
ARCH_NAMES = {"x86": "x86-64", "arm": "ARM64"}
GCC_OPTIONS = {
    "x86": ["-masm=intel", "-fno-pie", "-fno-asynchronous-unwind-tables", "-fcf-protection=none"],
    "arm": ["-fno-asynchronous-unwind-tables", "-fno-unwind-tables"],
}
COMMENT = {"x86": "#", "arm": "//"}
_LABEL = re.compile(r'^"?([A-Za-z_.$][\w.$]*)"?:\s*$')
_LOCAL = re.compile(r"\.L[\w$]+")


class ToolError(Exception):
    """A problem the student can fix; the message says how."""


def load_snippets() -> dict:
    return json.loads((HERE / "snippets.json").read_text(encoding="utf-8"))


def compiler_id(arch: str) -> str:
    out = subprocess.run([COMPILERS[arch], "--version"], capture_output=True, text=True, check=True)
    return out.stdout.splitlines()[0].strip()


def compile_asm(src: Path, arch: str = "x86", opt: int = 0) -> str:
    cmd = [COMPILERS[arch], "-S", f"-O{opt}", *GCC_OPTIONS[arch], "-o", "-", str(src)]
    res = subprocess.run(cmd, capture_output=True, text=True)
    if res.returncode != 0:
        raise ToolError("gcc could not compile " + src.name + ":\n" + res.stderr.strip())
    return res.stdout


def normalise(text: str, arch: str = "x86") -> list:
    """Return the readable lines of a gcc -S listing (see the module docstring)."""
    rows = []  # (kind, value): kind is "func", "label" or "insn"
    for raw in text.splitlines():
        line = raw.split(COMMENT[arch], 1)[0].strip()
        if not line:
            continue
        m = _LABEL.match(line)
        if m:
            name = m.group(1)
            rows.append(("label" if name.startswith(".L") else "func", name))
            continue
        if line.startswith("."):
            continue  # a directive: a note for the assembler, not an instruction
        mnemonic, _, ops = line.replace("\t", " ").partition(" ")
        ops = re.sub(r"\s*,\s*", ", ", ops.strip())
        ops = re.sub(r'"([\w.$@]+)"', r"\1", ops)  # gcc 16 writes call "printf"; drop the quotes
        rows.append(("insn", (mnemonic + " " + ops).strip()))
    used = set()
    for kind, value in rows:
        if kind == "insn":
            used.update(_LOCAL.findall(value))
    names = {}

    def rename(m):
        return names.setdefault(m.group(0), f"L{len(names) + 1}")

    out = []
    for i, (kind, value) in enumerate(rows):
        if kind == "func":
            names.clear()  # label numbers start again in every function
            if out:
                out.append("")
            out.append(value + ":")
        elif kind == "label":
            # Keep a jump target; drop labels on data (text strings), which no instruction follows.
            nxt = next((k for k, _ in rows[i + 1:] if k != "label"), None)
            if value in used and nxt == "insn":
                out.append(_LOCAL.sub(rename, value) + ":")
        else:
            out.append("    " + _LOCAL.sub(rename, value))
    return out


def function_block(lines: list, name: str) -> list:
    """The lines of one function (its name line up to the next function)."""
    block, inside = [], False
    for line in lines:
        if line.endswith(":") and not line.startswith(" ") and not re.match(r"L\d+:$", line):
            inside = line == name + ":"
        if inside:
            block.append(line)
    while block and block[-1] == "":
        block.pop()
    return block


def behaviour(src: Path, name: str, tests: list, timeout: int = 5) -> str:
    """Compile src with a test program that calls name() on each test, and return the output."""
    calls = "\n".join(f'    printf("%lld\\n", (long long)({name}({t})));' for t in tests)
    harness = f'#include "{src.resolve().as_posix()}"\n#include <stdio.h>\nint main(void) {{\n{calls}\n    return 0;\n}}\n'
    with tempfile.TemporaryDirectory() as tmp:
        c_file, exe = Path(tmp) / "harness.c", Path(tmp) / "harness"
        c_file.write_text(harness, encoding="utf-8")
        res = subprocess.run(["gcc", "-O0", "-w", "-o", str(exe), str(c_file)], capture_output=True, text=True)
        if res.returncode != 0:
            if "multiple definition of `main'" in res.stderr or "redefinition of 'main'" in res.stderr:
                raise ToolError("Remove main() from your file: it should hold only " + name + "().")
            raise ToolError("gcc could not build a test program around your function:\n" + res.stderr.strip())
        try:
            run = subprocess.run([str(exe)], capture_output=True, text=True, timeout=timeout)
        except subprocess.TimeoutExpired:
            raise ToolError(f"{name}() did not finish within {timeout} seconds. Is there an endless loop?")
        if run.returncode != 0:
            raise ToolError(f"{name}() crashed while being tested (exit code {run.returncode}).")
    return run.stdout


def flag_for(name: str, output: str) -> str:
    digest = hashlib.sha256(f"cyb307-week03:{name}:{output}".encode()).hexdigest()
    return "CYB307" + "{" + digest[:12] + "}"   # split so the repo flag scan stays strict


def snippet_header(name: str, meta: dict, compiler: str) -> list:
    return [
        f"# {name}.s  (CYB307 Week 3: Guess the C)",
        f"# C signature: {meta['signature']}",
        f"# Compiled for {ARCH_NAMES[meta['arch']]} at -O{meta['opt']} by: {compiler}",
        f"# Check a guess:  guess-check {name[len('mystery'):]} yourfile.c",
    ]


def fail(msg: str) -> None:
    print(msg, file=sys.stderr)
    sys.exit(1)


os.environ.setdefault("LC_ALL", "C")  # gcc messages in plain English
