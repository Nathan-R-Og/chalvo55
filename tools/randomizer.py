from enum import Enum

class Tile_IDS(Enum):
    # default air block
    TILE_NONE = 0 # 0x0

    # the last hit of a breakable block as a tile
    TILE_LASTHITBREAKABLE = 1 # 0x1
    # the full health breakable block
    TILE_FIRSTHITBREAKABLE = 2 # 0x2

    # default solid block that cannot be broken (not walls)
    TILE_SOLIDBLOCK = 3 # 0x3

    # ground conveyor that will push non-ball chalvo (right)
    TILE_CONVEYORRIGHT = 4 # 0x4

    # a spring but you can push it!!!
    TILE_PUSHABLE_SPRING = 5 # 0x5
    # a BLOCK but you can push it!!!
    TILE_PUSHABLE_BLOCK = 6 # 0x6

    # elevator block tile
    # all elevator block tiles' names are formatted 'TILE_EVEVATOR_<x>,<y>' inclusive
    TILE_ELEVATOR_0_4 = 7 # 0x7

    # the ground-based spring
    TILE_SPRINGBLOCK = 8 # 0x8

    # invisible glass block
    # is also used for invisible walls by removing the glass texture
    TILE_INVISIBLEGLASS = 9 # 0x9

    # bouncy ball! (mostly seen in stage 2)
    TILE_BOUNCEBALL = 10 # 0xA

    # spike tile facing up
    TILE_SPIKEUP = 11 # 0xB

    # blackhole tile that will KILL chalvo
    TILE_BLACKHOLE = 12 # 0xC

    # tile that will send chalvo to a specific area
    TILE_WARPBOX = 13 # 0xD

    # spawn location for the default 'single hit' enemy of the stage
    TILE_SINGLEHIT_ENEMYSPAWN = 14 # 0xE
    # spawn location for the default 'double hit' enemy of the stage
    TILE_DOUBLEHIT_ENEMYSPAWN = 15 # 0xF
    # spawn location for the impossible to hit enemy (should be global iirc)
    TILE_CANTHIT_ENEMYSPAWN = 16 # 0x10

    # invincibility pickup tile
    TILE_INVINCIBILITYPICKUP = 17 # 0x11

    # pickup that will increase your bounce height (says UP)
    TILE_UPBOUNCEPICKUP = 18 # 0x12

    # diamond pickups. each set a different flag with different scripts
    # i know WHY there are flags but the fact the boss entrance doesnt use them kinda sucks
    TILE_DIAMONDPICKUP_SETFLAG0 = 19 # 0x13
    TILE_DIAMONDPICKUP_SETFLAG1 = 20 # 0x14
    TILE_DIAMONDPICKUP_SETFLAG2 = 21 # 0x15
    TILE_DIAMONDPICKUP_SETFLAG3 = 22 # 0x16
    TILE_DIAMONDPICKUP_SETFLAG4 = 23 # 0x17

    # 'GOAL' pickup to clear X blocks out of the way
    TILE_GOALCARD = 24 # 0x18
    # said X blocks
    TILE_GOALWALL = 25 # 0x19

    # different sets of GOAL assets to mix and match flags
    TILE_GOALCARD2 = 26 # 0x1A
    TILE_GOALWALL_DUPE = 27 # 0x1B
    TILE_GOALWALL_DUPE2 = 28 # 0x1C
    TILE_GOALWALL_DUPE3 = 29 # 0x1D

    # ground conveyor that will push non-ball chalvo (left)
    TILE_CONVEYORLEFT = 30 # 0x1E

    # spike tile facing down
    TILE_SPIKEDOWN = 31 # 0x1F

    # the demon looking face blocking the entrance of each stage (needs diamonds!)
    TILE_BOSSENTRANCE = 32 # 0x20

    # see TILE_ELEVATOR_0_4
    TILE_ELEVATOR_0_7 = 33 # 0x21
    TILE_ELEVATOR_0_9 = 34 # 0x22
    TILE_ELEVATOR_4_0 = 35 # 0x23
    TILE_ELEVATOR_7_0 = 36 # 0x24
    TILE_ELEVATOR_10_0 = 37 # 0x25

    # mostly used for bonus rooms. push to break
    TILE_PUSHBREAKBLOCK = 38 # 0x26

    # life pickup that sets flag 0
    TILE_LIFEPICKUP_SETFLAG0 = 39 # 0x27

    # the boss shutter protecting the mob bros for every odd numbered stage (left)
    TILE_BOSSSHUTTERLEFT = 40 # 0x28

    # the control panel the mob bros use to control enemies
    TILE_BOSSCONTROLPANEL = 41 # 0x29

    # the button to push to beat boss 1 (as far as i'm aware)
    TILE_BOSSBUTTONLEFT = 42 # 0x2A
    TILE_BOSSBUTTONRIGHT = 43 # 0x2B

    # the position (top left) in which a boss enemy will spawn on the grid
    TILE_BOSSOBJECTSPAWN = 44 # 0x2C

    # the block used (on contact) to start the boss fight
    TILE_BOSSBLOCKTRIGGER = 45 # 0x2D

    # blocks that appear when you beat an odd numbered boss (so you can escape)
    TILE_BOSSWINBLOCK = 46 # 0x2E

    # the boss shutter protecting the mob bros for every odd numbered stage (right)
    TILE_BOSSSHUTTERRIGHT = 47 # 0x2F

    # tile that appears once the boss activates
    TILE_BOSSDOOR = 48 # 0x30

    # tile position (top left) to spawn the mob bro on odd numbered stages
    TILE_BOSSMOBBROPOSITION = 49 # 0x31

    # the air block used (on contact) to start the boss fight
    TILE_BOSSAIRTRIGGER = 50 # 0x32

    # O machine block part used in machine bosses
    TILE_BOSSMACHINEO = 51 # 0x33
    # X machine block part used in machine bosses
    TILE_BOSSMACHINEX = 52 # 0x34

    TILE_UNUSED35 = 53 # 0x35

    # that weird block that pushes a thing out on machine bosses
    TILE_BOSSMACHINEPUSHERRIGHT = 54 # 0x36
    TILE_BOSSMACHINEPUSHERLEFT = 55 # 0x37

    # the 2x2 machine eye used in machine bosses (4 parts)
    TILE_BOSSMACHINEEYE1 = 56 # 0x38
    TILE_BOSSMACHINEEYE2 = 57 # 0x39
    TILE_BOSSMACHINEEYE3 = 58 # 0x3A
    TILE_BOSSMACHINEEYE4 = 59 # 0x3B

    # machine boss long piece (horizontal)
    TILE_BOSSMACHINELONG = 60 # 0x3C

    # machine boss long piece ender
    TILE_BOSSMACHINELONGENDER = 61 # 0x3D

    # 1x2 machine boss thruster(?) thing (2 parts)
    TILE_BOSSMACHINETHRUSTER1 = 62 # 0x3E
    TILE_BOSSMACHINETHRUSTER2 = 63 # 0x3F

    # the 2x2 machine wheel used in machine bosses (4 parts)
    TILE_BOSSMACHINEWHEEL1 = 64 # 0x40
    TILE_BOSSMACHINEWHEEL2 = 65 # 0x41
    TILE_BOSSMACHINEWHEEL3 = 66 # 0x42
    TILE_BOSSMACHINEWHEEL4 = 67 # 0x43

    # 2x1 machine gun (2 parts)
    TILE_BOSSMACHINEGUN1 = 68 # 0x44
    TILE_BOSSMACHINEGUN2 = 69 # 0x45

    # its just a rock
    TILE_BOSSROCK = 70 # 0x46

    # life pickups that set specific flags (so you can't get them again)
    TILE_LIFEPICKUP_SETFLAG1 = 71 # 0x47
    TILE_LIFEPICKUP_SETFLAG2 = 72 # 0x48
    TILE_LIFEPICKUP_SETFLAG3 = 73 # 0x49
    TILE_LIFEPICKUP_SETFLAG4 = 74 # 0x4A
    TILE_LIFEPICKUP_SETFLAG5 = 75 # 0x4B
    TILE_LIFEPICKUP_SETFLAG6 = 76 # 0x4C
    TILE_LIFEPICKUP_SETFLAG7 = 77 # 0x4D

class Room(object):
    tiles = []
    up_room = -1
    down_room = -1
    left_room = -1
    right_room = -1
    teleport_to = -1
    teleport_x = -1
    teleport_y = -1
    def __init__(self, bytedata):
        self.parse(bytedata)
    def parse(self, bytedata):
        self.tiles = [byte for byte in bytedata]

class Stage(object):
    roomtable = []
    hidden_rooms = []
    rooms = []
    tiledefs = []
    def parse_levelmap_roomtable(self, inbytes):
        self.roomtable = [byte for byte in inbytes if byte < 0x80]

#for vanilla exits that Dont make sense :tm:
#udlr
overrides = {
    "Stage_1": {
        0: [-1, -1, 1, 2],
        3: [-1, 1, -1, 4],
        4: [7, -1, 3, -1],
        5: [8, 2, -1, -1],
        6: [9, -1, -1, 7],
        7: [-1, 4, 6, 8],
    },
    "Stage_2": {
        3: [0, 6, -1, -1],
        4: [1, -1, 5, -1],
        7: [-1, 9, 8, 6],
        8: [5, -1, -1, 7],
        10: [8, 14, -1, 9],
    },
    "Stage_3": {
        0: [1, -1, -1, 4],
        2: [-1, -1, -1, 5],
        4: [3, 5, 0, -1],
        5: [4, -1, 2, -1],
        6: [-1, 7, 3, -1],
        7: [6, 8, -1, 10],
        8: [7, -1, -1, 11],
        9: [-1, 10, -1, 13],
    },
    "Stage_6": {
        0: [5, -1, 1, -1],
    },
}

class MapInfo(object):
    stage_data = {
        "Stage_1": Stage(),
        "Stage_2": Stage(),
        "Stage_3": Stage(),
        "Stage_4": Stage(),
        "Stage_5": Stage(),
        "Stage_6": Stage(),
        "Stage_7": Stage(),
        "Stage_8": Stage(),
        "Special": Stage(),
    }
    def decompile(self):

        levelmap_roomtable = open("split/levelmap_roomtable.bin", "rb").read()

        for i in range(9):
            key = ""
            key_real = ""
            if i < 8:
                key_real = str(i+1)
                key = f"Stage_{key_real}"
                this_stage = self.stage_data[key]
                this_stage.parse_levelmap_roomtable(levelmap_roomtable[i*0x10:(i+1)*0x10])
            else:
                if i == 8:
                    key = "Special"
                elif i == 9:
                    key = "Boss"
                key_real = key.lower()
                this_stage = self.stage_data[key]

            rooms = open(f"split/stage/{key_real}/rooms.bin", "rb").read()
            array = []
            x = 0
            size = 16*16
            while x < len(rooms):
                array.append(Room(rooms[x:x+size]))
                x += size
            this_stage.rooms = array

            if key_real != "boss":

                map = open(f"split/stage/{key_real}/map.bin", "rb").read()
                x = 0
                s = 0
                while x < len(map):
                    data = map[x:x+8]
                    r : Room = array[s]
                    r.up_room = data[0]
                    if r.up_room > 0x7F:
                        r.up_room -= 0x100
                    r.down_room = data[1]
                    if r.down_room > 0x7F:
                        r.down_room -= 0x100
                    r.left_room = data[2]
                    if r.left_room > 0x7F:
                        r.left_room -= 0x100
                    r.right_room = data[3]
                    if r.right_room > 0x7F:
                        r.right_room -= 0x100
                    r.teleport_to = data[4]
                    if r.teleport_to > 0x7F:
                        r.teleport_to -= 0x100
                    r.teleport_x = data[5]
                    if r.teleport_x > 0x7F:
                        r.teleport_x -= 0x100
                    r.teleport_y = data[6]
                    if r.teleport_y > 0x7F:
                        r.teleport_y -= 0x100
                    x += 8
                    s += 1

                tiledefs = open(f"split/stage/{key_real}/tiledefs.bin", "rb").read()

                x = 0
                while x < len(tiledefs):
                    dim = (tiledefs[x], tiledefs[x+1])
                    newDef = list(dim)
                    subCount = dim[0] * dim[1]
                    if dim in [(0xff, 0xff), (0x00, 0x00)]:
                        subCount = 4
                    for count in range(subCount):
                        newDef.append(tiledefs[x+2+count])

                    x += subCount
                    x += 2
                    this_stage.tiledefs.append(newDef)

        hidden_room_list = open("split/hidden_room_list.bin", "rb").read()

        i = 0
        while i < len(hidden_room_list):
            level_id = hidden_room_list[i]+1
            room = hidden_room_list[i+1]
            if level_id == 0x100 and room == 0xff:
                break
            self.stage_data[f"Stage_{level_id}"].hidden_rooms.append(room)
            i += 2

Map_Stuff = MapInfo()
Map_Stuff.decompile()

class ChalvoObject(object):
    pos = (-1,-1)
    room = -1
    stage = ""
    def __init__(self, pos):
        self.pos = pos

class Life(ChalvoObject):
    flag = -1
    pos = (-1,-1)
    def __init__(self, flag, pos):
        super().__init__(pos)
        self.flag = flag

class Diamond(ChalvoObject):
    def __init__(self, pos):
        super().__init__(pos)

for stage in list(Map_Stuff.stage_data.keys()):
    my_stage = Map_Stuff.stage_data[stage]

    lives = {}
    diamonds = []



print("s")