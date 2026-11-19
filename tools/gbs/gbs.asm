INCLUDE "include/constants.asm"
INCLUDE "include/ramSymbols.asm"
INCLUDE "include/hardware.asm"

SECTION "ROM Bank $000", ROM0[0]

db "GBS" ;header
db 1 ;version
db playlist_END-playlist ; songs
db 1 ; first song
dw $70 ; load addr
dw actual ; init addr
dw Music_Player ; play addr
dw $DFFF ; stack pointer
db $DC ; timer modulo
db 5 ; timer control

Name:
db "CHALVO 55 SUPER PUZZLE ACTION"
Name_END:

ds $30-Name_END
Author:
db "JAPAN SYSTEM SUPPLY"
Author_END:

ds $50-Author_END
Copyright:
db "1997"
Copyright_END:

ds $80-Copyright_END
actual:
    di
    ld hl, playlist
    add a, l
    ld l, a
    ld a, [hl]
    dec a
    push af
    call Call_000_08df
    pop af
    call Play_Mus
    ei
    ret
actual_END:

ds $100-actual_END
playlist:
    db $18 ;title
    db $1B ;intro1
    db $1D ;intro2
    db 1
    db 2
    db 3
    db 4
    db 5
    db 6
    db 7
    db 8
    db 9
    db $10
    db $15
    db $13
    db $11
    db $17
    db $14
    db $1C
    db $16
    db $1E

    if DEF(BAD) | DEF(DUPES)
    ;bordering on sound effect
    db $12
    db $1A
    db $1F

    if DEF(DUPES)
    ;boss duplicates
    db $a
    db $b
    db $c
    db $d
    db $e
    db $f
    endc
    endc
playlist_END:

ds $200-playlist_END
INCLUDE "tools/gbs/musicplayer.asm"
INCLUDE "tools/gbs/music.asm"