"""

CHALVO 55 GBS CREATOR
Optimized setup version

This script creates a .gbs file from assembly files.
In this version, the entire file is compiled and linked using RGBDS.
This makes it to where ONLY the audio driver and music data is present.

"""


import subprocess
import os
import argparse



parser = argparse.ArgumentParser(description="Configure the project")
parser.add_argument(
    "-b", "--badmusic",
    nargs='?',
    type=str,
)
parser.add_argument(
    "-d", "--dupes",
    nargs='?',
    type=str,
)
args = parser.parse_args()


#playHeader is generated with length and looping info
#gameFunc is 0x200-0x8000 of rom (the second half of bank 0 and all of bank 1)
#except there are minor differences???? i guess it effects how the song is played?
e_order = bytearray()


lines = open("src/bank_000.asm", "r").readlines()
i = 0
x = -1
while i < len(lines):
    if lines[i].find("Call_000_08df") != -1:
        x = i
    if lines[i].find("Call_000_22e6") != -1:
        break
    i += 1

audio_logic = lines[x:i-1]

patches = {
    "Music_Player": {
        2: "nop", #replace initial escape
        6: "nop :: nop", #do not reset timer
    },
    "Call_000_08df": {
        16: "nop :: nop", #do not reset timer
    },
    "Mus_LameEnd": {
        8: "nop :: nop", #do not reset timer
    },
}

for patch in list(patches.keys()):
    i = 0
    while i < len(audio_logic):
        line = audio_logic[i]
        if line == f"{patch}:\n":
            x = 0
            i += 1

            valid = True
            while valid:
                line = audio_logic[i]
                bitch = list(patches[patch].keys())
                if len(bitch) == 0:
                    break
                if x in bitch:
                    data = patches[patch][x]
                    audio_logic[i] = f"    {data}\n"
                    line = audio_logic[i]
                    del patches[patch][x]

                i += 1
                valid = line.startswith("    ")
                if valid and not line.startswith("    ;"):
                    x += 1
                valid |= line == "\n"
            break
        i += 1


open("tools/gbs/musicplayer.asm", "w").writelines(audio_logic)

lines = open("src/music.asm", "r").readlines()
i = 0
banki = 1
while i < len(lines):
    if lines[i].find("BANK[") != -1:
        arg = lines[i].split("BANK[")[0]
        lines[i] = f"{arg}BANK[{banki}]\n"
        banki += 1
    i += 1
open("tools/gbs/music.asm", "w").writelines(lines)

defines = ""
if args.badmusic:
    defines += " -D BAD"
    if args.dupes:
        defines += " -D DUPES"

subprocess.run(f"rgbasm -o gbs.o tools/gbs/gbs.asm{defines}", shell = True, executable="/bin/bash")
subprocess.run(f"rgblink -o gbs.gb gbs.o", shell = True, executable="/bin/bash")

e_order = open("gbs.gb", "rb").read()
os.remove("gbs.o")
os.remove("gbs.gb")

#make gbs
open("tools/outputs/music.gbs", "wb").write(e_order)
print("done! drag outside of WSL and play it a compatible player to listen!")