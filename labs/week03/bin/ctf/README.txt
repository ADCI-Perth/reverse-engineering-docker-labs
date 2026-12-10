Week 3 sprint: Guess the C
==========================

Each mysteryN.s is one C function, compiled by gcc. Your job: write the C.

  1. Read the snippet:            cat mystery1.s
  2. Write your guess in a file:  nano /workspace/week03-work/guess1.c
     (only the function, with the signature shown in the snippet; no main)
  3. Check it:                    guess-check 1 /workspace/week03-work/guess1.c

An exact match prints a flag for the scoreboard. A DIFF shows both listings side by side.

| Snippet | Points | Shown as |
|---------|--------|----------|
| mystery1.s | 100 | x86-64, -O0 |
| mystery2.s | 100 | x86-64, -O0 |
| mystery3.s | 100 | x86-64, -O0 |
| mystery4.s | 200 | x86-64, -O0 |
| mystery5.s | 200 | x86-64, -O0 |
| mystery6.s | 200 | x86-64, -O2 |
| mystery7.s | 300 | x86-64, -O2 |
| mystery8.s | 300 | ARM64, -O1 |
