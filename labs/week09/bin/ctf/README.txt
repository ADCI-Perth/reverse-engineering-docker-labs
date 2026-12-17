CASE FILE 09 - SHRINK-WRAPPED

Two things were found on the client's server.

1. kworker-update: from /var/tmp/.kworker-update. Their scanner passed it as clean.
   It is a TRAINING SAMPLE written for CYB307 and harmless, but treat it as real.
   It is not executable on purpose: DO NOT RUN IT. Static analysis only.
   Work on a copy in /workspace/week09-work, and hash before and after every change.
       case-check marker   <the 4 characters written over every UPX! marker>
       case-check unpacked <the SHA-256 of the file once repaired and unpacked>
       case-check key      <GhostBeacon's 8-character config key>
       case-check c2       <the C2 server name in its decoded config>

2. crontab.txt: a copy of their /etc/crontab. One line runs every 20 minutes.
   NEVER paste any of it into a shell. Decode it in CyberChef or Python.
       case-check drop     <the full address that line downloads from>

Sam: "The scanner unpacks UPX. This file says it isn't UPX. Put the label back,
unwrap it, and read what is inside. Then tell me what that cron line fetches."

Each answer gives a flag. Submit the flags to the scoreboard.
