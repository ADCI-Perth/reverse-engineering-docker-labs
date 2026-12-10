CHEAT CODES
===========

Everything in this folder is in-house software written for CYB307. You may copy it and
patch the copies. Work in your own folder (this one is read-only):

    mkdir -p /workspace/week05-work
    cd /workspace/week05-work
    cp /workspace/week05/ctf/courier307 .
    re-run ./courier307

COURIER 307 (four flags)
  Deliver cargo across five sectors with three shields. The game is rigged. Patch a copy
  for each change below, then test it with patch-check (it prints the flag):

    patch-check 1 mycopy     shields never go down       (change bytes inside take_hit)
    patch-check 2 mycopy     the jump gate opens         (change bytes inside jump_gate)
    patch-check 3 mycopy     flies with a debugger       (change bytes inside preflight)
    patch-check 4 mycopy     order 7 is accepted         (change bytes inside command_loop)

  Use a fresh copy for each patch. Never insert or delete bytes: change them in place.
  Tools: objdump, re-debug, Ghidra, rasm2 (instruction -> bytes), r2 -w (write bytes),
  cmp -l and radiff2 (what did I change?).

MATCH THE DECOMPILER (two flags)
  match307 is stripped and optimised. Open it in Ghidra, find f01 to f10, and match each
  one to a snippet in snippets.txt. Check with match-check (see the end of snippets.txt).

MIRAGE 307 (one flag)
  A field sample: a harmless training mimic of the Mirai IoT malware, written for this unit.
  It has no network code. Its secrets are in a hidden string table. Find the C2 name and
  the third default login, then:  field-check C2-NAME USER:PASSWORD
  mirage307 is the x86-64 build; mirage307-arm64 is the same program for ARM
  (run it with qemu-aarch64).
