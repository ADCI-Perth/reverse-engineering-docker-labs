CASE FILE 08 - CONTAINMENT BREACH

Two things arrived from the client today.

1. case08/docker-compose.unsafe.yaml: the "malware sandbox" a contractor built for them on a
   shared laptop. DO NOT RUN IT. Read it. Every line you need is visible with:
       cat -n case08/docker-compose.unsafe.yaml
   Sort its dangerous lines into three groups and report each group with audit-check:
       escape    lines that give a sample power over the host machine      audit-check escape 1,2,3
       network   lines that reach the real internet or open it to others   audit-check network 4,5
       handling  lines that damage the evidence or run samples unattended  audit-check handling 6,7
   Then write your own safe copy (safe-compose.yaml in your work folder) and check it with
       compose-check safe-compose.yaml
   until it says SAFE. Bring it to the debrief.

2. invoice-0815.docm: the "invoice" that delivered GhostBeacon. It is a TRAINING SAMPLE written
   for CYB307 and harmless, but treat it as real: never open it in Word or LibreOffice.
   Read its macro with olevba and report what it would do:
       macro-check url  <the full address it would download from>
       macro-check drop <the file name it would save the download as>

Each answer gives a flag. Submit the flags to the scoreboard.
