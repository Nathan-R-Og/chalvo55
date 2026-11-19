; symbols wip

SECTION "WRAM", WRAM0
SHADOW_OAM: ds (40 * 4) ;$c000

unk_c0a0: ds ($c100 - $c0a0)

actors: ds ACTOR_sizeof * MAX_ACTORS ;$c100

unk_c480: ds ($c802 - $c480)

; actual variables

unk_c802: db
unk_c803: db
unk_c804: db
; 00:c803 playerScreenX
; 00:c804 playerScreenY
;has screen positions
unk_c805: db
unk_c806: db
;has screen positions... again
unk_c807: db
unk_c808: db

unk_c809: db
unk_c80a: db

sceneState: db ;$c80b
procState: db ;$c80c

rBGP_store: db
rOBP0_store: db
rOBP1_store: db
pal_fade_type: db
pal_fade_choices: db
fade_counts: db
fade_timei: db
rBGP_fade: db
rOBP0_fade: db
rOBP1_fade: db


; the state of the player at any given time.
playerState: db ;$c817
currentStage: db ;$c818


unk_c819: db
unk_c81a: db
unk_c81b: db
unk_c81c: db
unk_c81d: db
unk_c81e: db
fade_speed: db
unk_c820: db
unk_c821: db
unk_c822: db
unk_c823: db
unk_c824: db
unk_c825: db
unk_c826: db
unk_c827: db
unk_c828: db
unk_c829: db
unk_c82a: db
unk_c82b: db
unk_c82c: db
unk_c82d: db
unk_c82e: db
unk_c82f: db
unk_c830: db
unk_c831: dw
unk_c833: db
unk_c834: db
unk_c835: db
unk_c836: db
unk_c837: db
unk_c838: db
unk_c839: db
unk_c83a: db
unk_c83b: db
unk_c83c: db
unk_c83d: db
unk_c83e: db
unk_c83f: db
unk_c840: db
unk_c841: db
unk_c842: db
unk_c843: db
unk_c844: db
unk_c845: db
unk_c846: db
unk_c847: db
unk_c848: db
unk_c849: db
unk_c84a: db
unk_c84b: db
unk_c84c: db
unk_c84d: db
unk_c84e: db
unk_c84f: db
unk_c850: db
unk_c851: db
unk_c852: db
unk_c853: db
unk_c854: db
unk_c855: db
unk_c856: db
unk_c857: db
unk_c858: db
unk_c859: ds $10
unk_c869: db
unk_c86a: db
unk_c86b: db
unk_c86c: db
unk_c86d: db
unk_c86e: db
unk_c86f: db
unk_c870: db
unk_c871: db
unk_c872: db
unk_c873: db
unk_c874: db
unk_c875: db
unk_c876: db
unk_c877: db
unk_c878: db
unk_c879: ds $10
unk_c889: ds $10
unk_c899: ds $10
unk_c8a9: ds $10
unk_c8b9: ds $10
unk_c8c9: ds $10
unk_c8d9: ds $10
unk_c8e9: ds $10
unk_c8f9: ds $10
unk_c909: ds $10
unk_c919: ds $10
unk_c929: ds $10
unk_c939: ds $10
unk_c949: ds $10
unk_c959: ds $10
unk_c969: ds ($c974 - $c969)

; 00:c81b playerScreenX_origindistance_copy
; 0:c81c playerScreenY_origindistance_copy

; unsigned value for how many diamonds you have
diamonds: db ;$c974
; the flags to determine which diamonds have been gotten in the single level
levelDiamondsBitFlag: db ;$c975

unk_c976: db

; the flags to determine which lives have been gotten in the single level
levelLivesBitFlag: db ;$c977

; these need way more research
; bytes containing where chalvo will respawn on death
chalvoPosCheckpointX: db ;$c978
screenPosCheckpointX: db ;$c979
chalvoPosCheckpointY: db ;$c97a
screenPosCheckpointY: db ;$c97b

unk_c97c: db
unk_c97d: db
unk_c97e: db
unk_c97f: db
unk_c980: db
unk_c981: db
unk_c982: db
unk_c983: db
soundtest_i: db ;$c984
unk_c985: db
unk_c986: ds ($c98e - $c986)

;increments across this copied version to confirm whether or not it is valid
;technically size 6 but it doesnt know that
passwordStore: db ;$c98e

unk_c98f: db
unk_c990: db
unk_c991: db
unk_c992: db
unk_c993: db
unk_c994: db
unk_c995: db
unk_c996: db
unk_c997: db
unk_c998: db
unk_c999: db
unk_c99a: db
unk_c99b: db
unk_c99c: db
unk_c99d: db
unk_c99e: db
unk_c99f: db
unk_c9a0: db
unk_c9a1: db
unk_c9a2: db
unk_c9a3: db
unk_c9a4: db
unk_c9a5: db
unk_c9a6: db
unk_c9a7: db
unk_c9a8: db
unk_c9a9: db
unk_c9aa: db
unk_c9ab: db
unk_c9ac: db
unk_c9ad: db
unk_c9ae: db
unk_c9af: db
unk_c9b0: dw
unk_c9b2: db
unk_c9b3: db
unk_c9b4: db
unk_c9b5: db
unk_c9b6: db
unk_c9b7: db
unk_c9b8: db
unk_c9b9: db
unk_c9ba: db
unk_c9bb: db
unk_c9bc: db
unk_c9bd: db
unk_c9be: db
unk_c9bf: db
unk_c9c0: db
unk_c9c1: ds $10
unk_c9d1: ds $10
unk_c9e1: ds $10
unk_c9f1: db

cursorIndex: db ;$c9f2
passwordLetter: db ;$c9f3
currentPassword: db ;$c9f4 len 7
roomPointer: dw ;$c9f5

unk_c9f7: ds ($c9fc - $c9f7)

; the amount of lives the player has at a given time
playerLives: db ;$c9fc

unk_c9fd: db
unk_c9fe: db
store_bank: db
unk_ca00: dw
unk_ca02: db
unk_ca03: db
unk_ca04: db
unk_ca05: db
menu_roll_lastinput: db
menu_roll_waittime: db
menu_roll_delay: db
unk_ca09: db
unk_ca0a: db
unk_ca0b: db
unk_ca0c: db
unk_ca0d: db
unk_ca0e: db
unk_ca0f: db
;$20 size entries
;kinda like actors??? but for the crystals and stuff
;probably size $100
tile_anims: ds 8*$20
unk_cb10: db
unk_cb11: dw
unk_cb13: db
unk_cb14: db
unk_cb15: db
unk_cb16: db
unk_cb17: db
unk_cb18: db
unk_cb19: db
unk_cb1a: db
unk_cb1b: db
unk_cb1c: db
unk_cb1d: db
unk_cb1e: db
unk_cb1f: db

unk_cb20: db
unk_cb21: db
unk_cb22: db
; whether or not the demo for that stage is playing
demoing: db ;$cb23

; the time with no input in the title, so the demo can play
; little endian
titleDemoTimer: dw ;$cb24

unk_cb26: db
unk_cb27: db
unk_cb28: db
unk_cb29: db

holdTimer: db ;$cb2a
localInputHeld: db ;$cb2b

unk_cb2c: db
mus_bank: db
;unk_cb2e.0 == pulse 1 enabled
;unk_cb2e.1 == pulse 2 enabled
;unk_cb2e.2 == wave enabled
;unk_cb2e.3 == noise enabled
unk_cb2e: db ;flags???
unk_cb2f: db ;fade speed? (less = faster)
unk_cb30: db ;fade timei?
unk_cb31: db
mus_seg1: dw
unk_cb34: db
unk_cb35: db
mus_seg1_pitch: dw
unk_cb38: db
unk_cb39: db
unk_cb3a: db
unk_cb3b: db
unk_cb3c: db
unk_cb3d: db
unk_cb3e: db
unk_cb3f: db
unk_cb40: db
mus_seg1_initvol_env: db
unk_cb42: db
mus_seg1_slope_env: db
unk_cb44: db
unk_cb45: db
unk_cb46: db
unk_cb47: db
unk_cb48: db
unk_cb49: db
unk_cb4a: db
mus_seg2: dw
unk_cb4d: db
unk_cb4e: db
unk_cb4f: db
unk_cb50: db
unk_cb51: db
unk_cb52: db
unk_cb53: db
unk_cb54: db
unk_cb55: db
unk_cb56: db
unk_cb57: db
unk_cb58: db
unk_cb59: db
unk_cb5a: db
unk_cb5b: db
unk_cb5c: db
unk_cb5d: db
unk_cb5e: db
unk_cb5f: db
unk_cb60: db
unk_cb61: db
unk_cb62: db
mus_seg3: dw
unk_cb65: db
unk_cb66: db
unk_cb67: db
unk_cb68: db
unk_cb69: db
unk_cb6a: db
unk_cb6b: db
unk_cb6c: db
unk_cb6d: db
unk_cb6e: db
unk_cb6f: db
unk_cb70: db
unk_cb71: db
unk_cb72: db
unk_cb73: db
unk_cb74: db
unk_cb75: db
unk_cb76: db
unk_cb77: db
unk_cb78: db
mus_seg4: dw
unk_cb7b: db
unk_cb7c: db
unk_cb7d: db
unk_cb7e: db
unk_cb7f: db
unk_cb80: db
unk_cb81: db
unk_cb82: db
unk_cb83: db
unk_cb84: db
unk_cb85: db
unk_cb86: db
unk_cb87: db
unk_cb88: db
unk_cb89: db
unk_cb8a: db
unk_cb8b: db
unk_cb8c: db
unk_cb8d: db
unk_cb8e: db
unk_cb8f: db
unk_cb90: db
sfx1_musdata_pointer: dw
unk_cb93: db
unk_cb94: db
unk_cb95: db
unk_cb96: db
unk_cb97: db
unk_cb98: db
unk_cb99: db
unk_cb9a: db
unk_cb9b: db
unk_cb9c: db
unk_cb9d: db
unk_cb9e: db
unk_cb9f: db
unk_cba0: db
unk_cba1: db
unk_cba2: db
unk_cba3: db
unk_cba4: db
unk_cba5: db
unk_cba6: db
unk_cba7: db
unk_cba8: db
unk_cba9: db
sfx2_musdata_pointer: dw
unk_cbac: db
unk_cbad: db
unk_cbae: db
unk_cbaf: db
unk_cbb0: db
unk_cbb1: db
unk_cbb2: db
unk_cbb3: db
unk_cbb4: db
unk_cbb5: db
unk_cbb6: db
unk_cbb7: db
unk_cbb8: db
unk_cbb9: db
unk_cbba: db
unk_cbbb: db
unk_cbbc: db
unk_cbbd: db
unk_cbbe: db

unk_cbbf: db
;vram tile queue pointers?????
unk_cbc0: dw
unk_cbc2: dw

unk_cbc4: ds ($cc00-$cbc4)

;is this a vram tile queue???????
unk_cc00: ds $200

SHADOW_OAM2: ds (40 * 4)



SECTION "HRAM", HRAM
DMA_OAM_1: ds $a ;$ff80
unk_ff8a: ds 6
DMA_OAM_2: ds $a ;$ff90
unk_ff9a: db
INPUT_HOLD: db ; hold input poller at $FF9B
INPUT_PRESS: db ; press input poller at $FF9C
unk_ff9d: db
unk_ff9e: db
unk_ff9f: db
unk_ffa0: db
unk_ffa1: db
rIEStore: db ;$ffa2
unk_ffa3: db