def Music_Player equ $0c2e
def Call_000_08df equ $8df
def Play_Mus equ $903

SECTION "ROM Bank $000", ROM0[0]

db "GBS" ;header
db 1 ;version
db 25 ; songs
db 1 ; first song
dw $0070 ; load addr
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
    db 1, 2, 3, 4, 5, 6, 7, 8, 9, $10, $11, $12, $13, $14, $15, $16
    db $17, $18, $1B, $1C, $1D, $1E, $1F, $19, $1A