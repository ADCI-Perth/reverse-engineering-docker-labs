# Week 3: Learn the language

## Your brief

Everything the contractor left behind is compiled. Before you can read his
tools, you need to read the language they end up in: assembly. Today is
language school. At the end, your team plays *Guess the C*: read eight
snippets of assembly and write the C that made them.

## Start

| Step | Windows (PowerShell) | Mac / Linux |
|------|----------------------|-------------|
| Download the images (first time only) | `.\re.ps1 pull` | `make pull` |
| Start Week 3 | `.\re.ps1 run-week 3` | `make run-week3` |
| Open the workbench shell | `docker exec -it week03-workbench bash` | `docker exec -it week03-workbench bash` |

Setup help (Docker memory, PowerShell execution policy) is in the
[Week 1 README](../week01/README.md).

The files are in `/workspace/week03` inside the workbench (read-only):

| Folder | What |
|--------|------|
| `lesson/` | `lesson.c` (six tiny functions), the same program built for x86-64 (`lesson`) and ARM64 (`lesson_arm`), and `hello.s` |
| `ctf/` | the eight *Guess the C* snippets and a `README.txt` |
| `tools/` | `asm-view` (shows the useful part of gcc's assembly) and `guess-check` (checks your guess) |

Work in your own folder, so your files are kept:

```bash
mkdir -p /workspace/week03-work
cd /workspace/week03-work
```

Anything you save in `/workspace` appears in the `workspace/` folder of this
repository on your computer.

## Compiler Explorer (optional, at home)

<https://godbolt.org> shows C and its assembly side by side as you type. It is
great for practising with **your own** code. Never paste lab files or evidence
into a public website.

## Stop

| Action | Windows (PowerShell) | Mac / Linux |
|--------|----------------------|-------------|
| Stop Week 3 | `.\re.ps1 stop-week 3` | `make stop-week3` |
| Stop everything | `.\re.ps1 stop-all` | `make stop-all` |
