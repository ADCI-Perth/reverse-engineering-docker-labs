CASE FILE 06 - FIRST CONTACT

A client's Linux server was found running a process called "kworker/0:1" that was not a
kernel thread. Their admin copied the program file and sent it to us. We call it GhostBeacon.

GhostBeacon is a TRAINING SAMPLE written for CYB307. It looks and behaves like simple Linux
malware, but it is harmless: its server name ends in .invalid so it can never reach the real
internet, and it writes nothing outside /tmp. Treat it as real anyway. That is the point.

Rules for this week (static analysis only):
  - Do not run it. It is not executable, and you do not need it to be.
  - Work on a copy in /workspace/week06-work. The original stays read-only.
  - Tools: sha256sum, file, strings, floss, readelf, objdump, capa, r2, Ghidra, CyberChef.

What the client wants to know:
  1. How often does it call home?              case-check interval <seconds>
  2. Where would it install itself to survive a reboot?
                                               case-check persist <~/path>
  3. Its settings are encrypted. What is the key?
                                               case-check key <8 characters>
  4. Decrypt the settings. Which campaign is this?
                                               case-check camp <ID>

Each answer gives a flag. Submit the flags to the scoreboard. Fill in your triage card as you go.
