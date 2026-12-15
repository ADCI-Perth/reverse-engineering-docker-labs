# Triage card

Copy this file into `/workspace/week06-work/` and fill it in. One card per sample.
Write what you saw and where you saw it (tool, address, offset). Mark guesses as guesses.

| Field | Finding | Evidence (tool and where) |
|---|---|---|
| Analyst and date | | |
| File name | | |
| SHA-256 | | `sha256sum` |
| MD5 (for older reports only) | | `md5sum` |
| Size (bytes) | | `ls -l` |
| File type, CPU, linking | | `file` |
| Stripped? | | `file`, `nm` |
| Interesting plain strings | | `strings` |
| Hidden strings (stack, decoded) | | `floss`, Ghidra |
| Imported functions that matter | | `objdump -T` |
| Sections and anything odd | | `readelf -S` |
| Capabilities (capa) | | `capa` (verify each in Ghidra) |
| Network indicators (domains, URLs, user agents) | | |
| Host indicators (files, paths, process names) | | |
| What it probably does (2-3 sentences) | | |
| Confidence (low / medium / high) and why | | |
| Next step (what to check dynamically) | | |
