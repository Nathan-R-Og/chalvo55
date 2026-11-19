binary = open("tools/outputs/game.tbm", "rb").read()

do_song = b"BATTLE"
data = bytearray()

end_song = b"SONG"
end_inst = b"INST"
i = 0
start = 0
end = 0
while i < len(binary):
    if i+len(do_song) >= len(binary):
        break
    if binary[i:i+len(do_song)] == do_song:
        start = i+len(do_song)
    if binary[i:i+len(end_song)] == end_song and start != 0:
        break
    if binary[i:i+len(end_inst)] == end_inst and start != 0:
        break
    i += 1

data = binary[start:i]

rows_beat = data[0]
rows_measure = data[1]
speed = data[2]
tracks = data[3]+1
rows = data[4]
p_end = 8+(tracks*4)
patterns = data[8:8+(tracks*4)]
p_data = data[p_end+1:]

class Note(object):
    note_table = {
        1: "C",
        2: "C#",
        3: "D",
        4: "D#",
        5: "E",
        6: "F",
        7: "F#",
        8: "G",
        9: "G#",
        10: "A",
        11: "A#",
        12: "B",
    }
    def __init__(self, binary):
        self.bytes = binary
        self.decompile(binary)
        self.length = 1

    def decompile(self, binary):
        self.effect1 = (binary[5:6+1])
        self.effect2 = (binary[7:8+1])

        effect_list = {
            0: "NONE",
            1: "B",
            2: "C",
            3: "D",
            4: "F",
            5: "T",
            6: "E",
            7: "V",
            8: "I",
            9: "H",
            0xA: "S",
            0xB: "G",
            0xC: "L",
            0xD: ["0","Arpeggio"],
            0xE: "1",
            0xF: "2",

            0x10: "3",
            0x11: "4",
            0x12: "5",
            0x13: "P",
            0x14: "Q",
            0x15: "R",
            0x16: "J",

        }


        note_index = 3
        if binary[note_index] == 0:
            self.note = "NONE"
            return
        elif binary[note_index] == 0x55:
            self.note = "STOP"
            return



        step = (binary[note_index]-1)%0xC
        octave = (binary[note_index]-1)//0xC
        self.note = self.note_table[step+1]+"-"+str(octave+2)



sizeof = 0x9
Notes = [Note(p_data[i*sizeof:(i+1)*sizeof]) for i in range(len(p_data) // sizeof)]

i = 0
while i < len(Notes):
    note = Notes[i]
    if note.note == "NONE":
        if i == 0:
            print("die")
            exit(6)
        note.note[i-1]
        continue
    i += 1