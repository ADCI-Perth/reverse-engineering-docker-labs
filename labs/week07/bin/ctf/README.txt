CASE FILE 07 - LIVE FIRE

The client found a second copy of GhostBeacon on another server. It is a newer build (v2): new
key, new servers, new campaign. Last week we read v1 from the outside. This week we run v2 in
our lab and watch what it does.

GhostBeacon is a TRAINING SAMPLE written for CYB307. It is harmless: its server names end in
.invalid so they can never reach the real internet, and it writes nothing outside /tmp. The lab
network has no route out; the only "internet" it can reach is our fake one, which answers every
name and logs every request. Treat the sample as real anyway.

Rules for this week:
  - Run it only inside the week07 workbench, with re-run, re-trace or re-debug.
  - Capture first, then run: start tcpdump before you start the sample.
  - It checks in up to three times and then exits (about half a minute).

What the client wants to know:
  1. Which server does it call?                    live-check dns <name>
  2. What file does it drop on the machine?        live-check drop </full/path>
  3. Its server sends something back. What?        (the reply holds a flag: submit it)
  4. It carries a backup server it never uses here. Find it in memory.
                                                   live-check backup <name>

Each answer gives a flag. Submit the flags to the scoreboard. Add what you saw to last week's
triage card: what did running it confirm, and what did it show that reading it did not?
