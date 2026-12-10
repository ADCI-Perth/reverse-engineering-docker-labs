VAULT 307
=========

The contractor's lockbox. Six locks, one line of input each. Every wrong line sounds
the ALARM: the vault logs it in alarms.log and shuts. Alarms cost nothing; write them
in your field notes.

Work in your own folder (this one is read-only):

    mkdir -p /workspace/week04-work
    cd /workspace/week04-work
    re-run /workspace/week04/ctf/vault307

answers.txt: put the lines you have already solved, one per line, in a file called
answers.txt in your work folder. The vault reads that file first, then the keyboard,
so you never retype a lock you have opened.

Debugging: re-debug /workspace/week04/ctf/vault307
The vault starts stopped. Set your breakpoints (for example: break lock_2), then
type continue. The functions are named lock_1 to lock_6.

Each open lock prints a flag. Submit it on the scoreboard.
