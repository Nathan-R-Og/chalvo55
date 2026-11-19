"""

CHALVO 55 GBS CREATOR
Easy setup version
AKA "Franken"

This script creates a .gbs file from a rom input.
The GBS header is created manually from assembly
(because Chalvo's Audio drivers relies on manual interrupt manipulation)
and the rest is taken directly from rom.
The rom half must be patched to work, but otherwise it is a generic Gameboy rom.

"""

import subprocess
import os

#playHeader is generated with length and looping info
#gameFunc is 0x200-0x8000 of rom (the second half of bank 0 and all of bank 1)
#except there are minor differences???? i guess it effects how the song is played?
e_order = bytearray()

b1 = [
    "split/music/stage1.bin", #song 0
    "split/music/boss.bin", #song 8 (goes till 14)
    "split/music/die.bin", #song 16
    "split/music/invincibility.bin", #song 17
    "split/music/stageClear.bin", #song 18
    "split/music/password.bin", #song 19
    "split/music/stage2.bin", #song 1
    "split/music/ending.bin", #song 20
]
e_b1 = bytearray()

b2 = [
    "split/music/gameOver.bin", #song 22
    "split/music/stage8.bin", #song 7
    "split/music/stage4.bin", #song 3
    "split/music/stage5.bin", #song 4
    "split/music/stage3.bin", #song 2
    "split/music/stage7.bin", #song 6
    "split/music/unk1.bin", #song 21
    "split/music/finalBoss.bin", #song 15
]
e_b2 = bytearray()

b3 = [
    "split/music/specialStage.bin", #song 27
    "split/music/intro2.bin", #song 28
    "split/music/stageStart.bin", #song 24
    "split/music/continue.bin", #song 25
    "split/music/intro1.bin", #song 26
    "split/music/unk2.bin", #song 29
    "split/music/stage6.bin", #song 5
    "split/music/title.bin", #song 23
    "split/music/worldMap.bin", #song 30
]
e_b3 = bytearray()

subprocess.run(f"rgbasm -o gbs.o tools/gbs_franken/gbs.asm", shell = True, executable="/bin/bash")
subprocess.run(f"rgblink -o gbs.gb gbs.o", shell = True, executable="/bin/bash")
e_order += open("gbs.gb", "rb").read()[:0x200]
e_order += open("chalvo.gb", "rb").read()[0x200:0x4000]
#nop out bad instructions
e_order[0x900:0x902] = bytearray([0,0])
e_order[0xc32] = 0
e_order[0xc3a:0xc3c] = bytearray([0,0])
e_order[0x1bee:0x1bf0] = bytearray([0,0])

os.remove("gbs.o")
os.remove("gbs.gb")

for file in b1:
    e_b1 += open(file, "rb").read()
e_b1 += bytearray(0x4000 - len(e_b1))
for file in b2:
    e_b2 += open(file, "rb").read()
e_b2 += bytearray(0x4000 - len(e_b2))
for file in b3:
    e_b3 += open(file, "rb").read()
e_b3 += bytearray(0x4000 - len(e_b3))
e_order += e_b1
e_order += e_b2
e_order += e_b3

#patch music_list to make proper asm
bank_order = [
    "stage1", #0
    "stage2", #1
    "stage3", #2
    "stage4", #3
    "stage5", #4
    "stage6", #5
    "stage7", #6
    "stage8", #7
    "boss", #8
    "boss", #9
    "boss", #$A
    "boss", #$B
    "boss", #$C
    "boss", #$D
    "boss", #$E
    "finalBoss", #$F
    "die", #$10
    "invincibility", #$11
    "stageClear", #$12
    "password", #$13
    "ending", #$14
    "unk1", #$15
    "gameOver", #$16
    "title", #$17
    "stageStart", #$18
    "continue", #$19
    "intro1", #$1A
    "specialStage", #$1B
    "intro2", #$1C
    "unk2", #$1D
    "worldMap", #$1E
]
music_list = 0x94e
i = 0
for entry in bank_order:
    bank = -1
    b1_results = [a for a in b1 if a.find(entry) != -1]
    b2_results = [a for a in b2 if a.find(entry) != -1]
    b3_results = [a for a in b3 if a.find(entry) != -1]
    if len(b1_results) > 0:
        bank = 1
    elif len(b2_results) > 0:
        bank = 2
    elif len(b3_results) > 0:
        bank = 3
    else:
        break
    e_order[music_list+(i*9)] = bank
    i += 1

#make gbs
open("tools/outputs/music.gbs", "wb").write(e_order)
print("done! drag outside of WSL and play it a compatible player to listen!")