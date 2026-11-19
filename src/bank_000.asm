macro SWAP_BANK
    push hl
    ld hl, rIE
    res IEB_TIMER, [hl]
    ld [rROMB0], a
    ld [store_bank], a
    set IEB_TIMER, [hl]
    pop hl
endm

macro SWAP_AND_CALL
    ld a, BANK(\1)
    ld hl, \1
    call SwapAndCall
endm

;turn lcdc on
macro LCDC_ON
    ld de, rLCDC
    ld a, [de]
    or LCDCF_ON
    ld [de], a
endm

;neat macro!
;they abuse the tile queue to turn the screen off
;since the tile queue doesn't HAVE to write to just vram
;and the tile queue only gets ran when vblank starts
;making it guaranteed safe
;tricky tricky tricky..
macro LCDC_OFF_SAFE
    ld de, rLCDC
    ld a, [de]
    and ~LCDCF_ON
    call AddTileToQueue
endm

;bc is the current actor (addr)
;\1 is the struct entry
;\2 is the value to write
macro set_actor_value
    set_actor_value_bc \1, \2
endm
macro set_actor_value_bc
    ld a, \2
    ld hl, \1
    add hl, bc
    ld [hl], a
endm

macro set_actor_value_de
    ld a, \2
    ld hl, \1
    add hl, de
    ld [hl], a
endm

macro get_actor_value_bc
    ld hl, \1
    add hl, bc
    ld a, [hl]
endm

macro get_actor_value_de
    ld hl, \1
    add hl, de
    ld a, [hl]
endm

macro get_actor_value
    get_actor_value_bc \1
endm


SECTION "ROM Bank $000", ROM0[0]

INCLUDE "src/header.asm"

code_boot:
    ;wait for vblank
    call WaitStoreVBlank

    ;set stack pointer
    ld sp, $cfff

    call CopyOAMDMA

    call Wipe_SCRN0

    ;clear ram
    ld hl, _RAM
    ld bc, (_RAMBANK-_RAM)*2
    .clear:
    ;hl+ = 0
    xor a
    ld [hl+], a
    ;size--
    dec bc
    ;if size == 0, end
    ld a, c
    or b
    jr nz, .clear

    ;vram tile buffer pointers
    ;only need to copy hi because it ends in 0 anyways
    ld a, HIGH(unk_cc00)
    ld [unk_cbc0+1], a
    ld [unk_cbc2+1], a

    ;load bank 0 (just loads bank 1)
    ld a, 0
    SWAP_BANK

    ;fill screen 1 with $80?
    ld bc, _SRAM-_SCRN1
    ld hl, _SCRN1
    .fill:
    ld a, $80
    ld [hl+], a
    dec bc
    ld a, b
    or c
    jr nz, .fill

    ;set window position??? (Why)
    ld a, 50
    ldh [rWX], a
    ldh [rWY], a

    ;clear
    xor a
    ld [unk_ca0e], a
    ld [unk_ca0f], a

    ld a, $c0
    ld [unk_c802], a

    ;set palette
    ld a, %00011110
    ldh [rBGP], a
    ld [rBGP_store], a
    ldh [rOBP0], a
    ld [rOBP0_store], a
    ld a, %00000100
    ldh [rOBP1], a
    ld [rOBP1_store], a

    ;clear interrupt flag
    xor a
    ldh [rIF], a

    ;turn on vblank
    ld a, IEF_VBLANK
    ldh [rIE], a

    ;?
    ld a, 1
    ldh [unk_ffa3], a

    ;set lcdc
    ld a, LCDCF_ON | LCDCF_WIN9C00 | LCDCF_BLK01 | LCDCF_OBJON | LCDCF_BGON
    ldh [rLCDC], a

    ;switch banks??? but why
    ld bc, $2000
    ld hl, rROMB0
    ld a, $A
    ld [hl], a
    ld a, $1
    ld [hl], a

    ;init stuff
    call Call_000_08df

    ;yeah
    ei

;gameloop
gameLoop:
    ;music player
    call Music_Player

    ;if scenestate != 10, do pad check
    ld a, [sceneState]
    cp 10
    jr nz, .do_pad_check
    ;else, if procstate == 3, do pad check
    ld a, [procState]
    cp 3
    jr z, .do_pad_check
    ;else, if procstate == 9, do pad check
    cp 9
    jr z, .do_pad_check

    jr .skip_pad_check

    .do_pad_check:
    call CheckPad
    .skip_pad_check:

    ;scene init
    call do_scene_jmptbl

    ;these music player calls arent really needed
    call Music_Player

    SWAP_AND_CALL b3_root

    ;these music player calls arent really needed
    call Music_Player

    call DoTileAnims

    ld hl, unk_cb2c
    bit 5, [hl]
    jr nz, .no_halt

    ld a, [sceneState]
    cp 10
    jr nz, .set_ffa1

    ld a, [procState]
    cp 3
    jr nz, .set_ffa1

    ld hl, unk_ffa1
    bit 1, [hl]
    jr z, .wait

    jr .res_ffa1

    .set_ffa1:
    ld hl, unk_ffa1
    set 0, [hl]

    .wait:
    halt

    .loop:
    ;these music player calls arent really needed
    call Music_Player

    ld hl, unk_ffa1
    bit 1, [hl]
    jr z, .loop

    .res_ffa1:
    res 1, [hl]

    .no_halt:
    ld hl, unk_c81d
    inc [hl]
    jr gameLoop

vblank_i:
    ;disable interrupts
    di

    ;store
    push af
    push bc
    push de
    push hl

    ;if unk_cb2c.5, jump to normal game branch
    ld hl, unk_cb2c
    bit 5, [hl]
    jr nz, .act_like_normal_game

    ;if sceneState != Game_Jumptable, skip
    ld a, [sceneState]
    cp 10
    jr nz, .not_normal_game

    ;if procState != NormalGame, skip
    ld a, [procState]
    cp 3
    jr nz, .not_normal_game

    .act_like_normal_game:
    ld hl, unk_ffa1
    jr .normal

    .not_normal_game:
    ;if no vblank toggle, go straight to end
    ld hl, unk_ffa1
    bit 0, [hl]
    jr z, .end

    .normal:
    ;disable vblank toggle
    res 0, [hl]

    ;if unk_c802 == $c0, do DMA_OAM_2
    ld a, [unk_c802]
    cp $c0
    jr z, .do_OAM_2

    call DMA_OAM_1

    ;load screen x
    ld a, [unk_c805]
    ldh [rSCX], a

    ;load screen y
    ld a, [unk_c806]
    ldh [rSCY], a

    jr .after

    .do_OAM_2:
    call DMA_OAM_2

    ;load screen x
    ld a, [unk_c807]
    ldh [rSCX], a

    ;load screen y
    ld a, [unk_c808]
    ldh [rSCY], a

    .after:
    ;if unk_cbbf == 0, dont do queue
    ld a, [unk_cbbf]
    and a
    jr z, .dont_do_queue

    cp $25
    jr c, .jr_000_0291

    ld d, $24
    jr .jr_000_0292

    .jr_000_0291:
    ld d, a

    .jr_000_0292:
    ld e, d

    ;load vram tile queue into hl
    ld a, [unk_cbc0]
    ld l, a
    ld a, [unk_cbc0+1]
    ld h, a

    .do_queue:
    ;load address
    ld a, [hl+]
    ld c, a
    ld a, [hl+]
    ld b, a

    ;load tile to write
    ld a, [hl+]

    ;write at address
    ld [bc], a

    ;align 4
    inc hl

    res 1, h
    dec d
    jr nz, .do_queue

    ;cbbf -= e
    ld a, [unk_cbbf]
    sub e
    ld [unk_cbbf], a

    ;load vram tile queue into hl
    ld a, l
    ld [unk_cbc0], a
    ld a, h
    ld [unk_cbc0+1], a

    .dont_do_queue:
    ;clear ly compare
    xor a
    ldh [rLYC], a

    ;set up another vblank toggle
    ld hl, unk_ffa1
    set 1, [hl]

    .end:
    ;restore
    pop hl
    pop de
    pop bc
    pop af

    ;enable interrupts
    ei

    ;bye bye
    reti


;-----------------
;-----------------
;sets last_input and current_input appropriately
CheckPad:
    ;read p15 (a, b, select, start)
    ld a, P1F_GET_DPAD
    ldh [rP1], a
    ;?
    ldh a, [rP1]
    ldh a, [rP1]
    ;invert
    cpl
    ;get lower half
    and %00001111
    ;shift
    swap a
    ld b, a

    ;read p14 (up, down, left, right)
    ld a, P1F_GET_BTN
    ldh [rP1], a
    ;?
    ldh a, [rP1]
    ldh a, [rP1]
    ldh a, [rP1]
    ldh a, [rP1]
    ldh a, [rP1]
    ldh a, [rP1]
    ;invert
    cpl
    ;get lower half
    and %00001111
    ;combine with buttons
    or b
    ;store to c
    ld c, a

    ldh a, [INPUT_HOLD]
    ;check against current
    xor c
    and c
    ldh [INPUT_PRESS], a
    ;set previous to current
    ld a, c
    ldh [INPUT_HOLD], a

    ;reset
    ld a, P1F_GET_NONE
    ldh [rP1], a
    ret


CopyOAMDMA:
    ;insert oam subroutine
    ld c, LOW(DMA_OAM_1)
    ld b, dma_sub_end-dma_sub_start
    ld hl, dma_sub_start

    .fill:
    ld a, [hl+]
    ldh [c], a
    inc c
    dec b
    jr nz, .fill

    ;insert other? subroutine
    ld c, LOW(DMA_OAM_2)
    ld b, dma_sub_end2-dma_sub_start2
    ld hl, dma_sub_start2

    .fill2:
    ld a, [hl+]
    ldh [c], a
    inc c
    dec b
    jr nz, .fill2

    ret

dma_sub_start:
    ld a, HIGH(SHADOW_OAM)
    ldh [rDMA], a

    ld a, 40 ; delay = 160 cycles
    .delay:
    dec a
    jr nz, .delay

    ret
dma_sub_end:


dma_sub_start2:
    ld a, HIGH(SHADOW_OAM2)
    ldh [rDMA], a

    ld a, 40 ; delay = 160 cycles
    .delay:
    dec a
    jr nz, .delay

    ret
dma_sub_end2:

unk_routine2:
    ldh a, [unk_ff9d]
    sub $10
    srl a
    srl a
    srl a
    ld de, 0
    ld e, a

    ;hl += de * b
    ld hl, _SCRN0
    ld b, $20
    .mult:
    add hl, de
    dec b
    jr nz, .mult

    ldh a, [unk_ff9e]
    sub 8
    srl a
    srl a
    srl a
    ld de, 0
    ld e, a
    add hl, de
    ld a, h
    ldh [unk_ff9f], a
    ld a, l
    ldh [unk_ffa0], a
    ret


    ldh a, [unk_ff9f]
    ld d, a
    ldh a, [unk_ffa0]
    ld e, a
    ld b, $04

jr_000_0359:
    rr d
    rr e
    dec b
    jr nz, jr_000_0359

    ld a, e
    sub $84
    and $fe
    rlca
    rlca
    add $08
    ldh [unk_ff9d], a
    ldh a, [unk_ffa0]
    and $1f
    rla
    rla
    rla
    add $08
    ldh [unk_ff9e], a
    ret

;last_stack = default
;a = jump_index
do_jumptable_rst:
    ;a *= 2
    add a
    ;get called_pointer to hl
    pop hl
    ;a -> de
    ld e, a
    ld d, 0
    ;get pointer to entry
    add hl, de
    ;replace de with new, actual pointer
    ;ld e, [hl+]
    ld e, [hl]
    inc hl
    ld d, [hl]
    ;de -> hl
    ld h, d
    ld l, e
    ;jump to calculated address
    jp hl

WaitStoreVBlank:
    ;get ie
    ldh a, [rIE]
    ldh [rIEStore], a

    ;res vblank
    res IEB_VBLANK, a

    ;fallthrough
WaitVBlank:
    ldh a, [rLY]
    cp 145
    jr nz, WaitVBlank

    ;turn lcdcf off
    ldh a, [rLCDC]
    and ~LCDCF_ON
    ldh [rLCDC], a

    ;restore ie
    ldh a, [rIEStore]
    ldh [rIE], a

    ret


jr_000_039a:
    ld a, $00
    ld [hl+], a
    dec bc
    ld a, c
    or b
    jr nz, jr_000_039a

    ret


Wipe_SCRN0:
    ;clear vram scrn0
    ld hl, _SCRN1-1
    ld bc, _SCRN1-_SCRN0

    .fill:
    ld a, $ff
    ld [hl-], a
    dec bc
    ld a, b
    or c
    jr nz, .fill

    ret

;hl == source
;de == destination
;bc == size
copy:
    ld a, [hl+]
    ld [de], a
    inc de
    dec bc
    ld a, b
    or c
    jr nz, copy

    ret


jr_000_03bb:
    inc de
    ld h, a
    ld a, [de]
    ld l, a
    inc de
    ld a, [de]
    inc de
    call Call_000_03cb
    ld a, [de]
    cp $00
    jr nz, jr_000_03bb

    ret


Call_000_03cb:
    push af
    and $3f
    ld b, a
    pop af
    rlca
    rlca
    and $03
    jr z, jr_000_03de

    dec a
    jr z, jr_000_03e5

    dec a
    jr z, jr_000_03ec

    jr jr_000_03f9

jr_000_03de:
    ld a, [de]
    ld [hl+], a
    inc de
    dec b
    jr nz, jr_000_03de

    ret


jr_000_03e5:
    ld a, [de]
    inc de

jr_000_03e7:
    ld [hl+], a
    dec b
    jr nz, jr_000_03e7

    ret


jr_000_03ec:
    ld a, [de]
    ld [hl], a
    inc de
    ld a, b
    ld bc, $0020
    add hl, bc
    ld b, a
    dec b
    jr nz, jr_000_03ec

    ret


jr_000_03f9:
    ld a, [de]
    ld [hl], a
    ld a, b
    ld bc, $0020
    add hl, bc
    ld b, a
    dec b
    jr nz, jr_000_03f9

    inc de
    ret


ChangeRoom:
    push bc
    push de
    push hl
    ld b, a
    ld a, [store_bank]
    push af
    ld a, [unk_ca02]

    SWAP_BANK

    ld a, [currentPassword]
    ld l, a
    ld h, 0
    ld a, $08
    call Call_000_04a5

    ld a, [unk_ca00]
    ld e, a
    ld a, [unk_ca00+1]
    ld d, a

    push de
    add hl, de
    xor a
    cp b
    jr z, jr_000_0445

jr_000_0439:
    dec b
    jr z, jr_000_043f

    inc hl
    jr jr_000_0439

jr_000_043f:
    ;set current room to the one found in the exits
    ld a, [hl]
    ld [currentPassword], a
    jr jr_000_045d

jr_000_0445:
    ld bc, $0004
    add hl, bc
    ld a, [hl+]
    ld [currentPassword], a
    ld b, a
    ld a, [hl+]
    swap a
    ld [cursorIndex], a
    ld a, [hl]
    swap a
    ld [passwordLetter], a
    ld a, b
    jr jr_000_045d

jr_000_045d:
    push af
    ld hl, $0100
    call Call_000_04a5
    ld de, $4000
    add hl, de

    ld a, l
    ld [roomPointer], a
    ld a, h
    ld [roomPointer+1], a

    pop af
    ld hl, $0008
    call Call_000_04a5
    pop de
    add hl, de
    ld de, $0007
    add hl, de
    ld d, [hl]
    pop af

    SWAP_BANK

    ld a, d
    pop hl
    pop de
    pop bc
    ret


Call_000_0493:
    push af
    ld [currentPassword], a

    ld a, l
    ld [unk_ca00], a
    ld a, h
    ld [unk_ca00+1], a

    ld a, d
    ld [unk_ca02], a
    pop af
    ret

;hl == width
Call_000_04a5:
    ;store
    push bc
    push de
    push af

    ;de <- width
    push hl
    pop de

    ;hl = 0
    ld hl, 0
    ld b, 8

    .loop:
    ;hl *= 2
    add hl, hl
    ;a *= 2
    add a
    ;if no carry happens, jump
    jr nc, .no_carry
    ;else,

    ;hl += width
    add hl, de

    .no_carry:
    dec b
    jr nz, .loop

    ;restore
    pop af
    pop de
    pop bc

    ret


    push bc
    push af
    ld a, $10
    ld c, e
    ld b, d
    push hl
    pop de
    ld hl, 0

jr_000_04c6:
    sla e
    rl d
    rl l
    rl h
    push de
    ld d, a
    ld a, l
    sbc c
    ld h, a
    ld a, h
    sbc b
    ld l, a
    ld a, d
    pop de
    inc e
    jr nc, jr_000_04dd

    dec e
    add hl, bc

jr_000_04dd:
    dec a
    jr nz, jr_000_04c6

    push hl
    push de
    pop hl
    pop de
    pop af
    pop bc
    ret


DoTileAnims:
    ;store all regs
    push af
    push bc
    push de
    push hl

    ;if unk_c9fe, do tile anims
    ;else, leave
    ld a, [unk_c9fe]
    or a
    jp z, .exit

    ld hl, tile_anims
    ld c, 8

    .Jump_000_04f7:
    push bc

    ;a = tile_anims[c][0]
    ld a, [hl+]
    ;if a.2, jump
    bit 2, a
    jp nz, .is_bit_2
    ;if a.0, jump
    bit 0, a
    jp nz, .is_bit_0

    ld de, $001f
    add hl, de

.Jump_000_0507:
    pop bc
    dec c
    jp nz, .Jump_000_04f7

.exit:
    pop hl
    pop de
    pop bc
    pop af
    ret


.is_bit_0:
    bit 7, a
    jp nz, Jump_000_0635

    push hl
    ld a, [hl+]
    ld e, a
    ld a, [hl+]
    ld d, a
    ld bc, $0005

.Jump_000_051e:
    ld a, [hl+]
    cp b
    jp nz, .Jump_000_0532

    dec c
    jp nz, .Jump_000_051e

    pop hl
    dec hl
    xor a
    ld [hl], a
    ld de, $0020
    add hl, de
    jp .Jump_000_0507


.Jump_000_0532:
    ;push timer index
    push bc

    ;timer--
    dec hl
    dec a
    ld [hl], a

    ;if timer != 0, jump
    jp nz, .Jump_000_054e

    pop bc
    ld hl, $058d
    add hl, bc
    ld a, [hl]
    pop hl
    push hl
    ld c, a
    add hl, bc
    call Call_000_0570
    pop hl
    ld de, $001f
    add hl, de
    jp .Jump_000_0507


.Jump_000_054e:
    ;restore
    pop bc
    pop hl

    ;go to next tile anim
    ld de, $001f
    add hl, de

    jp .Jump_000_0507


.is_bit_2:
    push hl
    ld a, [hl+]
    ld e, a
    ld a, [hl+]
    ld d, a
    ld bc, $0005
    add hl, bc
    call Call_000_0570
    pop hl
    dec hl
    ld a, [hl]
    and $83
    ld [hl], a
    ld bc, $0020
    add hl, bc
    jp .Jump_000_0507


Call_000_0570:
    ld a, [hl+]
    call AddTileToQueue
    inc de
    ld a, [hl+]
    call AddTileToQueue
    ld bc, $001f
    push hl
    push de
    pop hl
    add hl, bc
    push hl
    pop de
    pop hl
    ld a, [hl+]
    call AddTileToQueue
    inc de
    ld a, [hl+]
    call AddTileToQueue
    ret


    nop
    dec de
    rla
    inc de
    rrca
    dec bc

Call_000_0593:
    push bc
    push de
    push hl
    push af
    push hl
    push de
    ld hl, tile_anims
    ld de, $0020
    ld b, 8
    ld c, $00

jr_000_05a3:
    ld a, [hl]
    or a
    jr z, jr_000_05b3

    add hl, de
    inc c
    dec b
    jr nz, jr_000_05a3

    pop de
    pop hl
    pop af
    ld a, $ff
    jr jr_000_0615

jr_000_05b3:
    ld a, c
    ld [unk_c990], a
    push hl
    pop bc
    pop de
    ld a, e
    ld [passwordStore], a
    ld a, d
    ld [unk_c98f], a
    pop hl
    pop af
    ld e, a
    ld a, [store_bank]
    push af
    ld a, e
    push af
    and $7f

    SWAP_BANK

    push bc
    ld e, $20

jr_000_05df:
    ld a, [hl+]
    ld [bc], a
    inc bc
    dec e
    jr nz, jr_000_05df

    pop hl
    push hl
    inc hl
    ld a, [passwordStore]
    ld [hl+], a
    ld a, [unk_c98f]
    ld [hl+], a
    pop hl
    pop af
    bit 7, a
    jp z, Jump_000_05fc

    ld a, $85
    jp Jump_000_05fe


Jump_000_05fc:
    ld a, $05

Jump_000_05fe:
    ld [hl], a
    ld [unk_c9fe], a
    pop af

    SWAP_BANK

    ld a, [unk_c990]

jr_000_0615:
    pop hl
    pop de
    pop bc
    ret


Clear_tile_anims:
    ld hl, tile_anims
    ld de, $0100

    .erase:
    xor a
    ld [hl+], a
    dec de
    ld a, d
    or e
    jr nz, .erase

    xor a
    ld [unk_c9fe], a

    ret

    push af

jr_000_062c:
    nop
    ldh a, [rSTAT]
    cp $03
    jr z, jr_000_062c

    pop af
    ret


Jump_000_0635:
    push hl

    ;de = tile_anims[c][1:2]
    ;get vram pointer
    ld a, [hl+]
    ld e, a
    ld a, [hl+]
    ld d, a

    ld bc, (0 << 8) | 5

    .check_all_timers:
    ;get timer[c]
    ld a, [hl+]
    ;if timer != 0, jump
    cp b ;cp 0
    jp nz, DoTileAnims.Jump_000_0532

    ;if --c != 1, loop
    dec c
    ld a, c
    cp 1
    jp nz, .check_all_timers

    pop hl
    dec hl
    push hl
    push hl
    pop de
    ld bc, $001c
    add hl, bc
    inc de
    inc de
    inc de
    ld a, [hl+]
    ld [de], a
    inc de
    ld a, [hl+]
    ld [de], a
    inc de
    ld a, [hl+]
    ld [de], a
    inc de
    ld a, [hl+]
    ld [de], a
    inc de
    pop hl
    ld de, $0020
    add hl, de
    jp DoTileAnims.Jump_000_0507


    push af
    push de
    push hl
    ld hl, $0020
    call Call_000_04a5
    ld de, tile_anims
    add hl, de
    ld a, [hl]
    or $02
    ld [hl], a
    pop hl
    pop de
    pop af
    ret


    push af
    push de
    push hl
    ld hl, $0020
    call Call_000_04a5
    ld de, tile_anims
    add hl, de
    ld a, [hl]
    and $fd
    ld [hl], a
    pop hl
    pop de
    pop af
    ret


Call_000_0693:
    push af
    push de
    push hl
    ld hl, $0020
    call Call_000_04a5
    ld de, tile_anims
    add hl, de
    xor a
    ld [hl], a
    pop hl
    pop de
    pop af
    ret


    push de
    push hl
    ld hl, $0020
    call Call_000_04a5
    ld de, tile_anims
    add hl, de
    ld a, [hl]
    pop hl
    pop de
    ret

tile_anim_data:
    .bumper:
    db $00,$00,$00
    db $03,$03,$03,$03
    db $03
    db $7A,$7B,$1F,$3F
    db $7E,$7F,$9E,$9F
    db $7A,$7B,$1F,$3F
    db $7E,$7F,$9E,$9F
    db $7A,$7B,$1F,$3F
    db $7E,$7F,$9E,$9F

    .spring:
    db $00,$00,$00
    db $05,$00,$00,$00
    db $00
    db $72,$73,$92,$93
    db $70,$71,$90,$91
    db $FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF

    .black_hole:
    db $00,$00,$00
    db $08,$08,$08,$08
    db $00
    db $76,$77,$78,$79
    db $7C,$7D,$9C,$9D
    db $76,$77,$78,$79
    db $7C,$7D,$9C,$9D
    db $76,$77,$78,$79
    db $08,$08,$08,$08

    .diamond:
    db $00,$00,$00
    db $14,$04,$08,$04
    db $00
    db $09,$0A,$0B,$0C ;frames
    db $6E,$6F,$8E,$8F
    db $09,$0A,$0B,$0C
    db $6E,$6F,$8E,$8F
    db $09,$0A,$0B,$0C
    db $14,$04,$08,$04

    .glass_hit:
    db $00,$00,$00
    db $05,$02,$04,$00
    db $00
    db $E0,$E1,$E2,$FF
    db $B6,$B7,$D6,$D7
    db $FF,$FF,$FF,$5F
    db $FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF

;hl == source
;de == destination
;assumed that the input tiles are for an 20x18
Draw_EntireScreenTiles:
    ;store
    push af
    push bc
    push de
    push hl

    ;skip the size defs
    inc hl
    inc hl

    ;load screen height
    ld b, SCRN_Y_B

    .newline:
    ;load screen width
    ld c, SCRN_X_B

    .copy:
    ld a, [hl+]
    ld [de], a
    inc de
    dec c
    jr nz, .copy

    push hl
    ;de += $C
    ;move current tile back to screen left after going out of (camera) bounds
    ld hl, SCRN_VX_B-SCRN_X_B
    add hl, de
    push hl
    pop de
    ;
    pop hl

    dec b
    jr nz, .newline

    ;restore
    pop hl
    pop de
    pop bc
    pop af

    ret

;hl == tiles
;de == vram
;NOTE: the ONLY place this is called is for the world map. this leads to overdraw on
;the window layer, meaning garbage data. woohoo!
Draw_32x32:
    ;store all registers
    push af
    push bc
    push de
    push hl

    ;ignore width and height?????? why????
    inc hl
    inc hl
    ld b, 32

    .height_loop:
    ld c, 32

    .width_loop:
    ld a, [hl+]
    ld [de], a
    inc de
    dec c
    jr nz, .width_loop

    dec b
    jr nz, .height_loop

    ;restore
    pop hl
    pop de
    pop bc
    pop af

    ret


Call_000_078e:
    push af
    push bc
    push de
    push hl

    call Call_000_087e

    ld a, [hl+]
    ld [passwordStore], a

    ld a, [hl+]
    ld b, a

    .Jump_000_079b:
    ld a, [passwordStore]
    ld c, a

    .Jump_000_079f:
    ld a, [hl+]
    call AddTileToQueue
    inc de
    dec c
    jp nz, .Jump_000_079f

    push hl
    ld a, [passwordStore]
    ld l, a
    ld a, $20
    sub l
    ld l, a
    ld h, $00
    add hl, de
    push hl
    pop de
    pop hl
    dec b
    jp nz, .Jump_000_079b

    pop hl
    pop de
    pop bc
    pop af
    ret

Jump_000_07c0:
    push af
    push bc
    push de
    push hl
    call AlignIn_SCRN1
    ld a, [hl+]
    ld [passwordStore], a
    ld a, [hl+]
    ld b, a

Jump_000_07cd:
    ld a, [passwordStore]
    ld c, a

Jump_000_07d1:
    ld a, [hl+]
    ld [de], a
    inc de
    dec c
    jp nz, Jump_000_07d1

    push hl
    ld a, [passwordStore]
    ld l, a
    ld a, $20
    sub l
    ld l, a
    ld h, $00
    add hl, de
    push hl
    pop de
    pop hl
    dec b
    jp nz, Jump_000_07cd

    pop hl
    pop de
    pop bc
    pop af
    ret


Call_000_07f0:
    push af
    push bc
    push de
    push hl
    call Call_000_0896
    ld a, [hl+]
    ld [passwordStore], a
    ld a, [hl+]
    ld b, a

Jump_000_07fd:
    ld a, [passwordStore]
    ld c, a

Jump_000_0801:
    ld a, [hl+]
    call AddTileToQueue
    inc de
    dec c
    jp nz, Jump_000_0801

    push hl
    ld a, [passwordStore]
    ld l, a
    ld a, $20
    sub l
    ld l, a
    ld h, $00
    add hl, de
    push hl
    pop de
    pop hl
    dec b
    jp nz, Jump_000_07fd

    pop hl
    pop de
    pop bc
    pop af
    ret

;de == x,y
;hl == tiles
Draw_Thing:
    ;store all registers
    push af
    push bc
    push de
    push hl

    ;unk_ff9d <- x,y
    ld a, d
    ldh [unk_ff9e], a
    ld a, e
    ldh [unk_ff9d], a

    ;do some math
    push de
    push hl
    call AlignIn_SCRN1
    pop hl
    pop de

    ;de <- unk_ff9f
    ldh a, [unk_ff9f]
    ld d, a
    ldh a, [unk_ffa0]
    ld e, a

    ;passwordStore <- width
    ld a, [hl+]
    ld [passwordStore], a
    ;b <- height
    ld a, [hl+]
    ld b, a

    .height_loop:
    ;load width to c
    ld a, [passwordStore]
    ld c, a

    .width_loop:
    ;standard copy
    ld a, [hl+]
    ld [de], a
    inc de
    dec c
    jp nz, .width_loop

    ;store
    push hl

    ;hl <- $20 - stored width
    ;move address down. basically
    ld a, [passwordStore]
    ld l, a
    ld a, $20
    sub l
    ld l, a
    ld h, 0

    ;de += hl
    add hl, de
    push hl
    pop de

    ;restore
    pop hl

    dec b
    jp nz, .height_loop

    ;restore all registers
    pop hl
    pop de
    pop bc
    pop af

    ret

;move after _SCRN1????
AlignIn_SCRN1:
    ;get stored y
    ldh a, [unk_ff9d]
    ld hl, _SCRN1
    ld de, $20
    ;if stored y == 0, skip
    and a
    jp z, .skip

    .multiply:
    add hl, de
    dec a
    jp nz, .multiply

    .skip:
    ;hl += y
    ldh a, [unk_ff9e]
    ld e, a
    add hl, de

    ;unk_ff9f <- hl
    ld a, h
    ldh [unk_ff9f], a
    ld a, l
    ldh [unk_ffa0], a

    ret

Call_000_087e:
    push af
    push bc
    push hl

    ld a, e
    ld hl, $0020
    call Call_000_04a5

    ld c, d
    ld b, $00
    add hl, bc

    ;add scrn0
    ld bc, _SCRN0
    add hl, bc

    ;hl to de
    push hl
    pop de

    pop hl
    pop bc
    pop af
    ret


Call_000_0896:
    push af
    push bc
    push hl

    ld a, e
    ld hl, $0020
    call Call_000_04a5

    ld c, d
    ld b, $00
    add hl, bc

    ;add scrn1
    ld bc, _SCRN1
    add hl, bc

    push hl
    pop de

    pop hl
    pop bc
    pop af
    ret


;swap, execute thing at bank and then reload bank
SwapAndCall:
    ;store
    push af
    push de
    push hl

    ;store a in d
    ld d, a

    ;push c9ff
    ld a, [store_bank]
    push af

    ;restore a from d
    ld a, d
    SWAP_BANK

    ;push $8cb
    ld de, .swap_and_call_back
    push de

    ;jump (the magic)
    ;while not TECHNICALLY a call... it still functions as so.
    jp hl

    .swap_and_call_back:
    ;restore c9ff
    pop af
    SWAP_BANK

    ;restore
    pop hl
    pop de
    pop af

    ;like nothing happened :)
    ret

;audio init??
Call_000_08df:
    ;turn all sound on
    ld a, AUDENA_ON
    ldh [rAUDENA], a

    ;clear panning
    xor a
    ldh [rAUDTERM], a

    ;clear vol control
    xor a ;why
    ldh [rAUDVOL], a

    ;init audio stuff
    call AudioClear

    ;init ram stuff
    call InstrumentInit

    ;set timer
    ld a, 0
    ld hl, rTMA
    ld [hl], a
    ld a, 0
    ld hl, rTAC
    ld [hl], a
    set TACB_START, [hl]

    ld hl, rIE
    set IEB_TIMER, [hl]

    ret

;a == mus index
Play_Mus:
    push hl
    push de

    push af
    call AudioClear
    pop af

    ;start offset
    ld h, 0
    ld l, a

    ;hl *= 9
    ld d, h
    ld e, l
    add hl, hl
    add hl, hl
    add hl, hl
    add hl, de

    ;get music offset
    ld de, music_list
    add hl, de

    ;bank
    ld a, [hl+]
    ld [mus_bank], a

    ;segment1
    ld a, [hl+]
    ld [mus_seg1], a
    ld a, [hl+]
    ld [mus_seg1+1], a

    ;segment2
    ld a, [hl+]
    ld [mus_seg2], a
    ld a, [hl+]
    ld [mus_seg2+1], a

    ;segment3
    ld a, [hl+]
    ld [mus_seg3], a
    ld a, [hl+]
    ld [mus_seg3+1], a

    ;segment4
    ld a, [hl+]
    ld [mus_seg4], a
    ld a, [hl+]
    ld [mus_seg4+1], a

    call InstrumentInit

    ;set panning to all
    ld a, AUDTERM_4_LEFT  | AUDTERM_3_LEFT  | AUDTERM_2_LEFT  | AUDTERM_1_LEFT | \
          AUDTERM_4_RIGHT | AUDTERM_3_RIGHT | AUDTERM_2_RIGHT | AUDTERM_1_RIGHT
    ldh [rAUDTERM], a

    ;on/off and output level max
    ld a, ~(AUDVOL_VIN_LEFT | AUDVOL_VIN_RIGHT)
    ldh [rAUDVOL], a

    ld a, $0f
    ld [unk_cb2e], a

    pop de
    pop hl

    ret


MACRO music_entry
    db BANK(\1)
    dw \1.segment1
    dw \1.segment2
    dw \1.segment3
    dw \1.segment4
ENDM

music_list:
    music_entry MUSIC_stage1 ;0
    music_entry MUSIC_stage2 ;1
    music_entry MUSIC_stage3 ;2
    music_entry MUSIC_stage4 ;3
    music_entry MUSIC_stage5 ;4
    music_entry MUSIC_stage6 ;5
    music_entry MUSIC_stage7 ;6
    music_entry MUSIC_stage8 ;7
    music_entry MUSIC_boss ;8
    music_entry MUSIC_boss ;9
    music_entry MUSIC_boss ;$A
    music_entry MUSIC_boss ;$B
    music_entry MUSIC_boss ;$C
    music_entry MUSIC_boss ;$D
    music_entry MUSIC_boss ;$E
    music_entry MUSIC_finalBoss ;$F
    music_entry MUSIC_die ;$10
    music_entry MUSIC_invincibility ;$11
    music_entry MUSIC_stageClear ;$12
    music_entry MUSIC_password ;$13
    music_entry MUSIC_ending ;$14
    music_entry MUSIC_unk1 ;$15
    music_entry MUSIC_gameOver ;$16
    music_entry MUSIC_title ;$17
    music_entry MUSIC_stageStart ;$18
    music_entry MUSIC_continue ;$19
    music_entry MUSIC_intro1 ;$1A
    music_entry MUSIC_specialStage ;$1B
    music_entry MUSIC_intro2 ;$1C
    music_entry MUSIC_unk2 ;$1D
    music_entry MUSIC_worldMap ;$1E

;finish fade??
Call_000_0a65:
    ;unk_cb2e &= %11110000
    ;unk_cb2e |= %01000000
    ;this resets bits 0-3 and enables bit 6
    ld a, [unk_cb2e]
    and %11110000
    set 6, a
    ld [unk_cb2e], a

    ;reset these
    xor a
    ldh [rAUD1ENV], a
    ldh [rAUD2ENV], a
    ldh [rAUD3LEVEL], a
    ldh [rAUD4ENV], a

    ;bye bye
    ret


Call_000_0a79:
    ld a, [unk_cb2e]
    or $0f
    res 6, a
    ld [unk_cb2e], a
    ret


Init_Mus_Fade:
    ;set mus fade speed
    ld [unk_cb2f], a
    ;reset mus fade timei
    xor a
    ld [unk_cb30], a
    ret

;audio stuff
;AudioClear?
AudioClear:
    ;clear $cb2e
    xor a
    ld [unk_cb2e], a

    ;envelope = range of increase
    ;init volume = 0
    ;env = up
    ;slope = 0
    ld a, %00001000
    ldh [rAUD1ENV], a
    ldh [rAUD2ENV], a
    ldh [rAUD4ENV], a

    ;(re)start sound
    ld a, %10000000
    ldh [rAUD1HIGH], a
    ldh [rAUD2HIGH], a
    ldh [rAUD4GO], a
    ldh [rAUD3ENA], a

    ;mute
    xor a
    ldh [rAUD3LEVEL], a

    ret

;a == inst type????
;hl == mus code
;(assumedly) inst_type 1 == pulse 1
;(assumedly) inst_type 2 == pulse 2
;(assumedly) inst_type 3 == wave
;(assumedly) inst_type 4 == dpcm
Play_SFX:
    ;if instrument type == dpcm, skip
    cp 4
    jr z, .inst_is_4

    ld a, h
    ld [sfx1_musdata_pointer+1], a
    ld a, l
    ld [sfx1_musdata_pointer], a

    ld a, 1
    ld [unk_cb93], a
    ld [unk_cb94], a

    ld hl, unk_cb2e
    set 4, [hl]

    jr .end

    .inst_is_4:
    ld a, h
    ld [sfx2_musdata_pointer+1], a
    ld a, l
    ld [sfx2_musdata_pointer], a

    ld a, 1
    ld [unk_cbac], a
    ld [unk_cbad], a

    ld hl, unk_cb2e
    set 5, [hl]

    .end:
    ret


;init music?????
InstrumentInit:
    ;seg1
    ld a, $01
    ld [unk_cb34], a
    ld [unk_cb35], a

    ld a, $0f
    ld [mus_seg1_initvol_env], a

    ld a, $11
    ld [unk_cb45], a

    xor a
    ld [unk_cb42], a
    ld [mus_seg1_slope_env], a
    ld [unk_cb39], a
    ld [unk_cb3b], a
    ld [unk_cb3d], a
    ld [unk_cb3e], a
    ld [unk_cb44], a
    ld [unk_cb46], a
    ld [unk_cb47], a
    ld [unk_cb48], a
    ld [unk_cb49], a
    ld [unk_cb4a], a

    ;seg2
    ld a, $01
    ld [unk_cb4d], a
    ld [unk_cb4e], a

    ld a, $0f
    ld [unk_cb5a], a

    ld a, $22
    ld [unk_cb5e], a

    xor a
    ld [unk_cb5b], a
    ld [unk_cb5c], a
    ld [unk_cb52], a
    ld [unk_cb54], a
    ld [unk_cb56], a
    ld [unk_cb57], a
    ld [unk_cb5d], a
    ld [unk_cb5f], a
    ld [unk_cb60], a
    ld [unk_cb61], a
    ld [unk_cb62], a

    ;seg3
    ld a, $01
    ld [unk_cb65], a
    ld [unk_cb66], a

    ld a, $20
    ld [unk_cb72], a

    ld a, $44
    ld [unk_cb75], a

    xor a
    ld [unk_cb73], a
    ld [unk_cb6a], a
    ld [unk_cb6c], a
    ld [unk_cb6e], a
    ld [unk_cb6f], a
    ld [unk_cb74], a
    ld [unk_cb76], a
    ld [unk_cb77], a
    ld [unk_cb78], a

    ;seg4
    ld a, $01
    ld [unk_cb7b], a
    ld [unk_cb7c], a

    ld a, $0f
    ld [unk_cb88], a

    ld a, $88
    ld [unk_cb8c], a

    xor a
    ld [unk_cb89], a
    ld [unk_cb8a], a
    ld [unk_cb80], a
    ld [unk_cb82], a
    ld [unk_cb84], a
    ld [unk_cb85], a
    ld [unk_cb8b], a
    ld [unk_cb8d], a
    ld [unk_cb8e], a
    ld [unk_cb8f], a
    ld [unk_cb90], a

    ;sfx1??? (pitch)
    ld a, $01
    ld [unk_cb93], a
    ld [unk_cb94], a

    ld a, $0f
    ld [unk_cba0], a

    ld a, $11
    ld [unk_cba4], a

    xor a
    ld [unk_cba1], a
    ld [unk_cba2], a
    ld [unk_cb98], a
    ld [unk_cb9a], a
    ld [unk_cb9c], a
    ld [unk_cb9d], a
    ld [unk_cba3], a
    ld [unk_cba5], a
    ld [unk_cba6], a
    ld [unk_cba7], a
    ld [unk_cba8], a
    ld [unk_cba9], a

    ;sfx2??? (percussion)
    ld a, $01
    ld [unk_cbac], a
    ld [unk_cbad], a

    ld a, $0f
    ld [unk_cbb9], a

    ld a, $88
    ld [unk_cbbd], a

    xor a
    ld [unk_cbba], a
    ld [unk_cbbb], a
    ld [unk_cbb1], a
    ld [unk_cbb3], a
    ld [unk_cbb5], a
    ld [unk_cbb6], a
    ld [unk_cbbc], a
    ld [unk_cbbe], a
    ld [unk_cb2e], a
    ld [unk_cb2f], a
    ld [unk_cb31], a

    ret


timer_i:
    push af
    push de
    push hl
    ldh a, [rIE]
    bit IEB_STAT, a
    jr nz, jr_000_0c27

    ldh a, [rLY]
    cp 112
    jr c, Music_Player.jr_000_0c43

    ld hl, unk_cb2e
    bit 6, [hl]
    jp nz, Mus_EndFromTimer_I

jr_000_0c27:
    ld hl, unk_cb31
    inc [hl]
    jp Mus_EndFromTimer_I

;mus loop???
Music_Player:
    ;if !unk_cb31, leave
    ld a, [unk_cb31]
    and a
    ret z

    ;unk_cb31--
    ld hl, unk_cb31
    dec [hl]

    ;disable timer
    ld hl, rIE
    res IEB_TIMER, [hl]

    ;set unk_cb2e.7
    ;queue timer re-enable???
    ld hl, unk_cb2e
    set 7, [hl]

    jr .jr_000_0c43 ;why

    .jr_000_0c43:
    ;store bank to stack
    ld a, [store_bank]
    push af

    ;switch bank to mus_bank
    ld a, [mus_bank]
    ld [rROMB0], a
    ld [store_bank], a

    ;if unk_cb2f == 0, jump
    ld a, [unk_cb2f]
    and a
    jr z, Music_Pulse1Proc

    ;if unk_cb2e.6, jump
    ld hl, unk_cb2e
    bit 6, [hl]
    jr nz, Music_Pulse1Proc

    ;store unk_cb2f in d
    ld d, a

    ;unk_cb30++
    ld a, [unk_cb30]
    inc a
    ld [unk_cb30], a

    ;if unk_cb30 != unk_cb2f, jump
    cp d
    jr nz, Music_Pulse1Proc

    ;unk_cb30 = 0
    xor a
    ld [unk_cb30], a

    ;if rAUDVOL == 0, jump
    ldh a, [rAUDVOL]
    and a
    jr z, .reset_fade
    ;else, fade??? idk what this does lol
    ;as far as i can tell it just lowers each output level
    ;so FUNCTIONALLY it should just be an audio fade

    ;store rAUDVOL in d
    ld d, a

    ;get left speaker output level - $10, store in e
    ;this is effectively an
    ;a = (a >> 1) & %11110000
    and %01110000
    sub %00010000
    ld e, a

    ;get rAUDVOL again
    ld a, d

    ;get right speaker output level - $1, or with e
    ;this is effectively an
    ;a = (a >> 1) & %11110000
    and %00000111
    sub %00000001
    or e

    ;store again
    ldh [rAUDVOL], a

    ;skip
    jr Music_Pulse1Proc

    ;if rAUDVOL is 0
    .reset_fade:
    ;by this point, there is no more to fade

    ;unk_cb2f = 0
    xor a
    ld [unk_cb2f], a

    ;finish fade??
    call Call_000_0a65

Music_Pulse1Proc:
    ;if !unk_cb2e.0, jump
    ld hl, unk_cb2e
    bit 0, [hl]
    jp z, Music_Pulse2Proc

    ;unk_cb44.1 = 0
    ld a, [unk_cb44]
    res 1, a
    ld [unk_cb44], a

    ;unk_cb35--
    ld hl, unk_cb35
    dec [hl]
    ;if unk_cb35 != 0, jump
    jr nz, .dont_reset_envelope1
    ;else,

    ;if unk_cb2e.4, jump
    ld hl, unk_cb2e
    bit 4, [hl]
    jr nz, .dont_reset_envelope1
    ;else,

    ;reset rAUD1ENV
    xor a
    ldh [rAUD1ENV], a

    .dont_reset_envelope1:

    ;unk_cb34--
    ld hl, unk_cb34
    dec [hl]
    ;if unk_cb34 != 0, jump
    jp nz, Jump_000_0e97
    ;else,

    ;get pointer at mus_seg1 to hl
    ;start music???
    ld a, [mus_seg1+1]
    ld h, a
    ld a, [mus_seg1]
    ld l, a

    ;needs hl
    pulse1_get_music_bytes:

    ;if [hl] > $7f, jump
    ld a, [hl+]
    bit 7, a
    jp nz, music_control_code_handle_pulse1
    ;else, play actual music

    ;store hl
    push hl

    ;get pitch_table pointer
    ld hl, pitch_table

    ;a *= 2
    add a
    ;add to hl for new pointer
    adc l
    ld l, a
    ld a, h
    adc 0
    ld h, a

    ;;;unk_cb44.0 == playing???
    ;if unk_cb44.0 set, jump
    ld a, [unk_cb44]
    bit 0, a
    jr nz, .dont_bother_with_envelope

    ;if unk_cb2e.4 set, jump
    ld a, [unk_cb2e]
    bit 4, a
    jr nz, .dont_bother_with_envelope


    ;;;if mus_seg1_slope_env is increasing, ignore initvol

    ;if mus_seg1_slope_env.3 set, jump
    ld a, [mus_seg1_slope_env]
    bit 3, a
    jr nz, .skip_envelope_or
    ;else,

    ;store mus_seg1_slope_env | mus_seg1_initvol_env in rAUD1ENV
    ld d, a
    ld a, [mus_seg1_initvol_env]
    or d

    .skip_envelope_or:
    ldh [rAUD1ENV], a

    .dont_bother_with_envelope:
    ;hl is currently a pointer towards a pitch value
    ;hl <- pitch value
    ld a, [hl+]
    ld h, [hl]
    ld l, a

    ;;;if is playing, jump
    ;if !unk_cb44.0, jump
    ld a, [unk_cb44]
    bit 0, a
    jr z, .playing_detune
    ;else

    ;;detune????
    ;;unk_cb42 is like the current detune
    ;;unk_cb3e is like the fade out detune, making a slide effect
    ;if (unk_cb42 + unk_cb3e).7 not set, jump
    ld a, [unk_cb42]
    ld d, a
    ld a, [unk_cb3e]
    add d
    ld d, 0
    bit 7, a
    ;if msb of (unk_cb42 + unk_cb3e) is set, assume it is signed
    jr z, .is_detune_signed
    ;make d $ff
    ld d, $ff
    .is_detune_signed:
    ;make a 16 bit value out of the detune
    ld e, a

    ;add to pitch value
    add hl, de
    jr .post_detune

    .playing_detune:
    ;unk_cb44.1 = 1
    ld a, [unk_cb44]
    set 1, a
    ld [unk_cb44], a

    ;add unk_cb42 to hl
    ld a, [unk_cb42]
    add l
    ld l, a
    ld a, h
    adc 0
    ld h, a

    .post_detune:
    ;store pitch lo to mus_seg1_pitch
    ld a, l
    ld [mus_seg1_pitch], a

    ;if unk_cb2e.4 set, jump
    push hl
    ld hl, unk_cb2e
    bit 4, [hl]
    pop hl
    jr nz, .skip_pitch_application

    ;set mus_seg1_pitch to l
    ldh [rAUD1LOW], a

    .skip_pitch_application:
    ;pitch hi to mus_seg1_pitch+1
    ld a, h
    ld [mus_seg1_pitch+1], a

    ;hi to d
    ld d, a

    ;unk_cb44 to e
    ld a, [unk_cb44]
    ld e, a

    ;restore
    ld a, d

    ;if unk_cb44.0 set, jump
    bit 0, e
    jr nz, .not_playing_no_pitch

    or %10000000

    .not_playing_no_pitch:
    ;if unk_cb2e.4 set, jump
    ld hl, unk_cb2e
    bit 4, [hl]
    jr nz, .is_mute_no_pitch
    ;else, apply hi pitch

    ldh [rAUD1HIGH], a

    .is_mute_no_pitch:
    ;restore music data pointer
    pop hl

    ;unk_cb44.0 = 0
    ld a, [unk_cb44]
    res 0, a
    ld [unk_cb44], a

    ;get music data
    ld a, [hl+]
    and a
    jr nz, .has_length

    ;skip to next length
    inc hl
    inc hl
    ld a, [hl+]

    .has_length:
    ;lengths??? i guess??
    ld [unk_cb34], a
    ld a, [hl+]
    ld [unk_cb35], a

    cp $ff
    jr nz, .jr_000_0d5e

    ld a, [unk_cb44]
    set 0, a
    ld [unk_cb44], a

    .jr_000_0d5e:
    ld a, h
    ld [mus_seg1+1], a
    ld a, l
    ld [mus_seg1], a

    ld a, [unk_cb39]
    and a
    jp z, .Jump_000_0d89

    ld a, [unk_cb44]
    ld d, a
    bit 1, d
    jp z, Music_Pulse2Proc

    ;unk_cb3c = unk_cb3b
    ld a, [unk_cb3b]
    ld [unk_cb3c], a

    xor a
    ld [unk_cb3f], a
    ld [unk_cb3e], a

    ld a, [unk_cb39]
    ld [unk_cb38], a

    .Jump_000_0d89:
    bit 1, d
    jp z, Music_Pulse2Proc

    ld a, [unk_cb49]
    ld [unk_cb48], a
    jp Music_Pulse2Proc


music_control_code_handle_pulse1:
    cp $80
    jr z, music_set_pulse1_80

    cp MUSIC_CMDCODE_JUMPTO
    jr z, music_jumpto_pulse1

    cp MUSIC_CMDCODE_P1LENDUTY
    jr z, music_set_pulse1_lenduty

    cp MUSIC_CMDCODE_P1ENVVOL
    jr z, music_set_pulse1_init_vol_env

    cp MUSIC_CMDCODE_P1SWEEP
    jr z, music_set_pulse1_sweep

    cp $f8
    jp z, music_set_pulse1_f8

    cp $f1
    jp z, music_set_pulse1_f1

    cp MUSIC_CMDCODE_FADE
    jp z, music_set_pulse1_slope_env

    cp MUSIC_CMDCODE_PAN
    jp z, music_set_pulse1_panning

    cp MUSIC_CMDCODE_UNK
    jp z, music_set_pulse1_unk

    cp MUSIC_CMDCODE_UNK2
    jp z, Jump_000_0e7b

    cp MUSIC_CMDCODE_UNK3
    jp z, Jump_000_0e82

    cp MUSIC_CMDCODE_TEMPO
    jp z, music_set_tempo_pulse1

    cp $81
    jp z, music_end_pulse1

    jp pulse1_get_music_bytes


music_set_pulse1_80:
    ld a, [hl+]
    ld [unk_cb34], a
    ld a, [hl+]
    ld [unk_cb35], a

    ;update mus_seg1 to current
    ld a, h
    ld [mus_seg1+1], a
    ld a, l
    ld [mus_seg1], a

    ;unk_cb44.0 = 0
    ld hl, unk_cb44
    res 0, [hl]

    jp Music_Pulse2Proc

music_jumpto_pulse1:
    ;transplant onto working pointers
    ld a, [hl+]
    ld [mus_seg1], a
    ld h, [hl]
    ld l, a
    ld a, h
    ld [mus_seg1+1], a

    jp pulse1_get_music_bytes

music_set_pulse1_lenduty:
    ld a, [hl+]
    ld [unk_cb46], a

    ;d <- byte
    ld d, a

    ;if unk_cb2e.4, skip
    ld a, [unk_cb2e]
    bit 4, a
    jp nz, pulse1_get_music_bytes
    ;else, properly apply

    ld a, d
    ldh [rAUD1LEN], a

    jp pulse1_get_music_bytes

music_set_pulse1_init_vol_env:
    ld a, [hl+]
    swap a
    ld [mus_seg1_initvol_env], a

    jp pulse1_get_music_bytes

music_set_pulse1_sweep:
    ld a, [hl+]
    swap a
    ld [unk_cb47], a

    ;if unk_cb2e.4, skip
    ld d, a
    ld a, [unk_cb2e]
    bit 4, a
    jp nz, pulse1_get_music_bytes
    ;else, apply properly

    ld a, d
    ldh [rAUD1SWEEP], a
    jp pulse1_get_music_bytes


music_set_pulse1_f8:
    ld a, [hl+]
    ld [unk_cb42], a

    jp pulse1_get_music_bytes

;two args
music_set_pulse1_f1:
    ld a, [hl+]
    ld [unk_cb4a], a
    ld a, [hl+]
    ld [unk_cb49], a

    jp pulse1_get_music_bytes

music_set_pulse1_slope_env:
    ld a, [hl+]
    bit 3, a
    jr nz, .get_louder

    and %00001111

    .get_louder:
    ld [mus_seg1_slope_env], a

    jp pulse1_get_music_bytes


music_set_pulse1_panning:
    ld a, [hl+]
    ld [unk_cb45], a

    ;if unk_cb2e.4, skip
    ld d, a
    ld a, [unk_cb2e]
    bit 4, a
    jp nz, pulse1_get_music_bytes
    ;else,

    ;rAUDTERM |= byte
    ldh a, [rAUDTERM]
    and ~(AUDTERM_1_LEFT | AUDTERM_1_RIGHT)
    or d
    ldh [rAUDTERM], a

    jp pulse1_get_music_bytes


music_set_pulse1_unk:
    ld a, [hl+]
    ld [unk_cb39], a

    ;if !byte.7, skip
    bit 7, a
    jr z, .skip
    ;else, a = (~a) + 1
    cpl
    inc a

    .skip:
    ld [unk_cb3a], a

    ;unk_cb3e = 0
    xor a
    ld [unk_cb3e], a

    jp pulse1_get_music_bytes

Jump_000_0e7b:
    ld a, [hl+]
    ld [unk_cb3b], a

    jp pulse1_get_music_bytes

Jump_000_0e82:
    ld a, [hl+]
    ld [unk_cb3d], a

    jp pulse1_get_music_bytes

music_set_tempo_pulse1:
    ld a, [hl+]
    ldh [rTMA], a

    jp pulse1_get_music_bytes

music_end_pulse1:
    ld hl, unk_cb2e
    res 0, [hl]

    jp Music_Pulse2Proc

Jump_000_0e97:
    ld a, [unk_cb2e]
    bit 4, a
    jp nz, Music_Pulse2Proc

    ;unk_cb48--, jump if before or after is zero
    ld a, [unk_cb48]
    and a
    jr z, .jr_000_0ecb
    dec a
    ld [unk_cb48], a
    jr nz, .jr_000_0ecb

    ld a, [unk_cb4a]
    ld d, a
    ld a, [mus_seg1_initvol_env]
    swap a
    sub d
    bit 7, a
    jr z, .no_mute
    xor a
    .no_mute:
    swap a
    ld d, a

    ldh a, [rAUD1ENV]
    and $0f
    or d
    ldh [rAUD1ENV], a
    ld a, [mus_seg1_pitch+1]
    set 7, a
    ldh [rAUD1HIGH], a

    .jr_000_0ecb:
    ld a, [unk_cb39]
    and a
    jp z, Music_Pulse2Proc

    ld a, [unk_cb3c]
    and a
    jr z, .jr_000_0edf

    dec a
    ld [unk_cb3c], a
    jp Music_Pulse2Proc

    .jr_000_0edf:

    ;unk_cb3f+1 = unk_cb3d & 0xf0
    ld a, [unk_cb3d]
    swap a
    ld d, a
    and $0f
    ld [unk_cb40], a

    ;d = unk_cb3d & 0xf
    ld a, d
    and $f0
    ld d, a

    ;unk_cb3f += d
    ld a, [unk_cb3f]
    add d
    ld [unk_cb3f], a
    ld a, [unk_cb40]
    adc 0
    ld [unk_cb40], a

    ld a, [unk_cb40]
    ld d, a
    ld a, [unk_cb38]
    bit 7, a
    jr nz, .jr_000_0f2e

    ;mus_seg1_pitch += d
    ld a, [mus_seg1_pitch]
    add d
    ld [mus_seg1_pitch], a
    ld a, [mus_seg1_pitch+1]
    adc 0
    ld [mus_seg1_pitch+1], a

    ;unk_cb3e += d
    ld a, [unk_cb3e]
    add d
    ld [unk_cb3e], a

    ld d, a
    ld a, [unk_cb3a]
    sub d
    bit 7, a
    jr z, .jr_000_0f54

    ld a, $ff
    ld [unk_cb38], a
    jr .jr_000_0f54

    .jr_000_0f2e:
    ;mus_seg1_pitch -= d
    ld a, [mus_seg1_pitch]
    sub d
    ld [mus_seg1_pitch], a
    ld a, [mus_seg1_pitch+1]
    sbc 0
    ld [mus_seg1_pitch+1], a

    ;unk_cb3e -= d
    ld a, [unk_cb3e]
    sub d
    ld [unk_cb3e], a

    ld d, a
    ld a, [unk_cb3a]
    cpl
    inc a
    sub d
    bit 7, a
    jr nz, .jr_000_0f54

    ld a, $01
    ld [unk_cb38], a

    .jr_000_0f54:
    ld a, [mus_seg1_pitch]
    ldh [rAUD1LOW], a
    ld a, [mus_seg1_pitch+1]
    ldh [rAUD1HIGH], a

Music_Pulse2Proc:
    ;if !unk_cb2e.1, jump
    ld hl, unk_cb2e
    bit 1, [hl]
    jp z, Music_WaveProc

    ;unk_cb5d.1 = 0
    ld a, [unk_cb5d]
    res 1, a
    ld [unk_cb5d], a

    ;unk_cb4e--
    ld hl, unk_cb4e
    dec [hl]
    ;if unk_cb35 != 0, jump
    jr nz, .dont_reset_envelope2
    ;else,

    ;reset rAUD2ENV
    xor a
    ldh [rAUD2ENV], a

    .dont_reset_envelope2:

    ;unk_cb34--
    ld hl, unk_cb4d
    dec [hl]
    ;if unk_cb34 != 0, jump
    jp nz, Jump_000_111f
    ;else,

    ;get pointer at mus_seg1 to hl
    ;start music???
    ld a, [mus_seg2+1]
    ld h, a
    ld a, [mus_seg2]
    ld l, a

    ;needs hl
    pulse2_get_music_bytes:

    ;if [hl] > $7f, jump
    ld a, [hl+]
    bit 7, a
    jp nz, music_control_code_handle_pulse2
    ;else

    ;store hl
    push hl
    ld hl, pitch_table
    add a
    adc l
    ld l, a
    ld a, h
    adc $00
    ld h, a
    ld a, [unk_cb5d]
    bit 0, a
    jr nz, jr_000_0fac

    ld a, [unk_cb5c]
    bit 3, a
    jr nz, jr_000_0faa

    ld d, a
    ld a, [unk_cb5a]
    or d

jr_000_0faa:
    ldh [rAUD2ENV], a

jr_000_0fac:
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    ld a, [unk_cb5d]
    bit 0, a
    jr z, jr_000_0fca

    ld a, [unk_cb5b]
    ld d, a
    ld a, [unk_cb57]
    add d
    ld d, $00
    bit 7, a
    jr z, jr_000_0fc6

    ld d, $ff

jr_000_0fc6:
    ld e, a
    add hl, de
    jr jr_000_0fdb

jr_000_0fca:
    ld a, [unk_cb5d]
    set 1, a
    ld [unk_cb5d], a
    ld a, [unk_cb5b]
    add l
    ld l, a
    ld a, h
    adc $00
    ld h, a

jr_000_0fdb:
    ld a, l
    ld [unk_cb4f], a
    ldh [rAUD2LOW], a
    ld a, h
    ld [unk_cb50], a
    ld d, a
    ld a, [unk_cb5d]
    ld e, a
    ld a, d
    bit 0, e
    jr nz, jr_000_0ff1

    or $80

jr_000_0ff1:
    ldh [rAUD2HIGH], a
    pop hl
    ld a, [unk_cb5d]
    res 0, a
    ld [unk_cb5d], a
    ld a, [hl+]
    and a
    jr nz, jr_000_1003

    inc hl
    inc hl
    ld a, [hl+]

jr_000_1003:
    ld [unk_cb4d], a
    ld a, [hl+]
    ld [unk_cb4e], a
    cp $ff
    jr nz, jr_000_1016

    ld a, [unk_cb5d]
    set 0, a
    ld [unk_cb5d], a

jr_000_1016:
    ld a, h
    ld [mus_seg2+1], a
    ld a, l
    ld [mus_seg2], a
    ld a, [unk_cb52]
    and a
    jp z, Jump_000_1041

    ld a, [unk_cb5d]
    ld d, a
    bit 1, d
    jp z, Music_WaveProc

    ld a, [unk_cb54]
    ld [unk_cb55], a

    xor a
    ld [unk_cb58], a
    ld [unk_cb57], a
    ld a, [unk_cb52]
    ld [unk_cb51], a

Jump_000_1041:
    bit 1, d
    jp z, Music_WaveProc

    ld a, [unk_cb61]
    ld [unk_cb60], a
    jp Music_WaveProc


music_control_code_handle_pulse2:
    cp $80
    jr z, music_set_pulse2_80

    cp MUSIC_CMDCODE_JUMPTO
    jr z, music_jumpto_pulse2

    cp MUSIC_CMDCODE_P1LENDUTY
    jr z, music_set_pulse2_lenduty

    cp MUSIC_CMDCODE_P1ENVVOL
    jr z, music_set_pulse2_init_vol_env

    cp $f1
    jr z, music_set_pulse2_f1

    cp $f8
    jr z, music_set_pulse2_f8

    cp MUSIC_CMDCODE_FADE
    jr z, music_set_pulse2_slope_env

    cp MUSIC_CMDCODE_PAN
    jr z, music_set_pulse2_panning

    cp MUSIC_CMDCODE_UNK
    jr z, music_set_pulse2_unk

    cp MUSIC_CMDCODE_UNK2
    jp z, Jump_000_1103

    cp MUSIC_CMDCODE_UNK3
    jp z, Jump_000_110a

    cp MUSIC_CMDCODE_TEMPO
    jp z, music_set_tempo_pulse2

    cp $81
    jp z, Jump_000_1117

    jp pulse2_get_music_bytes


music_set_pulse2_80:
    ld a, [hl+]
    ld [unk_cb4d], a
    ld a, [hl+]
    ld [unk_cb4e], a

    ;update mus_seg2 to current
    ld a, h
    ld [mus_seg2+1], a
    ld a, l
    ld [mus_seg2], a

    ;unk_cb5d.0 = 0
    ld hl, unk_cb5d
    res 0, [hl]

    jp Music_WaveProc

music_jumpto_pulse2:
    ;transplant onto working pointers
    ld a, [hl+]
    ld [mus_seg2], a
    ld h, [hl]
    ld l, a
    ld a, h
    ld [mus_seg2+1], a

    jp pulse2_get_music_bytes

music_set_pulse2_lenduty:
    ld a, [hl+]
    ld [unk_cb5f], a
    ldh [rAUD2LEN], a

    jp pulse2_get_music_bytes

music_set_pulse2_init_vol_env:
    ld a, [hl+]
    swap a
    ld [unk_cb5a], a

    jp pulse2_get_music_bytes

music_set_pulse2_f1:
    ld a, [hl+]
    ld [unk_cb62], a
    ld a, [hl+]
    ld [unk_cb61], a
    jp pulse2_get_music_bytes


music_set_pulse2_f8:
    ld a, [hl+]
    ld [unk_cb5b], a
    jp pulse2_get_music_bytes


music_set_pulse2_slope_env:
    ld a, [hl+]
    bit 3, a
    jr nz, jr_000_10da

    and $0f

jr_000_10da:
    ld [unk_cb5c], a
    jp pulse2_get_music_bytes


music_set_pulse2_panning:
    ld a, [hl+]
    ld [unk_cb5e], a
    ld d, a
    ldh a, [rAUDTERM]
    and $dd
    or d
    ldh [rAUDTERM], a
    jp pulse2_get_music_bytes


music_set_pulse2_unk:
    ld a, [hl+]
    ld [unk_cb52], a
    bit 7, a
    jr z, jr_000_10f9

    cpl
    inc a

jr_000_10f9:
    ld [unk_cb53], a
    xor a
    ld [unk_cb57], a
    jp pulse2_get_music_bytes


Jump_000_1103:
    ld a, [hl+]
    ld [unk_cb54], a
    jp pulse2_get_music_bytes


Jump_000_110a:
    ld a, [hl+]
    ld [unk_cb56], a
    jp pulse2_get_music_bytes


music_set_tempo_pulse2:
    ld a, [hl+]
    ldh [rTMA], a
    jp pulse2_get_music_bytes


Jump_000_1117:
    ld hl, unk_cb2e
    res 1, [hl]
    jp Music_WaveProc


Jump_000_111f:
    ld a, [unk_cb60]
    and a
    jr z, jr_000_114b

    dec a
    ld [unk_cb60], a
    jr nz, jr_000_114b

    ld a, [unk_cb62]
    ld d, a
    ld a, [unk_cb5a]
    swap a
    sub d
    bit 7, a
    jr z, jr_000_113a

    xor a

jr_000_113a:
    swap a
    ld d, a
    ldh a, [rAUD2ENV]
    and $0f
    or d
    ldh [rAUD2ENV], a
    ld a, [unk_cb50]
    set 7, a
    ldh [rAUD2HIGH], a

jr_000_114b:
    ld a, [unk_cb52]
    and a
    jp z, Music_WaveProc

    ld a, [unk_cb55]
    and a
    jr z, jr_000_115f

    dec a
    ld [unk_cb55], a
    jp Music_WaveProc


jr_000_115f:
    ;unk_cb58+1 = unk_cb56 & 0xf0
    ld a, [unk_cb56]
    swap a
    ld d, a
    and $0f
    ld [unk_cb59], a

    ;d = unk_cb56 & 0xf
    ld a, d
    and $f0
    ld d, a

    ;unk_cb58 += d
    ld a, [unk_cb58]
    add d
    ld [unk_cb58], a
    ld a, [unk_cb59]
    adc 0
    ld [unk_cb59], a
    ld a, [unk_cb59]

    ld d, a
    ld a, [unk_cb51]
    bit 7, a
    jr nz, jr_000_11ae

    ld a, [unk_cb4f]
    add d
    ld [unk_cb4f], a
    ld a, [unk_cb50]
    adc $00
    ld [unk_cb50], a
    ld a, [unk_cb57]
    add d
    ld [unk_cb57], a
    ld d, a
    ld a, [unk_cb53]
    sub d
    bit 7, a
    jr z, jr_000_11d4

    ld a, $ff
    ld [unk_cb51], a
    jr jr_000_11d4

jr_000_11ae:
    ld a, [unk_cb4f]
    sub d
    ld [unk_cb4f], a
    ld a, [unk_cb50]
    sbc $00
    ld [unk_cb50], a
    ld a, [unk_cb57]
    sub d
    ld [unk_cb57], a
    ld d, a
    ld a, [unk_cb53]
    cpl
    inc a
    sub d
    bit 7, a
    jr nz, jr_000_11d4

    ld a, $01
    ld [unk_cb51], a

jr_000_11d4:
    ld a, [unk_cb4f]
    ldh [rAUD2LOW], a
    ld a, [unk_cb50]
    ldh [rAUD2HIGH], a

Music_WaveProc:
    ;if !unk_cb2e.2, jump
    ld hl, unk_cb2e
    bit 2, [hl]
    jp z, Music_NoiseProc

    ;unk_cb74.1 = 0
    ld a, [unk_cb74]
    res 1, a
    ld [unk_cb74], a

    ;unk_cb66--
    ld hl, unk_cb66
    dec [hl]
    ;if unk_cb66 != 0, jump
    jr nz, .dont_reset_audlevel3

    ;reset rAUD3LEVEL
    xor a
    ldh [rAUD3LEVEL], a

    .dont_reset_audlevel3:

    ;unk_cb65--
    ld hl, unk_cb65
    dec [hl]
    ;if unk_cb65 != 0, jump
    jp nz, Jump_000_13a4
    ;else,

    ;get pointer at mus_seg3 to hl
    ;start music???
    ld a, [mus_seg3+1]
    ld h, a
    ld a, [mus_seg3]
    ld l, a

    ;needs hl
    wave_get_music_bytes:

    ;if [hl] > $7f, jump
    ld a, [hl+]
    bit 7, a
    jp nz, music_control_code_handle_wave
    ;else

    ;store hl
    push hl

    ;get pitch_table pointer
    ld hl, pitch_table

    ;a *= 2
    add a
    ;add to hl for new pointer
    adc l
    ld l, a
    ld a, h
    adc 0
    ld h, a

    ;if unk_cb74.0 set, jump
    ld a, [unk_cb74]
    bit 0, a
    jr nz, jr_000_1226

    ld a, [unk_cb72]
    ldh [rAUD3LEVEL], a
    xor a
    ldh [rAUD3ENA], a

jr_000_1226:
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    ld a, [unk_cb74]
    bit 0, a
    jr z, jr_000_1244

    ld a, [unk_cb73]
    ld d, a
    ld a, [unk_cb6f]
    add d
    ld d, $00
    bit 7, a
    jr z, jr_000_1240

    ld d, $ff

jr_000_1240:
    ld e, a
    add hl, de
    jr jr_000_1255

jr_000_1244:
    ld a, [unk_cb74]
    set 1, a
    ld [unk_cb74], a
    ld a, [unk_cb73]
    add l
    ld l, a
    ld a, h
    adc $00
    ld h, a

jr_000_1255:
    ld a, l
    ld [unk_cb67], a
    ldh [rAUD3LOW], a
    ld a, h
    ld [unk_cb68], a
    ld d, a
    ld a, [unk_cb74]
    ld e, a
    ld a, d
    bit 0, e
    jr nz, jr_000_1274

    ld hl, rAUD3ENA
    set 7, [hl]
    or $80
    ldh [rAUD3HIGH], a
    jr jr_000_1276

jr_000_1274:
    ldh [rAUD3HIGH], a

jr_000_1276:
    pop hl
    ld a, [unk_cb74]
    res 0, a
    ld [unk_cb74], a
    ld a, [hl+]
    and a
    jr nz, jr_000_1286

    inc hl
    inc hl
    ld a, [hl+]

jr_000_1286:
    ld [unk_cb65], a
    ld a, [hl+]
    ld [unk_cb66], a
    cp $ff
    jr nz, jr_000_1299

    ld a, [unk_cb74]
    set 0, a
    ld [unk_cb74], a

jr_000_1299:
    ld a, h
    ld [mus_seg3+1], a
    ld a, l
    ld [mus_seg3], a
    ld a, [unk_cb6a]
    and a
    jp z, Music_NoiseProc

    ld a, [unk_cb74]
    ld d, a
    bit 1, d
    jp z, Jump_000_12c4

    ld a, [unk_cb6c]
    ld [unk_cb6d], a
    xor a
    ld [unk_cb70], a
    ld [unk_cb6f], a
    ld a, [unk_cb6a]
    ld [unk_cb69], a

Jump_000_12c4:
    bit 1, d
    jp z, Music_NoiseProc

    ld a, [unk_cb77]
    ld [unk_cb76], a
    jp Music_NoiseProc


music_control_code_handle_wave:
    cp $80
    jr z, music_set_wave_80

    cp MUSIC_CMDCODE_JUMPTO
    jr z, music_jumpto_wave

    cp MUSIC_CMDCODE_WSETWAVE
    jr z, music_set_wave_waveform

    cp $f7
    jr z, jr_000_134c

    cp $f1
    jr z, jr_000_1353

    cp $f8
    jr z, jr_000_135e

    cp $f2
    jr z, jr_000_1365

    cp $fb
    jp z, Jump_000_1374

    cp $fa
    jp z, Jump_000_1388

    cp $f9
    jp z, Jump_000_138f

    cp $fe
    jp z, Jump_000_1396

    cp $81
    jp z, Jump_000_139c

    jp wave_get_music_bytes

music_set_wave_80:
    ld a, [hl+]
    ld [unk_cb65], a
    ld a, [hl+]
    ld [unk_cb66], a

    ;update mus_seg3 to current
    ld a, h
    ld [mus_seg3+1], a
    ld a, l
    ld [mus_seg3], a

    ;unk_cb74.0 = 0
    ld hl, unk_cb74
    res 0, [hl]

    jp Music_NoiseProc

music_jumpto_wave:
    ;transplant onto working pointers
    ld a, [hl+]
    ld [mus_seg3], a
    ld h, [hl]
    ld l, a
    ld a, h
    ld [mus_seg3+1], a

    jp wave_get_music_bytes

music_set_wave_waveform:
    ;turn off
    xor a
    ldh [rAUD3ENA], a

    ;get pointer
    push bc
    ld a, [hl+]
    ld e, a
    ld a, [hl+]
    ld d, a
    push hl
    ld hl, _AUD3WAVERAM
    ld b, 16

    ;insert to waveram
    .loop:
    ld a, [de]
    inc de
    ld [hl+], a
    dec b
    jr nz, .loop

    ;restore
    pop hl
    pop bc

    ;turn back on
    ld a, AUD3ENA_ON
    ldh [rAUD3ENA], a

    jp wave_get_music_bytes

jr_000_134c:
    ld a, [hl+]
    ld [unk_cb72], a

    jp wave_get_music_bytes

jr_000_1353:
    ld a, [hl+]
    ld [unk_cb78], a
    ld a, [hl+]
    ld [unk_cb77], a

    jp wave_get_music_bytes

jr_000_135e:
    ld a, [hl+]
    ld [unk_cb73], a

    jp wave_get_music_bytes

jr_000_1365:
    ld a, [hl+]
    ld [unk_cb75], a
    ld d, a
    ldh a, [rAUDTERM]
    and $bb
    or d
    ldh [rAUDTERM], a

    jp wave_get_music_bytes

Jump_000_1374:
    ld a, [hl+]
    ld [unk_cb6a], a
    bit 7, a
    jr z, .jr_000_137e

    cpl
    inc a

    .jr_000_137e:
    ld [unk_cb6b], a
    xor a
    ld [unk_cb6f], a
    jp wave_get_music_bytes


Jump_000_1388:
    ld a, [hl+]
    ld [unk_cb6c], a

    jp wave_get_music_bytes

Jump_000_138f:
    ld a, [hl+]
    ld [unk_cb6e], a

    jp wave_get_music_bytes

Jump_000_1396:
    ld a, [hl+]
    ldh [rTMA], a

    jp wave_get_music_bytes

Jump_000_139c:
    ld hl, unk_cb2e
    res 2, [hl]

    jp Music_NoiseProc

Jump_000_13a4:
    ld a, [unk_cb76]
    and a
    jr z, jr_000_13be

    dec a
    ld [unk_cb76], a
    jr nz, jr_000_13be

    ld a, [unk_cb78]
    swap a
    add a
    ld d, a
    ldh a, [rAUD3LEVEL]
    add d
    and $60
    ldh [rAUD3LEVEL], a

jr_000_13be:
    ld a, [unk_cb6a]
    and a
    jp z, Music_NoiseProc

    ld a, [unk_cb6d]
    and a
    jr z, jr_000_13d2

    dec a
    ld [unk_cb6d], a
    jp Music_NoiseProc


jr_000_13d2:
    ld a, [unk_cb6e]
    swap a
    ld d, a
    and $0f
    ld [unk_cb71], a
    ld a, d
    and $f0
    ld d, a
    ld a, [unk_cb70]
    add d
    ld [unk_cb70], a
    ld a, [unk_cb71]
    adc $00
    ld [unk_cb71], a
    ld a, [unk_cb71]
    ld d, a
    ld a, [unk_cb69]
    bit 7, a
    jr nz, jr_000_1421

    ld a, [unk_cb67]
    add d
    ld [unk_cb67], a
    ld a, [unk_cb68]
    adc $00
    ld [unk_cb68], a
    ld a, [unk_cb6f]
    add d
    ld [unk_cb6f], a
    ld d, a
    ld a, [unk_cb6b]
    sub d
    bit 7, a
    jr z, jr_000_1447

    ld a, $ff
    ld [unk_cb69], a
    jr jr_000_1447

jr_000_1421:
    ld a, [unk_cb67]
    sub d
    ld [unk_cb67], a
    ld a, [unk_cb68]
    sbc $00
    ld [unk_cb68], a
    ld a, [unk_cb6f]
    sub d
    ld [unk_cb6f], a
    ld d, a
    ld a, [unk_cb6b]
    cpl
    inc a
    sub d
    bit 7, a
    jr nz, jr_000_1447

    ld a, $01
    ld [unk_cb69], a

jr_000_1447:
    ld a, [unk_cb67]
    ldh [rAUD3LOW], a
    ld a, [unk_cb68]
    ldh [rAUD3HIGH], a

Music_NoiseProc:
    ld hl, unk_cb2e
    bit 3, [hl]
    jp z, Music_Sfx1Proc

    ld a, [unk_cb8b]
    res 1, a
    ld [unk_cb8b], a
    ld hl, unk_cb7c
    dec [hl]
    jr nz, jr_000_1471

    ld hl, unk_cb2e
    bit 5, [hl]
    jr nz, jr_000_1471

    xor a
    ldh [rAUD4ENV], a

jr_000_1471:
    ld hl, unk_cb7b
    dec [hl]
    jp nz, Jump_000_1644

    ld a, [mus_seg4+1]
    ld h, a
    ld a, [mus_seg4]
    ld l, a

Jump_000_1480:
    ld a, [hl+]
    bit 7, a
    jp nz, Jump_000_1560

    push hl
    ld hl, pitch_table
    add a
    adc l
    ld l, a
    ld a, h
    adc 0
    ld h, a

    ld a, [unk_cb8b]
    bit 0, a
    jr nz, jr_000_14ad

    ld a, [unk_cb2e]
    bit 5, a
    jr nz, jr_000_14ad

    ld a, [unk_cb8a]
    bit 3, a
    jr nz, jr_000_14ab

    ld d, a
    ld a, [unk_cb88]
    or d

jr_000_14ab:
    ldh [rAUD4ENV], a

jr_000_14ad:
    ld a, [hl+]
    ld h, [hl]
    ld l, a

    ld a, [unk_cb8b]
    bit 0, a
    jr z, jr_000_14cb

    ld a, [unk_cb89]
    ld d, a
    ld a, [unk_cb85]
    add d
    ld d, $00
    bit 7, a
    jr z, jr_000_14c7

    ld d, $ff

jr_000_14c7:
    ld e, a
    add hl, de
    jr jr_000_14dc

jr_000_14cb:
    ld a, [unk_cb8b]
    set 1, a
    ld [unk_cb8b], a
    ld a, [unk_cb89]
    add l
    ld l, a
    ld a, h
    adc $00
    ld h, a

jr_000_14dc:
    ld a, l
    ld [unk_cb7d], a

    push hl
    ld hl, unk_cb2e
    bit 5, [hl]
    pop hl
    jr nz, jr_000_14eb

    ldh [rAUD4POLY], a

jr_000_14eb:
    ld a, h
    ld [unk_cb7e], a
    ld d, a
    ld a, [unk_cb8b]
    ld e, a
    ld a, d
    bit 0, e
    jr nz, jr_000_14fb

    or $80

jr_000_14fb:
    ld hl, unk_cb2e
    bit 5, [hl]
    jr nz, jr_000_1504

    ldh [rAUD4GO], a

jr_000_1504:
    pop hl
    ld a, [unk_cb8b]
    res 0, a
    ld [unk_cb8b], a
    ld a, [hl+]
    and a
    jr nz, jr_000_1514

    inc hl
    inc hl
    ld a, [hl+]

jr_000_1514:
    ld [unk_cb7b], a
    ld a, [hl+]
    ld [unk_cb7c], a
    cp $ff
    jr nz, jr_000_1527

    ld a, [unk_cb8b]
    set 0, a
    ld [unk_cb8b], a

jr_000_1527:
    ld a, h
    ld [mus_seg4+1], a
    ld a, l
    ld [mus_seg4], a
    ld a, [unk_cb80]
    and a
    jp z, Jump_000_1552

    ld a, [unk_cb8b]
    ld d, a
    bit 1, d
    jp z, Jump_000_1552

    ld a, [unk_cb82]
    ld [unk_cb83], a
    xor a
    ld [unk_cb86], a
    ld [unk_cb85], a
    ld a, [unk_cb80]
    ld [unk_cb7f], a

Jump_000_1552:
    bit 1, d
    jp z, Music_Sfx1Proc

    ld a, [unk_cb8f]
    ld [unk_cb8e], a
    jp Music_Sfx1Proc


Jump_000_1560:
    cp $80
    jr z, jr_000_159d

    cp $ff
    jr z, jr_000_15b5

    cp $f4
    jr z, jr_000_15c2

    cp $f6
    jr z, jr_000_15d5

    cp $f8
    jr z, jr_000_15de

    cp $f1
    jp z, Jump_000_15e5

    cp $f3
    jr z, jr_000_15f0

    cp $f2
    jr z, jr_000_15fd

    cp $fb
    jp z, Jump_000_1614

    cp $fa
    jp z, Jump_000_1628

    cp $f9
    jp z, Jump_000_162f

    cp $fe
    jp z, Jump_000_1636

    cp $81
    jp z, Jump_000_163c

    jp Jump_000_1480


jr_000_159d:
    ld a, [hl+]
    ld [unk_cb7b], a
    ld a, [hl+]
    ld [unk_cb7c], a
    ld a, h
    ld [mus_seg4+1], a
    ld a, l
    ld [mus_seg4], a
    ld hl, unk_cb8b
    res 0, [hl]
    jp Music_Sfx1Proc


jr_000_15b5:
    ld a, [hl+]
    ld [mus_seg4], a
    ld h, [hl]
    ld l, a
    ld a, h
    ld [mus_seg4+1], a
    jp Jump_000_1480


jr_000_15c2:
    ld a, [hl+]
    ld [unk_cb8d], a
    ld d, a
    ld a, [unk_cb2e]
    bit 5, a
    jp nz, Jump_000_1480

    ld a, d
    ldh [rAUD4POLY], a
    jp Jump_000_1480


jr_000_15d5:
    ld a, [hl+]
    swap a
    ld [unk_cb88], a
    jp Jump_000_1480


jr_000_15de:
    ld a, [hl+]
    ld [unk_cb89], a
    jp Jump_000_1480


Jump_000_15e5:
    ld a, [hl+]
    ld [unk_cb90], a
    ld a, [hl+]
    ld [unk_cb8f], a
    jp Jump_000_1480


jr_000_15f0:
    ld a, [hl+]
    bit 3, a
    jr nz, jr_000_15f7

    and $0f

jr_000_15f7:
    ld [unk_cb8a], a
    jp Jump_000_1480


jr_000_15fd:
    ld a, [hl+]
    ld [unk_cb8c], a
    ld d, a
    ld a, [unk_cb2e]
    bit 5, a
    jp nz, Jump_000_1480

    ldh a, [rAUDTERM]
    and $77
    or d
    ldh [rAUDTERM], a
    jp Jump_000_1480


Jump_000_1614:
    ld a, [hl+]
    ld [unk_cb80], a
    bit 7, a
    jr z, jr_000_161e

    cpl
    inc a

jr_000_161e:
    ld [unk_cb81], a
    xor a
    ld [unk_cb85], a
    jp Jump_000_1480


Jump_000_1628:
    ld a, [hl+]
    ld [unk_cb82], a
    jp Jump_000_1480


Jump_000_162f:
    ld a, [hl+]
    ld [unk_cb84], a
    jp Jump_000_1480


Jump_000_1636:
    ld a, [hl+]
    ldh [rTMA], a
    jp Jump_000_1480


Jump_000_163c:
    ld hl, unk_cb2e
    res 3, [hl]
    jp Music_Sfx1Proc


Jump_000_1644:
    ld a, [unk_cb2e]
    bit 5, a
    jp nz, Music_Sfx1Proc

    ld a, [unk_cb8e]
    and a
    jr z, jr_000_1678

    dec a
    ld [unk_cb8e], a
    jr nz, jr_000_1678

    ld a, [unk_cb90]
    ld d, a
    ld a, [unk_cb88]
    swap a
    sub d
    bit 7, a
    jr z, jr_000_1667

    xor a

jr_000_1667:
    swap a
    ld d, a
    ldh a, [rAUD4ENV]
    and $0f
    or d
    ldh [rAUD4ENV], a
    ld a, [unk_cb7e]
    set 7, a
    ldh [rAUD4GO], a

jr_000_1678:
    ld a, [unk_cb80]
    and a
    jp z, Music_Sfx1Proc

    ld a, [unk_cb83]
    and a
    jr z, jr_000_168c

    dec a
    ld [unk_cb83], a
    jp Music_Sfx1Proc


jr_000_168c:
    ld a, [unk_cb84]
    swap a
    ld d, a
    and $0f
    ld [unk_cb87], a
    ld a, d
    and $f0
    ld d, a
    ld a, [unk_cb86]
    add d
    ld [unk_cb86], a
    ld a, [unk_cb87]
    adc $00
    ld [unk_cb87], a
    ld a, [unk_cb87]
    ld d, a
    ld a, [unk_cb7f]
    bit 7, a
    jr nz, jr_000_16db

    ld a, [unk_cb7d]
    add d
    ld [unk_cb7d], a
    ld a, [unk_cb7e]
    adc $00
    ld [unk_cb7e], a
    ld a, [unk_cb85]
    add d
    ld [unk_cb85], a
    ld d, a
    ld a, [unk_cb81]
    sub d
    bit 7, a
    jr z, jr_000_1701

    ld a, $ff
    ld [unk_cb7f], a
    jr jr_000_1701

jr_000_16db:
    ld a, [unk_cb7d]
    sub d
    ld [unk_cb7d], a
    ld a, [unk_cb7e]
    sbc $00
    ld [unk_cb7e], a
    ld a, [unk_cb85]
    sub d
    ld [unk_cb85], a
    ld d, a
    ld a, [unk_cb81]
    cpl
    inc a
    sub d
    bit 7, a
    jr nz, jr_000_1701

    ld a, $01
    ld [unk_cb7f], a

jr_000_1701:
    ld a, [unk_cb7d]
    ldh [rAUD4POLY], a
    ld a, [unk_cb7e]
    ldh [rAUD4GO], a

Music_Sfx1Proc:
    ld hl, unk_cb2e
    bit 4, [hl]
    jp z, Music_Sfx2Proc

    ld a, [unk_cba3]
    res 1, a
    ld [unk_cba3], a
    ld hl, unk_cb94
    dec [hl]
    jr nz, jr_000_1724

    xor a
    ldh [rAUD1ENV], a

jr_000_1724:
    ld hl, unk_cb93
    dec [hl]
    jp nz, Jump_000_18e0

    ld a, [sfx1_musdata_pointer+1]
    ld h, a
    ld a, [sfx1_musdata_pointer]
    ld l, a

Jump_000_1733:
    ld a, [hl+]
    bit 7, a
    jp nz, Jump_000_17fc

    push hl
    ld hl, pitch_table
    add a
    adc l
    ld l, a
    ld a, h
    adc $00
    ld h, a
    ld a, [unk_cba3]
    bit 0, a
    jr nz, jr_000_1759

    ld a, [unk_cba2]
    bit 3, a
    jr nz, jr_000_1757

    ld d, a
    ld a, [unk_cba0]
    or d

jr_000_1757:
    ldh [rAUD1ENV], a

jr_000_1759:
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    ld a, [unk_cba3]
    bit 0, a
    jr z, jr_000_1777

    ld a, [unk_cba1]
    ld d, a
    ld a, [unk_cb9d]
    add d
    ld d, $00
    bit 7, a
    jr z, jr_000_1773

    ld d, $ff

jr_000_1773:
    ld e, a
    add hl, de
    jr jr_000_1788

jr_000_1777:
    ld a, [unk_cba3]
    set 1, a
    ld [unk_cba3], a
    ld a, [unk_cba1]
    add l
    ld l, a
    ld a, h
    adc $00
    ld h, a

jr_000_1788:
    ld a, l
    ld [unk_cb95], a
    ldh [rAUD1LOW], a
    ld a, h
    ld [unk_cb96], a
    ld d, a
    ld a, [unk_cba3]
    ld e, a
    ld a, d
    bit 0, e
    jr nz, jr_000_179e

    or $80

jr_000_179e:
    ldh [rAUD1HIGH], a
    pop hl
    ld a, [unk_cba3]
    res 0, a
    ld [unk_cba3], a
    ld a, [hl+]
    and a
    jr nz, jr_000_17b0

    inc hl
    inc hl
    ld a, [hl+]

jr_000_17b0:
    ld [unk_cb93], a
    ld a, [hl+]
    ld [unk_cb94], a
    cp $ff
    jr nz, jr_000_17c3

    ld a, [unk_cba3]
    set 0, a
    ld [unk_cba3], a

jr_000_17c3:
    ld a, h
    ld [sfx1_musdata_pointer+1], a
    ld a, l
    ld [sfx1_musdata_pointer], a
    ld a, [unk_cb98]
    and a
    jp z, Jump_000_17ee

    ld a, [unk_cba3]
    ld d, a
    bit 1, d
    jp z, Music_Sfx2Proc

    ld a, [unk_cb9a]
    ld [unk_cb9b], a
    xor a
    ld [unk_cb9e], a
    ld [unk_cb9d], a
    ld a, [unk_cb98]
    ld [unk_cb97], a

Jump_000_17ee:
    bit 1, d
    jp z, Music_Sfx2Proc

    ld a, [unk_cba8]
    ld [unk_cba7], a
    jp Music_Sfx2Proc


Jump_000_17fc:
    cp $80
    jr z, jr_000_1838

    cp $ff
    jr z, jr_000_1850

    cp $fc
    jr z, jr_000_185d

    cp $f6
    jr z, jr_000_1866

    cp $fd
    jr z, jr_000_186f

    cp $f8
    jr z, jr_000_187a

    cp $f3
    jr z, jr_000_188c

    cp $f2
    jr z, jr_000_1899

    cp $fb
    jp z, Jump_000_189d

    cp $fa
    jp z, Jump_000_18b1

    cp $f9
    jp z, Jump_000_18b8

    cp $fe
    jp z, Jump_000_18bf

    cp $81
    jp z, Jump_000_18c3

    jp Jump_000_1733


jr_000_1838:
    ld a, [hl+]
    ld [unk_cb93], a
    ld a, [hl+]
    ld [unk_cb94], a
    ld a, h
    ld [sfx1_musdata_pointer+1], a
    ld a, l
    ld [sfx1_musdata_pointer], a
    ld hl, unk_cba3
    res 0, [hl]
    jp Music_Sfx2Proc


jr_000_1850:
    ld a, [hl+]
    ld [sfx1_musdata_pointer], a
    ld h, [hl]
    ld l, a
    ld a, h
    ld [sfx1_musdata_pointer+1], a
    jp Jump_000_1733


jr_000_185d:
    ld a, [hl+]
    ld [unk_cba5], a
    ldh [rAUD1LEN], a
    jp Jump_000_1733


jr_000_1866:
    ld a, [hl+]
    swap a
    ld [unk_cba0], a
    jp Jump_000_1733


jr_000_186f:
    ld a, [hl+]
    swap a
    ld [unk_cba6], a
    ldh [rAUD1SWEEP], a
    jp Jump_000_1733


jr_000_187a:
    ld a, [hl+]
    ld [unk_cba1], a
    jp Jump_000_1733


    ld a, [hl+]
    ld [unk_cba9], a
    ld a, [hl+]
    ld [unk_cba8], a
    jp Jump_000_1733


jr_000_188c:
    ld a, [hl+]
    bit 3, a
    jr nz, jr_000_1893

    and $0f

jr_000_1893:
    ld [unk_cba2], a
    jp Jump_000_1733


jr_000_1899:
    ld a, [hl+]
    jp Jump_000_1733


Jump_000_189d:
    ld a, [hl+]
    ld [unk_cb98], a
    bit 7, a
    jr z, jr_000_18a7

    cpl
    inc a

jr_000_18a7:
    ld [unk_cb99], a
    xor a
    ld [unk_cb9d], a
    jp Jump_000_1733


Jump_000_18b1:
    ld a, [hl+]
    ld [unk_cb9a], a
    jp Jump_000_1733


Jump_000_18b8:
    ld a, [hl+]
    ld [unk_cb9c], a
    jp Jump_000_1733


Jump_000_18bf:
    inc hl
    jp Jump_000_1733


Jump_000_18c3:
    ld hl, unk_cb2e
    res 4, [hl]
    ld a, [unk_cb47]
    ldh [rAUD1SWEEP], a
    ld a, [unk_cb45]
    ld d, a
    ldh a, [rAUDTERM]
    and $ee
    or d
    ldh [rAUDTERM], a
    ld a, [unk_cb46]
    ldh [rAUD1LEN], a
    jp Music_Sfx2Proc


Jump_000_18e0:
    ld a, [unk_cba7]
    and a
    jr z, jr_000_190c

    dec a
    ld [unk_cba7], a
    jr nz, jr_000_190c

    ld a, [unk_cba9]
    ld d, a
    ld a, [unk_cba0]
    swap a
    sub d
    bit 7, a
    jr z, jr_000_18fb

    xor a

jr_000_18fb:
    swap a
    ld d, a
    ldh a, [rAUD1ENV]
    and $0f
    or d
    ldh [rAUD1ENV], a
    ld a, [unk_cb96]
    set 7, a
    ldh [rAUD1HIGH], a

jr_000_190c:
    ld a, [unk_cb98]
    and a
    jp z, Music_Sfx2Proc

    ld a, [unk_cb9b]
    and a
    jr z, jr_000_1920

    dec a
    ld [unk_cb9b], a
    jp Music_Sfx2Proc


jr_000_1920:
    ld a, [unk_cb9c]
    swap a
    ld d, a
    and $0f
    ld [unk_cb9f], a
    ld a, d
    and $f0
    ld d, a
    ld a, [unk_cb9e]
    add d
    ld [unk_cb9e], a
    ld a, [unk_cb9f]
    adc $00
    ld [unk_cb9f], a
    ld a, [unk_cb9f]
    ld d, a
    ld a, [unk_cb97]
    bit 7, a
    jr nz, jr_000_196f

    ld a, [unk_cb95]
    add d
    ld [unk_cb95], a
    ld a, [unk_cb96]
    adc $00
    ld [unk_cb96], a
    ld a, [unk_cb9d]
    add d
    ld [unk_cb9d], a
    ld d, a
    ld a, [unk_cb99]
    sub d
    bit 7, a
    jr z, jr_000_1995

    ld a, $ff
    ld [unk_cb97], a
    jr jr_000_1995

jr_000_196f:
    ld a, [unk_cb95]
    sub d
    ld [unk_cb95], a
    ld a, [unk_cb96]
    sbc $00
    ld [unk_cb96], a
    ld a, [unk_cb9d]
    sub d
    ld [unk_cb9d], a
    ld d, a
    ld a, [unk_cb99]
    cpl
    inc a
    sub d
    bit 7, a
    jr nz, jr_000_1995

    ld a, $01
    ld [unk_cb97], a

jr_000_1995:
    ld a, [unk_cb95]
    ldh [rAUD1LOW], a
    ld a, [unk_cb96]
    ldh [rAUD1HIGH], a

Music_Sfx2Proc:
    ld hl, unk_cb2e
    bit 5, [hl]
    jp z, Mus_LameEnd

    ld a, [unk_cbbc]
    res 1, a
    ld [unk_cbbc], a
    ld hl, unk_cbad
    dec [hl]
    jr nz, jr_000_19b8

    xor a
    ldh [rAUD4ENV], a

jr_000_19b8:
    ld hl, unk_cbac
    dec [hl]
    jp nz, Jump_000_1b48

    ld a, [sfx2_musdata_pointer+1]
    ld h, a
    ld a, [sfx2_musdata_pointer]
    ld l, a

Jump_000_19c7:
    ld a, [hl+]
    bit 7, a
    jp nz, Jump_000_1a84

    push hl
    ld hl, pitch_table
    add a
    adc l
    ld l, a
    ld a, h
    adc $00
    ld h, a
    ld a, [unk_cbbc]
    bit 0, a
    jr nz, jr_000_19ed

    ld a, [unk_cbbb]
    bit 3, a
    jr nz, jr_000_19eb

    ld d, a
    ld a, [unk_cbb9]
    or d

jr_000_19eb:
    ldh [rAUD4ENV], a

jr_000_19ed:
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    ld a, [unk_cbbc]
    bit 0, a
    jr z, jr_000_1a0b

    ld a, [unk_cbba]
    ld d, a
    ld a, [unk_cbb6]
    add d
    ld d, $00
    bit 7, a
    jr z, jr_000_1a07

    ld d, $ff

jr_000_1a07:
    ld e, a
    add hl, de
    jr jr_000_1a1c

jr_000_1a0b:
    ld a, [unk_cbbc]
    set 1, a
    ld [unk_cbbc], a
    ld a, [unk_cbba]
    add l
    ld l, a
    ld a, h
    adc $00
    ld h, a

jr_000_1a1c:
    ld a, l
    ld [unk_cbae], a
    ldh [rAUD4POLY], a
    ld a, h
    ld [unk_cbaf], a
    ld d, a
    ld a, [unk_cbbc]
    ld e, a
    ld a, d
    bit 0, e
    jr nz, jr_000_1a32

    or $80

jr_000_1a32:
    ldh [rAUD4GO], a
    pop hl
    ld a, [unk_cbbc]
    res 0, a
    ld [unk_cbbc], a
    ld a, [hl+]
    and a
    jr nz, jr_000_1a44

    inc hl
    inc hl
    ld a, [hl+]

jr_000_1a44:
    ld [unk_cbac], a
    ld a, [hl+]
    ld [unk_cbad], a
    cp $ff
    jr nz, jr_000_1a57

    ld a, [unk_cbbc]
    set 0, a
    ld [unk_cbbc], a

jr_000_1a57:
    ld a, h
    ld [sfx2_musdata_pointer+1], a
    ld a, l
    ld [sfx2_musdata_pointer], a
    ld a, [unk_cbb1]
    and a
    jp z, Mus_LameEnd

    ld hl, unk_cbbc
    bit 1, [hl]
    jp z, Mus_LameEnd

    ld a, [unk_cbb3]
    ld [unk_cbb4], a
    xor a
    ld [unk_cbb7], a
    ld [unk_cbb6], a
    ld a, [unk_cbb1]
    ld [unk_cbb0], a
    jp Mus_LameEnd


Jump_000_1a84:
    cp $80
    jr z, jr_000_1abb

    cp $ff
    jr z, jr_000_1ad3

    cp $f4
    jr z, jr_000_1ae0

    cp $f6
    jr z, jr_000_1ae9

    cp $f8
    jr z, jr_000_1af2

    cp $f3
    jr z, jr_000_1af9

    cp $f2
    jr z, jr_000_1b06

    cp $fb
    jr z, jr_000_1b0a

    cp $fa
    jp z, Jump_000_1b1e

    cp $f9
    jp z, Jump_000_1b25

    cp $fe
    jp z, Jump_000_1b2c

    cp $81
    jp z, Jump_000_1b30

    jp Jump_000_19c7


jr_000_1abb:
    ld a, [hl+]
    ld [unk_cbac], a
    ld a, [hl+]
    ld [unk_cbad], a
    ld a, h
    ld [sfx2_musdata_pointer+1], a
    ld a, l
    ld [sfx2_musdata_pointer], a
    ld hl, unk_cbbc
    res 0, [hl]
    jp Mus_LameEnd


jr_000_1ad3:
    ld a, [hl+]
    ld [sfx2_musdata_pointer], a
    ld h, [hl]
    ld l, a
    ld a, h
    ld [sfx2_musdata_pointer+1], a
    jp Jump_000_19c7


jr_000_1ae0:
    ld a, [hl+]
    ld [unk_cbbe], a
    ldh [rAUD4POLY], a
    jp Jump_000_19c7


jr_000_1ae9:
    ld a, [hl+]
    swap a
    ld [unk_cbb9], a
    jp Jump_000_19c7


jr_000_1af2:
    ld a, [hl+]
    ld [unk_cbba], a
    jp Jump_000_19c7


jr_000_1af9:
    ld a, [hl+]
    bit 3, a
    jr nz, jr_000_1b00

    and $0f

jr_000_1b00:
    ld [unk_cbbb], a
    jp Jump_000_19c7


jr_000_1b06:
    ld a, [hl+]
    jp Jump_000_19c7


jr_000_1b0a:
    ld a, [hl+]
    ld [unk_cbb1], a
    bit 7, a
    jr z, jr_000_1b14

    cpl
    inc a

jr_000_1b14:
    ld [unk_cbb2], a
    xor a
    ld [unk_cbb6], a
    jp Jump_000_19c7


Jump_000_1b1e:
    ld a, [hl+]
    ld [unk_cbb3], a
    jp Jump_000_19c7


Jump_000_1b25:
    ld a, [hl+]
    ld [unk_cbb5], a
    jp Jump_000_19c7


Jump_000_1b2c:
    inc hl
    jp Jump_000_19c7


Jump_000_1b30:
    ld hl, unk_cb2e
    res 5, [hl]
    ld a, [unk_cb8d]
    ldh [rAUD4POLY], a
    ld a, [unk_cb8c]
    ld d, a
    ldh a, [rAUDTERM]
    and $77
    or d
    ldh [rAUDTERM], a
    jp Mus_LameEnd


Jump_000_1b48:
    ld a, [unk_cbb1]
    and a
    jp z, Mus_LameEnd

    ld a, [unk_cbb4]
    and a
    jr z, jr_000_1b5c

    dec a
    ld [unk_cbb4], a
    jp Mus_LameEnd


jr_000_1b5c:
    ld a, [unk_cbb5]
    swap a
    ld d, a
    and $0f
    ld [unk_cbb8], a
    ld a, d
    and $f0
    ld d, a
    ld a, [unk_cbb7]
    add d
    ld [unk_cbb7], a
    ld a, [unk_cbb8]
    adc $00
    ld [unk_cbb8], a
    ld a, [unk_cbb8]
    ld d, a
    ld a, [unk_cbb0]
    bit 7, a
    jr nz, jr_000_1bab

    ld a, [unk_cbae]
    add d
    ld [unk_cbae], a
    ld a, [unk_cbaf]
    adc $00
    ld [unk_cbaf], a
    ld a, [unk_cbb6]
    add d
    ld [unk_cbb6], a
    ld d, a
    ld a, [unk_cbb2]
    sub d
    bit 7, a
    jr z, jr_000_1bd1

    ld a, $ff
    ld [unk_cbb0], a
    jr jr_000_1bd1

jr_000_1bab:
    ld a, [unk_cbae]
    sub d
    ld [unk_cbae], a
    ld a, [unk_cbaf]
    sbc $00
    ld [unk_cbaf], a
    ld a, [unk_cbb6]
    sub d
    ld [unk_cbb6], a
    ld d, a
    ld a, [unk_cbb2]
    cpl
    inc a
    sub d
    bit 7, a
    jr nz, jr_000_1bd1

    ld a, $01
    ld [unk_cbb0], a

jr_000_1bd1:
    ld a, [unk_cbae]
    ldh [rAUD4POLY], a
    ld a, [unk_cbaf]
    ldh [rAUD4GO], a

Mus_LameEnd:
    ;reload the stored bank
    ;this was overwritten with mus_bank
    pop af
    ld [rROMB0], a
    ld [store_bank], a

    ;if !unk_cb2e.7, jump
    ld hl, unk_cb2e
    bit 7, [hl]
    jr z, Mus_EndFromTimer_I
    ;else, reset and re-enable timer

    res 7, [hl]

    ld hl, rIE
    set IEB_TIMER, [hl]

    ret

Mus_EndFromTimer_I:
    pop hl
    pop de
    pop af
    reti

; the table used for note values
;about 8 available octaves before values start plateuing.
;c-2 through b-9/c-10 exclusive
pitch_table:
    rept $c
    dw $0040
    endr

    dw $0040,$008B,$00F6,$015B,$01BB,$0215,$026A,$02BA,$0306,$034D,$0391,$03D0

    dw $040C,$0445,$047B,$04AD,$04DD,$050A,$0535
    percussion_pitch 5, 5, 1, 5 ;dw $055D
    dw                                                 $0583,$05A6,$05C8,$05E8

    dw $0606,$0622,$063D,$0656,$066E,$0685,$069A,$06AE,$06C1,$06D3,$06E4,$06F4

    percussion_pitch 7, 0, 0, 3 ;dw $0703
    dw       $0711,$071E,$072B,$0737,$0742,$074D,$0757,$0760
    percussion_pitch 7, 6, 1, 1 ;dw $0769
    dw                                                             $0772,$077A

    dw $0781,$0788,$078F,$0795,$079B,$07A1,$07A6,$07AB,$07B0,$07B4,$07B9,$07BD
    dw $07C0,$07C4,$07C7,$07CA,$07CD,$07D0,$07D3,$07D5,$07D8,$07DA,$07DC,$07DE
    dw $07E0,$07E2,$07E3,$07E5,$07E6,$07E8,$07E9,$07EA,$07EC,$07ED,$07EE,$07EF
    dw $07F0,$07F1,$07F1,$07F2,$07F3,$07F4,$07F4,$07F5,$07F6,$07F6,$07F7,$07F7

    rept $25
    dw $07F8
    endr
;055D, 0703 and 0769 are also used for percussion.
;... when they have 0x30 unused/duplicate entires. okay man

;percussion_pitch_table:
;    percussion_pitch 5, 5, 1, 5 ;standard snare
;    percussion_pitch 7, 0, 0, 3 ;standard hat
;    percussion_pitch 7, 6, 1, 1 ;standard crash? sharp.

;    percussion_pitch X, 6, 0, 6 ; roughly F-4 in trackerboy
;    percussion_pitch X, 6, 0, 4 ; roughly G-4 in trackerboy
;    percussion_pitch X, 6, 0, 3 ; roughly A-4 in trackerboy
;    percussion_pitch X, 6, 0, 2 ; roughly A#-4 in trackerboy


SFX_Unk1:
    db $FE,$DC
    db $FD,$77
    db $FC,$00
    db $F3,$06
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F2,$11
    db $F6,$0E
    db $24,$30,$30
    db $F2,$10
    db $F6,$0C
    db $25,$30,$30
    db $F2,$01
    db $F6,$0A
    db $26,$30,$30
    db $F2,$11
    db $F6,$08
    db $27,$30,$30
    db $F2,$10
    db $F6,$06
    db $28,$30,$30
    db $F2,$01
    db $F6,$04
    db $29,$30,$30
    db $F2,$11
    db $F6,$02
    db $2A,$30,$30
    db $81

SFX_Unk2:
    db $FE,$DC
    db $FD,$00
    db $FC,$00
    db $F3,$02
    db $FB,$7F
    db $FA,$00
    db $F9,$40
    db $F8,$00
    db $F2,$11
    db $F6,$0E
    db $32,$06,$06
    db $F6,$0D
    db $32,$30,$30
    db $F6,$08
    db $32,$30,$30
    db $81

SFX_Unk3:
    db $FE,$DC
    db $FD,$00
    db $FC,$00
    db $F3,$04
    db $FB,$32
    db $FA,$00
    db $F9,$DC
    db $F8,$00
    db $F2,$11
    db $F6,$0E
    db $23,$08,$08
    db $F6,$09
    db $23,$10,$10
    db $81

SFX_Unk4:
    db $FE,$DC
    db $FD,$00
    db $FC,$80
    db $F3,$05
    db $FB,$7F
    db $FA,$00
    db $F9,$78
    db $F8,$00
    db $F6,$0E
    db $30,$0C,$0C
    db $F6,$0B
    db $30,$0C,$0C
    db $F6,$05
    db $30,$0C,$0C
    db $81

SFX_Unk5:
    db $FE,$DC
    db $FD,$00
    db $FC,$80
    db $F3,$05
    db $FB,$7F
    db $FA,$00
    db $F9,$78
    db $F8,$00
    db $F6,$0D
    db $30,$0C,$0C
    db $F6,$09
    db $30,$0C,$0C
    db $F6,$04
    db $30,$0C,$0C
    db $81

SFX_Unk6:
    db $FE,$DC
    db $FD,$00
    db $FC,$02
    db $F3,$01
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F2,$11
    db $F2,$11
    db $F6,$0E
    db $3C,$06,$06
    db $F6,$09
    db $F2,$10
    db $3C,$06,$06
    db $F2,$11
    db $F6,$0E
    db $43,$06,$06
    db $F2,$01
    db $F6,$09
    db $43,$06,$06
    db $81

SFX_Unk7:
    db $FC,$80
    db $3C,$0C,$0C
    db $3E,$0C,$0C
    db $40,$0C,$0C
    db $41,$0C,$0C
    db $3E,$0C,$0C
    db $3C,$0C,$0C
    db $80,$03,$03
    db $81

SFX_Unk8:
    db $FE,$DC
    db $F3,$01
    db $FB,$DC
    db $FA,$00
    db $F9,$DC
    db $F8,$00
    db $F6,$0E
    db $1F,$0C,$0C
    db $F6,$06
    db $1F,$0C,$0C
    db $81

SFX_Unk9:
    db $FE,$DC
    db $F3,$01
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F6,$0D
    db $1F,$08,$04
    db $F6,$0B
    db $1F,$08,$04
    db $81

SFX_UnkA:
    db $FE,$DC
    db $FD,$00
    db $FC,$80
    db $F3,$01
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F2,$11
    db $F6,$0E
    db $41,$08,$08
    db $48,$08,$08
    db $F6,$0D
    db $4D,$30,$30
    db $81

SFX_UnkB:
    db $FE,$DC
    db $FD,$00
    db $FC,$00
    db $F3,$00
    db $FB,$50
    db $FA,$00
    db $F9,$78
    db $F8,$00
    db $F2,$11
    db $F6,$04
    db $18,$08,$08
    db $F6,$0E
    db $1F,$18,$18
    db $F6,$03
    db $18,$08,$08
    db $F6,$0B
    db $20,$18,$18
    db $F6,$02
    db $18,$08,$08
    db $F6,$09
    db $21,$0C,$0C
    db $F6,$05
    db $18,$08,$08
    db $22,$0C,$0C
    db $F6,$03
    db $18,$08,$08
    db $23,$0C,$0C
    db $F6,$01
    db $18,$08,$08
    db $24,$0C,$0C
    db $81

SFX_UnkC:
    db $FE,$DC
    db $FD,$00
    db $FC,$C0
    db $F3,$02
    db $FB,$DC
    db $FA,$00
    db $F9,$DC
    db $F8,$00
    db $F2,$11
    db $F6,$0E
    db $28,$06,$06
    db $F6,$0A
    db $28,$06,$06
    db $F6,$0B
    db $28,$06,$06
    db $F6,$07
    db $28,$18,$18
    db $81

SFX_UnkD:
    db $FC,$00
    db $0C,$06,$06
    db $0E,$03,$03
    db $11,$06,$06
    db $10,$06,$06
    db $0C,$06,$06
    db $0E,$03,$03
    db $11,$06,$06
    db $10,$06,$06
    db $80,$0C,$0C
    db $0C,$06,$06
    db $0E,$03,$03
    db $11,$06,$06
    db $0C,$06,$06
    db $0C,$06,$06
    db $0E,$03,$03
    db $11,$06,$06
    db $0C,$06,$06
    db $80,$18,$18
    db $81

SFX_UnkE:
    db $FC,$80
    db $FC,$80
    db $0C,$0C,$0C
    db $F3,$AF
    db $0C,$60,$60
    db $80,$03,$03
    db $81

SFX_UnkF:
    db $FE,$DC
    db $FD,$00
    db $FC,$00
    db $F3,$01
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F2,$11
    db $F2,$10
    db $F6,$0E
    db $3C,$08,$08
    db $40,$08,$08
    db $F2,$11
    db $43,$08,$08
    db $43,$08,$08
    db $F2,$01
    db $48,$08,$08
    db $4C,$08,$08
    db $F2,$11
    db $F6,$0D
    db $4F,$08,$08
    db $F2,$10
    db $F6,$0A
    db $4F,$08,$08
    db $F2,$11
    db $F6,$08
    db $4F,$08,$08
    db $F2,$01
    db $F6,$04
    db $4F,$08,$08
    db $81

SFX_Unk10:
    db $FE,$DC
    db $FD,$00
    db $FC,$00
    db $F3,$01
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F2,$11
    db $F6,$0E
    db $54,$03,$03
    db $60,$03,$03
    db $F6,$0C
    db $54,$03,$03
    db $60,$03,$03
    db $81

SFX_Unk11:
    db $FE,$DC
    db $FD,$00
    db $FC,$00
    db $F3,$00
    db $F6,$0D
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F2,$11
    db $18,$02,$02
    db $19,$02,$02
    db $81

SFX_Unk12:
    db $FE,$DC
    db $F3,$02
    db $FB,$FA
    db $FA,$00
    db $F9,$FA
    db $F8,$00
    db $F6,$0E
    db $1F,$06,$03
    db $F6,$0A
    db $1F,$06,$03
    db $F6,$08
    db $1F,$06,$02
    db $F6,$04
    db $1F,$06,$02
    db $F6,$02
    db $1F,$06,$01
    db $81

SFX_Unk13:
    db $FE,$DC
    db $F3,$01
    db $FB,$F0
    db $FA,$00
    db $F9,$C8
    db $F8,$00
    db $F6,$0E
    db $1F,$06,$06
    db $F6,$0B
    db $1F,$06,$06
    db $F6,$06
    db $1F,$06,$06
    db $F6,$04
    db $1F,$06,$06
    db $81

SFX_Unk14:
    db $FE,$DC
    db $FD,$00
    db $FC,$C0
    db $F3,$04
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F2,$11
    db $80,$0C,$0C
    db $F2,$11
    db $F6,$0E
    db $43,$06,$06
    db $F6,$07
    db $43,$06,$06
    db $F6,$0E
    db $48,$06,$06
    db $F6,$07
    db $48,$06,$06
    db $F6,$0E
    db $4A,$06,$06
    db $F6,$07
    db $4A,$06,$06
    db $F6,$0E
    db $4F,$06,$06
    db $F6,$07
    db $4F,$06,$06
    db $F6,$0E
    db $4A,$06,$06
    db $F6,$07
    db $4A,$06,$06
    db $F6,$0E
    db $48,$06,$06
    db $F6,$07
    db $48,$06,$06
    db $F2,$10
    db $F6,$0A
    db $43,$06,$06
    db $F6,$05
    db $43,$06,$06
    db $F6,$0A
    db $48,$06,$06
    db $F6,$05
    db $48,$06,$06
    db $F6,$0A
    db $4A,$06,$06
    db $F6,$05
    db $4A,$06,$06
    db $F6,$0A
    db $4F,$06,$06
    db $F6,$05
    db $4F,$06,$06
    db $F6,$0A
    db $4A,$06,$06
    db $F6,$05
    db $4A,$06,$06
    db $F6,$0A
    db $48,$06,$06
    db $F6,$05
    db $48,$06,$06
    db $F2,$01
    db $F6,$07
    db $43,$06,$06
    db $F6,$03
    db $43,$06,$06
    db $F6,$07
    db $48,$06,$06
    db $F6,$03
    db $48,$06,$06
    db $F6,$07
    db $4A,$06,$06
    db $F6,$03
    db $4A,$06,$06
    db $F6,$07
    db $4F,$06,$06
    db $F6,$03
    db $4F,$06,$06
    db $F6,$07
    db $4A,$06,$06
    db $F6,$03
    db $4A,$06,$06
    db $F6,$07
    db $48,$06,$06
    db $F6,$03
    db $48,$06,$06
    db $F2,$11
    db $F6,$05
    db $43,$06,$06
    db $F6,$02
    db $43,$06,$06
    db $F6,$05
    db $48,$06,$06
    db $F6,$02
    db $48,$06,$06
    db $F6,$04
    db $4A,$06,$06
    db $F6,$02
    db $4A,$06,$06
    db $F6,$04
    db $4F,$06,$06
    db $F6,$02
    db $4F,$06,$06
    db $F6,$03
    db $4A,$06,$06
    db $F6,$01
    db $4A,$06,$06
    db $F6,$02
    db $48,$06,$06
    db $F6,$01
    db $48,$06,$06
    db $81

SFX_Unk15:
    db $FE,$DC
    db $F3,$02
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F2,$88
    db $F6,$0C
    db $24,$06,$03
    db $F6,$08
    db $24,$06,$04
    db $F6,$02
    db $24,$06,$04
    db $81

SFX_Unk16:
    db $FE,$DC
    db $F3,$01
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F6,$0F
    db $24,$0C,$01
    db $81

;stage 1 boss platforms appear
SFX_Unk17:
    db $FE,$DC
    db $F3,$06
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F6,$0E
    db $39,$03,$03
    db $F6,$0B
    db $39,$03,$03
    db $F6,$08
    db $39,$03,$03
    db $F6,$0E
    db $39,$06,$06
    db $F6,$0C
    db $39,$06,$06
    db $F6,$0A
    db $39,$06,$06
    db $F6,$08
    db $39,$0C,$0C
    db $F6,$06
    db $39,$0C,$0C
    db $F6,$03
    db $39,$06,$06
    db $F6,$01
    db $39,$06,$06
    db $81

SFX_Unk18:
    db $FE,$DC
    db $FD,$00
    db $FC,$00
    db $F3,$01
    db $F6,$0B
    db $FB,$C8
    db $FA,$00
    db $F9,$C8
    db $F8,$00
    db $F2,$11
    db $F6,$0E
    db $24,$08,$08
    db $F6,$0C
    db $30,$08,$08
    db $F6,$0A
    db $3C,$08,$08
    db $81

SFX_Title_Cursor:
    music_cmd_tempo $DC
    music_cmd_p1sweep 0
    music_cmd_p1lenduty 1, 0
    music_cmd_fade 0, 1, 0
    music_cmd_unk 0, 0
    music_cmd_unk2 0
    music_cmd_unk3 0
    music_cmd_detune 0
    music_cmd_pan 1, 1
    music_cmd_p1envvol $E, 0, 0
    music_cmd_play $43, $03, $03
    music_cmd_play $48, $03, $03
    music_cmd_end

SFX_Title_Select:
    db $FE,$DC
    db $FD,$00
    db $FC,$C0
    db $F3,$01
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F2,$11
    db $F6,$0E
    db $3C,$03,$03
    db $F6,$08
    db $3C,$03,$03
    db $F6,$0E
    db $3E,$03,$03
    db $F6,$08
    db $3E,$03,$03
    db $F6,$0C
    db $40,$03,$03
    db $F6,$06
    db $40,$03,$03
    db $F6,$0A
    db $43,$03,$03
    db $F6,$04
    db $43,$03,$03
    db $F2,$10
    db $F6,$08
    db $3C,$03,$03
    db $F6,$04
    db $3C,$03,$03
    db $F6,$06
    db $F2,$11
    db $3E,$03,$03
    db $F6,$03
    db $3E,$03,$03
    db $F6,$04
    db $F2,$01
    db $40,$03,$03
    db $F6,$02
    db $40,$03,$03
    db $F2,$11
    db $F6,$03
    db $43,$03,$03
    db $F6,$01
    db $43,$03,$03
    db $81

SFX_Password_EnterLetter:
    db $FE,$DC
    db $FD,$00
    db $FC,$40
    db $F3,$01
    db $FB,$00
    db $FA,$00
    db $F9,$00
    db $F8,$00
    db $F2,$11
    db $F6,$0E
    db $3C,$03,$03
    db $37,$03,$03
    db $81

Wavetable_0: ;null
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
Wavetable_1: ;inverse single sawtooth
    db $FF,$EE,$DD,$CC,$BB,$AA,$99,$88,$77,$66,$55,$44,$33,$22,$11,$00
Wavetable_2: ;triangle
    db $01,$23,$45,$67,$89,$AB,$CD,$EF,$FE,$DC,$BA,$98,$76,$54,$32,$10
Wavetable_3: ;inverse sawtooth
    db $FF,$EE,$DD,$CC,$BB,$AA,$99,$88,$77,$66,$55,$44,$33,$22,$11,$00
Wavetable_4: ;trapezoid
    db $02,$46,$8A,$CE,$EE,$EE,$EE,$EE,$EE,$EE,$EE,$EE,$EC,$A8,$64,$20
Wavetable_5: ;quadruple pulse
    db $22,$22,$DD,$DD,$22,$22,$DD,$DD,$22,$22,$DD,$DD,$22,$22,$DD,$DD
Wavetable_6: ;octuple pulse
    db $22,$DD,$22,$DD,$22,$DD,$22,$DD,$22,$DD,$22,$DD,$22,$DD,$22,$DD
Wavetable_7: ;saw+pulse
    db $02,$35,$68,$9B,$00,$00,$44,$44,$00,$00,$44,$44,$00,$00,$44,$44
Wavetable_8: ;square
    db $06,$66,$66,$66,$66,$66,$66,$66,$AA,$AA,$AA,$AA,$AA,$AA,$AA,$A0
Wavetable_9: ;pulse triangle
    db $08,$9A,$BC,$DE,$FE,$ED,$CB,$A9,$87,$65,$43,$21,$01,$23,$45,$67
Wavetable_10: ;inverse sawtooth
    db $88,$77,$66,$55,$44,$33,$22,$11,$FF,$EE,$DD,$CC,$BB,$AA,$99,$88

;bc is an actor
Call_000_22e6:
    ;if ACTOR_unke.7 not set, jump
    get_actor_value ACTOR_unke
    bit 7, a
    jr z, jr_000_22ff

    ;flip all of a
    cpl

    ;a++
    inc a

    ld hl, ACTOR_speed
    add hl, bc
    ld [hl], a

    ld a, $18
    ld hl, ACTOR_direction
    add hl, bc
    ld [hl], a

    jr jr_000_230b

jr_000_22ff:
    ld hl, ACTOR_speed
    add hl, bc
    ld [hl], a

    ld a, 8
    ld hl, ACTOR_direction
    add hl, bc
    ld [hl], a

jr_000_230b:
    SWAP_AND_CALL MOVE_ACTOR
    ld hl, $000f
    add hl, bc
    ld e, [hl]
    inc hl
    ld d, [hl]
    ld hl, $0011
    add hl, bc
    ld a, [hl]
    inc hl
    ld h, [hl]
    ld l, a
    add hl, de
    ld a, h
    ld d, l
    ld hl, $000f
    add hl, bc
    ld [hl], d
    inc hl
    ld [hl], a
    bit 7, a
    jr nz, jr_000_233e

    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $10
    ld hl, $0007
    add hl, bc
    ld [hl], a
    jr jr_000_234c

jr_000_233e:
    cpl
    inc a
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $00
    ld hl, $0007
    add hl, bc
    ld [hl], a

jr_000_234c:
    ld hl, $0006
    add hl, bc
    ld a, [hl]
    cp $20
    jr c, jr_000_235c

    ld a, $1f
    ld hl, $0006
    add hl, bc
    ld [hl], a

jr_000_235c:
    SWAP_AND_CALL MOVE_ACTOR
    ret


Call_000_2365:
    ld hl, $000e
    add hl, bc
    ld a, [hl]
    bit 7, a
    jr z, jr_000_237e

    cpl
    inc a
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    jr jr_000_238a

jr_000_237e:
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a

jr_000_238a:
    SWAP_AND_CALL MOVE_ACTOR
    ret


Call_000_2393:
    ld hl, $000f
    add hl, bc
    ld e, [hl]
    inc hl
    ld d, [hl]
    ld hl, $0011
    add hl, bc
    ld a, [hl]
    inc hl
    ld h, [hl]
    ld l, a
    add hl, de
    ld a, h
    ld d, l
    ld hl, $000f
    add hl, bc
    ld [hl], d
    inc hl
    ld [hl], a
    bit 7, a
    jr nz, jr_000_23c5

    cp $20
    jr c, jr_000_23b7

    ld a, $1f
    ld [hl], a

jr_000_23b7:
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $10
    ld hl, $0007
    add hl, bc
    ld [hl], a
    jr jr_000_23d3

jr_000_23c5:
    cpl
    inc a
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $00
    ld hl, $0007
    add hl, bc
    ld [hl], a

jr_000_23d3:
    ld hl, $0006
    add hl, bc
    ld a, [hl]
    cp $20
    jr c, jr_000_23e3

    ld a, $1f
    ld hl, $0006
    add hl, bc
    ld [hl], a

jr_000_23e3:
    SWAP_AND_CALL MOVE_ACTOR
    ret

;starts actor clean up
;moves $380 bytes
StartActorCleanup:
    ld bc, MAX_ACTORS * ACTOR_sizeof
    ld hl, actors

    .loop:
    xor a
    ld [hl+], a
    dec bc
    ld a, b
    or c
    jr nz, .loop

    ret

;the same as StartActorCleanup but clears index 0 and index 2-X
;basically, skips chalvo :)
StartActorCleanup_PreservePlayer:
    ld hl, actors
    call FreeActor

    ld bc, (MAX_ACTORS-2) * ACTOR_sizeof
    ld hl, actors+(2*ACTOR_sizeof)

    .loop:
    xor a
    ld [hl+], a
    dec bc
    ld a, b
    or c
    jr nz, .loop

    ret

;add to tile queue?
AddTileToQueue:
    push hl
    push af

    ;if unk_cbbf == $80, jump
    ld a, [unk_cbbf]
    cp $80
    jr z, .do_nothing
    ;else

    ;hl <- pointer from unk_cbc2
    ld a, [unk_cbc2]
    ld l, a
    ld a, [unk_cbc2+1]
    ld h, a

    ;insert vram address
    ld [hl], e
    inc hl
    ld [hl], d
    inc hl

    ;get tile and insert
    pop af
    ld [hl+], a
    inc hl

    ;store a again
    push af

    ;???
    res 1, h

    ;store current tile queue to ram pointer
    ld a, l
    ld [unk_cbc2], a
    ld a, h
    ld [unk_cbc2+1], a

    ;request another queue draw by setting unk_cbbf to 1
    ld hl, unk_cbbf
    inc [hl]

    ;;couldnt .do_nothing be moved before this pop??? what is the logic here
    pop af
    jr .skip_extra_pop

    .do_nothing:
    pop af

    .skip_extra_pop:
    pop hl
    ret


jr_000_243b:
    jr jr_000_243b

    xor a
    ld [unk_cbbf], a

    ld a, HIGH(unk_cc00)
    ld [unk_cbc0+1], a
    ld [unk_cbc2+1], a
    ret

;de == tiles
;hl == vram address

;unk_c821 == working width
;unk_c823 == working height
;fade_speed == working vram
;unk_c822 == store width
Draw_Tiles_At:
    ;get width
    ld a, [de]
    ld [unk_c821], a
    ld [unk_c822], a
    inc de

    ;get height
    ld a, [de]
    ld [unk_c823], a
    inc de

    .height_loop:
    ;fade_speed <- hl
    ld a, h
    ld [unk_c820], a
    ld a, l
    ld [fade_speed], a

    .width_loop:
    ;get tile
    ;also, prep for AddTileToQueue
    ld a, [de]
    inc de
    push de
    ld d, h
    ld e, l
    call AddTileToQueue
    ;cleanup
    pop de

    ;hl++
    inc hl

    ;unk_c821-- (width)
    ld a, [unk_c821]
    dec a
    ld [unk_c821], a

    ;if width > 0, loop
    jr nz, .width_loop
    ;else, y mover !!!

    ;unk_c823-- (height)
    ld a, [unk_c823]
    dec a
    ;if height == 0, end
    jr z, .end
    ;else keep going
    ld [unk_c823], a

    ;refresh width
    ld a, [unk_c822]
    ld [unk_c821], a

    ;refresh vram
    ld a, [unk_c820]
    ld h, a
    ld a, [fade_speed]
    ld l, a
    ;shift downwards
    ld a, $20
    add l
    ld l, a
    ld a, h
    adc 0
    ld h, a

    jr .height_loop

    .end:
    ret


Call_000_2494:
    push hl
    push af
    ld a, [unk_c873]
    cp $10
    jr z, jr_000_24b8

    inc a
    ld [unk_c873], a
    dec a
    and $0f
    ld h, a
    add a
    add h
    ld hl, unk_c843
    add l
    ld l, a
    ld a, h
    adc $00
    ld h, a
    ld [hl], e
    inc hl
    ld [hl], d
    inc hl
    pop af
    ld [hl], a
    jr jr_000_24b9

jr_000_24b8:
    pop af

jr_000_24b9:
    pop hl
    ret

    LCDC_ON

    ret

    LCDC_OFF_SAFE

    ret


Call_000_24cd:
    push de
    ld a, [unk_c985]
    inc a
    ld [unk_c985], a
    ld de, whatever_this_is
    add e
    ld e, a
    ld a, d
    adc 0
    ld d, a
    ld a, [de]
    pop de
    ret

whatever_this_is:
    db $3E,$F2,$40,$04,$DA,$67,$44,$0F,$BE,$EB,$61,$FC,$68,$14,$A9,$4F
    db $9A,$B6,$59,$BB,$23,$F4,$57,$D9,$80,$DD,$0C,$06,$33,$8D,$4B,$62
    db $1B,$25,$D5,$10,$6D,$5C,$E9,$E3,$FF,$C1,$AE,$FA,$C7,$7D,$75,$F1
    db $2C,$3F,$54,$19,$7F,$B2,$21,$CE,$E5,$CA,$50,$0B,$65,$6C,$D0,$ED
    db $AC,$9D,$C8,$3B,$A6,$7E,$8A,$29,$69,$3A,$C6,$F8,$73,$9C,$83,$16
    db $36,$17,$26,$E6,$CC,$E4,$6F,$58,$51,$D2,$1F,$4A,$0E,$A4,$2E,$DC
    db $D6,$4E,$96,$E7,$F9,$60,$43,$84,$27,$E8,$B7,$88,$A5,$47,$90,$87
    db $F3,$EC,$DE,$AF,$C0,$24,$B9,$85,$2F,$5E,$FE,$86,$5A,$F6,$1E,$DF
    db $41,$5D,$8F,$1C,$94,$F7,$2B,$5F,$6E,$6B,$46,$7A,$55,$09,$A1,$32
    db $18,$89,$AD,$15,$C2,$93,$C4,$03,$4C,$63,$6A,$98,$91,$11,$00,$45
    db $1A,$22,$B4,$77,$34,$CD,$FB,$E1,$A2,$0D,$48,$C3,$01,$2A,$EF,$72
    db $C9,$CB,$70,$31,$D3,$07,$66,$0A,$EE,$38,$05,$FD,$EA,$E0,$37,$49
    db $78,$7C,$02,$53,$39,$42,$28,$AA,$8E,$B1,$AB,$71,$56,$13,$BA,$A8
    db $F5,$D1,$2D,$CF,$08,$BF,$8C,$C5,$3C,$DB,$8B,$B3,$30,$4D,$7B,$5B
    db $A3,$95,$B8,$3D,$97,$74,$1D,$35,$E2,$B5,$81,$9F,$64,$A0,$9E,$79
    db $A7,$B0,$76,$9B,$D8,$D4,$52,$20,$BC,$99,$F0,$92,$12,$BD,$82,$D7

Call_000_25e1:
    ld a, [holdTimer]
    and a
    jr nz, jr_000_2624

    ld a, [store_bank]
    push af
    ld a, $06

    SWAP_BANK

    ld a, [unk_cb28]
    ld h, a
    ld a, [unk_cb27]
    ld l, a
    ld a, [hl+]
    ld [localInputHeld], a
    ld a, [hl+]
    ld [holdTimer], a

jr_000_260c:
    ld a, h
    ld [unk_cb28], a
    ld a, l
    ld [unk_cb27], a
    pop af

    SWAP_BANK

jr_000_2624:
    ld a, [localInputHeld]
    ldh [INPUT_HOLD], a
    ld d, a
    ld a, [unk_cb29]
    cpl
    and d
    ldh [INPUT_PRESS], a
    ld a, d
    ld [unk_cb29], a
    ld hl, holdTimer
    dec [hl]
    ret


Call_000_263a:
    ld hl, unk_cb2c
    bit 1, [hl]
    jr nz, jr_000_2691

    ldh a, [INPUT_HOLD]
    ld hl, unk_cb2c
    bit 0, [hl]
    jr nz, jr_000_264f

    ld [localInputHeld], a
    set 0, [hl]

jr_000_264f:
    ld d, a
    ld a, [localInputHeld]
    ld e, a
    cp d
    jr nz, jr_000_2666

    ld a, [holdTimer]
    inc a
    ld [holdTimer], a
    jr nz, jr_000_2691

    dec a
    ld [holdTimer], a
    res 0, [hl]

jr_000_2666:
    ld a, [unk_cb28]
    ld h, a
    ld a, [unk_cb27]
    ld l, a
    ld a, e
    ld [hl+], a
    ld a, [holdTimer]
    ld [hl+], a
    ld a, h
    cp $e0
    jr nz, jr_000_2680

    ld hl, unk_cb2c
    set 1, [hl]
    jr jr_000_2691

jr_000_2680:
    ld a, h
    ld [unk_cb28], a
    ld a, l
    ld [unk_cb27], a
    ld a, d
    ld [localInputHeld], a
    ld a, $01
    ld [holdTimer], a

jr_000_2691:
    ret


Call_000_2692:
    ld a, [unk_c804]
    ld d, a
    ld a, [unk_c823]
    add d
    sub $10
    ld d, a
    and $0f
    ld [unk_c827], a
    ld a, d
    and $f0
    ld h, $00
    ld l, a
    ld a, [unk_c803]
    ld d, a
    ld a, [unk_c821]
    add d
    sub $08
    ld d, a
    and $0f
    ld [unk_c825], a
    ld a, d
    and $f0
    swap a
    ld d, $00
    ld e, a
    add hl, de
    ld de, unk_c874
    add hl, de
    ld a, [hl]
    ret


Call_000_26c7:
    push bc
    push hl
    ld b, a

jr_000_26ca:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    and a
    jr z, jr_000_26e0

    ld hl, $0020
    add hl, de
    ld d, h
    ld e, l
    ld hl, unk_c82b
    dec b
    jr nz, jr_000_26ca

    or $01

jr_000_26e0:
    pop hl
    pop bc
    ret

;Quite literally just an iteration over ACTOR_sizeof
;would this be faster as an actual iteration? or is this technically better
;hl == actor pointer
FreeActor:
    xor a
    rept ACTOR_sizeof
    ld [hl+], a
    endr
    ret

Call_000_2705:
    push af
    push de
    push hl
    ld a, [currentStage]
    ld hl, $c982
    bit 1, [hl]
    jr z, jr_000_2714

    add $09

jr_000_2714:
    add a
    add a
    add a
    ld hl, stage_pointer_list
    ld d, $00
    ld e, a
    add hl, de
    ;load pointers of stage components
    ld a, [hl+]
    ld [unk_c819], a
    ld a, [hl+]
    ld [unk_c81a], a
    ld a, [hl+]
    ld [roomPointer], a
    ld a, [hl+]
    ld [roomPointer+1], a
    ld a, [hl+]
    ld d, a
    inc hl
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    xor a
    call Call_000_0493
    pop hl
    pop de
    pop af
    ret

macro stage_entry
    dw \1, \2, BANK(\1), \3
endm

stage_pointer_list:
    stage_entry stage1_tiledefs, stage1_rooms, stage1_map
    stage_entry stage2_tiledefs, stage2_rooms, stage2_map
    stage_entry stage3_tiledefs, stage3_rooms, stage3_map
    stage_entry stage4_tiledefs, stage4_rooms, stage4_map
    stage_entry stage5_tiledefs, stage5_rooms, stage5_map
    stage_entry stage6_tiledefs, stage6_rooms, stage6_map
    stage_entry stage7_tiledefs, stage7_rooms, stage7_map
    stage_entry stage8_tiledefs, stage8_rooms, stage8_map
    stage_entry specialStage_tiledefs, specialStage_rooms, specialStage_map

stage_pointer_list_otherthing:
    stage_entry stage1_tiledefs, $4900, stage1_map
    stage_entry stage2_tiledefs, $4a00, stage2_map
    stage_entry stage3_tiledefs, $4900, stage3_map
    stage_entry stage4_tiledefs, $4b00, stage4_map
    stage_entry stage5_tiledefs, $4b00, stage5_map
    stage_entry stage6_tiledefs, $4300, stage6_map
    stage_entry stage7_tiledefs, $4900, stage7_map
    stage_entry stage8_tiledefs, $4b00, stage8_map
    stage_entry specialStage_tiledefs, $5d00, specialStage_map

;load stage theme
Load_Stage_Music:
    ld hl, $c982
    bit 0, [hl]
    jr nz, .is_one

    ld a, [currentStage]
    cp 8
    jr nz, .not_special

    ld a, $1b
    .not_special:
    call Play_Mus
    jr .end

    .is_one: ;????
    ld a, $1d
    call Play_Mus

    .end:
    ret


Call_000_27e7:
    ld a, [currentStage]
    cp $08
    jr nz, jr_000_27f0

    ld a, $07

jr_000_27f0:
    add $08
    call Play_Mus

jr_000_27f5:
    ret


Call_000_27f6:
    ;store all vars
    push af
    push bc
    push de
    push hl

    call Clear_tile_anims
    xor a

jr_000_27fe:
    ;clear
    ld [unk_c980], a
    ld [unk_c981], a

    ;if currentStage == 0, skip
    ld a, [currentStage]
    cp $08
    jr z, jr_000_2817
    ;else

    ;init stuff
    ld a, [currentPassword]

jr_000_280e:
    ld h, $00
    ld l, a
    ld de, $cb13
    add hl, de

jr_000_2815:
    ld [hl], $01

jr_000_2817:

    ;push c9ff to stack
    ld a, [store_bank]
    push af

    ;load
    ld a, [unk_ca02]

    SWAP_BANK

    ;set these to $10
    ld a, $10
    ld [unk_c82d], a
    ld a, $10
    ld [unk_c82b], a

    ;load pointer
    ld a, [roomPointer+1]
    ld b, a
    ld a, [roomPointer]
    ld c, a

    ld de, $9800

jr_000_2842:
    ;loop the room data
    ld a, [bc]
    inc bc
    call Call_000_294b
    jr z, jr_000_2879

    push de

    ld h, $00
    ld l, a
    add hl, hl
    ld d, h
    ld e, l
    add hl, hl
    add hl, de
    ld a, [unk_c81a]
    ld d, a
    ld a, [unk_c819]
    ld e, a
    add hl, de
    pop de
    ld a, [hl+]
    cp $ff
    jr z, jr_000_2879

    inc hl
    ld a, [hl+]
    ld [de], a
    inc de
    ld a, [hl+]
    ld [de], a
    inc de
    push de
    ld a, e
    add $1e
    ld e, a
    ld a, d
    adc $00
    ld d, a
    ld a, [hl+]
    ld [de], a
    inc de
    ld a, [hl+]
    ld [de], a
    pop de
    jr jr_000_288e

jr_000_2879:
    ld a, $ff
    ld [de], a
    inc de
    ld [de], a
    inc de
    push de
    ld a, e
    add $1e
    ld e, a
    ld a, d
    adc $00
    ld d, a
    ld a, $ff
    ld [de], a
    inc de
    ld [de], a
    pop de

jr_000_288e:
    ld hl, unk_c82b
    dec [hl]
    jr nz, jr_000_2842

    ld hl, unk_c82d
    dec [hl]
    jr z, jr_000_28a9

    ld a, $10
    ld [unk_c82b], a
    ld a, e
    add $20
    ld e, a
    ld a, d
    adc $00
    ld d, a
    jr jr_000_2842

jr_000_28a9:
    ld a, $10
    ld [unk_c82d], a
    ld a, $10
    ld [unk_c82b], a
    ld a, [roomPointer+1]
    ld b, a
    ld a, [roomPointer]
    ld c, a
    ld de, unk_c874

jr_000_28be:
    ld a, [bc]
    call Call_000_2a0c
    ld [de], a
    push de
    ld h, $00
    ld l, a
    add hl, hl
    ld d, h
    ld e, l
    add hl, hl
    add hl, de
    ld a, [unk_c81a]
    ld d, a
    ld a, [unk_c819]
    ld e, a
    add hl, de
    pop de
    ld a, [hl]
    cp $ff
    jr nz, jr_000_28e2

    call Call_000_2ab3
    jr z, jr_000_28e2

    xor a
    ld [de], a

jr_000_28e2:
    inc bc
    inc de
    ld hl, unk_c82b
    dec [hl]
    jr nz, jr_000_28be

    ld a, $10
    ld [unk_c82b], a
    ld hl, unk_c82d
    dec [hl]
    jr nz, jr_000_28be

    pop af

    SWAP_BANK

    ld hl, unk_c983
    bit 2, [hl]
    jr z, jr_000_2946

    ld a, [store_bank]
    push af
    ld a, $1f

    SWAP_BANK

    ld a, [currentStage]
    add a
    add a
    ld d, a
    ld e, $00
    ld hl, $5000
    add hl, de
    ld de, $9800
    ld bc, $0400
    call copy
    pop af

    SWAP_BANK

jr_000_2946:
    pop hl
    pop de
    pop bc
    pop af
    ret


Call_000_294b:
    push af
    push hl
    cp $20
    jp z, Jump_000_29e1

    cp $0c
    jp z, Jump_000_29ea

    ld hl, levelDiamondsBitFlag
    cp $13
    jr z, jr_000_2993

    cp $14
    jr z, jr_000_2999

    cp $15
    jr z, jr_000_299f

    cp $16
    jr z, jr_000_29a5

    cp $17
    jr z, jr_000_29ab

    ld hl, levelLivesBitFlag
    cp $27
    jr z, jr_000_29b1

    cp $47
    jr z, jr_000_29b7

    cp $48
    jr z, jr_000_29bd

    cp $49
    jr z, jr_000_29c3

    cp $4a
    jr z, jr_000_29c9

    cp $4b
    jr z, jr_000_29cf

    cp $4c
    jr z, jr_000_29d5

    cp $4d
    jr z, jr_000_29db

    jr jr_000_2a03

jr_000_2993:
    bit 0, [hl]
    jr nz, jr_000_29f4

    jr jr_000_29f8

jr_000_2999:
    bit 1, [hl]
    jr nz, jr_000_29f4

    jr jr_000_29f8

jr_000_299f:
    bit 2, [hl]
    jr nz, jr_000_29f4

    jr jr_000_29f8

jr_000_29a5:
    bit 3, [hl]
    jr nz, jr_000_29f4

    jr jr_000_29f8

jr_000_29ab:
    bit 4, [hl]
    jr nz, jr_000_29f4

    jr jr_000_29f8

jr_000_29b1:
    bit 0, [hl]
    jr nz, jr_000_29f4

    jr jr_000_2a03

jr_000_29b7:
    bit 1, [hl]
    jr nz, jr_000_29f4

    jr jr_000_2a03

jr_000_29bd:
    bit 2, [hl]
    jr nz, jr_000_29f4

    jr jr_000_2a03

jr_000_29c3:
    bit 3, [hl]
    jr nz, jr_000_29f4

    jr jr_000_2a03

jr_000_29c9:
    bit 4, [hl]
    jr nz, jr_000_29f4

    jr jr_000_2a03

jr_000_29cf:
    bit 5, [hl]
    jr nz, jr_000_29f4

    jr jr_000_2a03

jr_000_29d5:
    bit 6, [hl]
    jr nz, jr_000_29f4

    jr jr_000_2a03

jr_000_29db:
    bit 7, [hl]
    jr nz, jr_000_29f4

    jr jr_000_2a03

Jump_000_29e1:
    ld a, [diamonds]
    cp $05
    jr z, jr_000_29f4

    jr jr_000_2a03

Jump_000_29ea:
    ld a, $80
    ld hl, $06f6
    call Call_000_0593
    jr jr_000_2a03

jr_000_29f4:
    pop hl
    pop af
    xor a
    ret


jr_000_29f8:
    ld a, $80
    ld hl, $0716
    call Call_000_0593
    ld [unk_c976], a

jr_000_2a03:
    pop hl
    pop af
    push de
    ld d, a
    or $01
    ld a, d
    pop de
    ret


Call_000_2a0c:
    push af
    push hl
    cp $20
    jp z, Jump_000_2a9d

    ld hl, levelDiamondsBitFlag
    cp $13
    jr z, jr_000_2a4f

    cp $14
    jr z, jr_000_2a55

    cp $15
    jr z, jr_000_2a5b

    cp $16
    jr z, jr_000_2a61

    cp $17
    jr z, jr_000_2a67

    ld hl, levelLivesBitFlag
    cp $27
    jr z, jr_000_2a6d

    cp $47
    jr z, jr_000_2a73

    cp $48
    jr z, jr_000_2a79

    cp $49
    jr z, jr_000_2a7f

    cp $4a
    jr z, jr_000_2a85

    cp $4b
    jr z, jr_000_2a8b

    cp $4c
    jr z, jr_000_2a91

    cp $4d
    jr z, jr_000_2a97

    jr jr_000_2aaa

jr_000_2a4f:
    bit 0, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a55:
    bit 1, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a5b:
    bit 2, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a61:
    bit 3, [hl]

Jump_000_2a63:
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a67:
    bit 4, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a6d:
    bit 0, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a73:
    bit 1, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a79:
    bit 2, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a7f:
    bit 3, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a85:
    bit 4, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a8b:
    bit 5, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a91:
    bit 6, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2a97:
    bit 7, [hl]
    jr nz, jr_000_2aa6

    jr jr_000_2aaa

Jump_000_2a9d:
    ld a, [diamonds]
    cp $05
    jr z, jr_000_2aa6

    jr jr_000_2aaa

jr_000_2aa6:
    pop hl
    pop af
    xor a
    ret


jr_000_2aaa:
    pop hl
    pop af
    push de
    ld d, a
    or $01
    ld a, d
    pop de
    ret


Call_000_2ab3:
    push bc
    push de
    push hl
    ld a, [bc]
    push af
    ld h, d
    ld l, e
    call Call_000_2db9
    ld b, h
    ld c, l
    pop af
    cp $31
    jp z, Jump_000_2c75

    cp $2c
    jp z, Jump_000_2cf3

    push af
    cp $0e
    jr z, jr_000_2ae3

    cp $10
    jr z, jr_000_2ae3

    cp $0f
    jr z, jr_000_2ae3

    ld de, actors+(8*ACTOR_sizeof)
    ld a, [unk_c981]
    inc a
    ld [unk_c981], a
    jr jr_000_2aed

jr_000_2ae3:
    ld de, $c160

    ld a, [unk_c980]
    inc a
    ld [unk_c980], a

jr_000_2aed:
    ld a, $05
    call Call_000_26c7

Jump_000_2af2:
    ld a, $0c
    ld hl, 0
    add hl, de
    ld [hl], a

Call_000_2af9:
    ld a, b
    add $08
    ld hl, $0004
    add hl, de

Call_000_2b00:
    ld [hl], a
    ld a, c
    add $10
    ld hl, $0005
    add hl, de
    ld [hl], a
    pop af
    cp $05
    jp z, Jump_000_2b4e

    cp $06
    jp z, Jump_000_2b5f

    cp $07
    jp z, Jump_000_2b70

    cp $21
    jp z, Jump_000_2b8f

    cp $22
    jp z, Jump_000_2bae

    cp $23
    jp z, Jump_000_2bcd

    cp $24
    jp z, Jump_000_2bec

    cp $25
    jp z, Jump_000_2c0b

    cp $0e
    jp z, Jump_000_2c2a

    cp $0f
    jp z, Jump_000_2c3b

    cp $10
    jp z, Jump_000_2c53

    cp $26
    jp z, Jump_000_2c64

    ld h, d
    ld l, e
    call FreeActor
    jp Jump_000_2cfe


Jump_000_2b4e:
    ld a, $04
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $0a
    ld hl, $0002
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2b5f:
    ld a, $04
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $0b
    ld hl, $0002
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2b70:
    ld a, $06
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $0c
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $00
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, $30
    ld hl, $000e
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2b8f:
    ld a, $06
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $0c
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $00
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, $60
    ld hl, $000e
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2bae:
    ld a, $06
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $0c
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $00
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, $90
    ld hl, $000e
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2bcd:
    ld a, $06
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $0c
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $08
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, $30
    ld hl, $000e
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2bec:
    ld a, $06
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $0c
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $08
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, $60
    ld hl, $000e
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2c0b:
    ld a, $06
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $0c
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $08
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, $90
    ld hl, $000e
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2c2a:
    ld a, $0d
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $11
    ld hl, $0002
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2c3b:
    ld a, $0e
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $14
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $02
    ld hl, $001d
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2c53:
    ld a, $0f
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $17
    ld hl, $0002
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2c64:
    ld a, $04
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $1c
    ld hl, $0002
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2c75:
    ld a, [currentStage]
    cp $03
    jr z, jr_000_2ca0

    ld de, actors
    ld a, $2c
    ld hl, 0
    add hl, de
    ld [hl], a
    ld a, b
    add $08
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, c
    add $20
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $11
    ld hl, $0001
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


jr_000_2ca0:
    ld de, $c140
    ld a, $0c
    ld hl, 0
    add hl, de
    ld [hl], a
    ld a, b
    add $10
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, c
    add $10
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $15
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $33
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld hl, $0017
    add hl, de
    ld [hl], a
    ld a, $36
    ld hl, $0018
    add hl, de
    ld [hl], a
    ld a, $00
    ld hl, $0006
    add hl, de
    ld [hl], a
    ld a, $08
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, $08
    ld hl, $001a
    add hl, de
    ld [hl], a
    ld a, $10
    ld hl, $001b
    add hl, de
    ld [hl], a
    jp Jump_000_2cfe


Jump_000_2cf3:
    SWAP_AND_CALL whatCode
    jp Jump_000_2cfe


Jump_000_2cfe:
    or $01
    jr jr_000_2d03

    xor a

jr_000_2d03:
    pop hl
    pop de
    pop bc
    ret


Do_Load_Image:
    ;store currentStage
    ld a, [currentStage]
    push af

    ;jump if currentStage != stage_special
    cp 8
    jr nz, .skip_if_not_special
    ;act like stage 8 instead
    ld a, 7
    ld [currentStage], a
    .skip_if_not_special:

    ;store store_bank
    ld a, [store_bank]
    push af

    ;if !unk_c983.2, skip
    ld hl, unk_c983
    bit 2, [hl]
    jr z, .bit_check_2

    ld a, $16
    jr .final_skip

    .bit_check_2:
    ld a, [currentStage]
    ld hl, unk_c983
    ;if !unk_c983.0, skip
    bit 0, [hl]
    jr z, .final_skip

    add 8
    .final_skip:

    ;;;do the actual load

    ;a *= 3
    ld d, a
    add a
    add d

    ;get image_list pointer
    ld hl, image_list
    ;construct de from a
    ld d, 0
    ld e, a
    ;get actual pointer
    add hl, de
    ;image bank to unk_cb10
    ld a, [hl+]
    ld [unk_cb10], a

    SWAP_BANK

    ;image address to hl
    ld a, [hl+]
    ld h, [hl]
    ;hl to unk_cb11
    ld l, a
    ld [unk_cb11], a
    ld a, h
    ld [unk_cb11+1], a

    ;write to all 3?
    ;the game doesn't use vram_block2 though...
    ld de, _VRAM_BLOCK0
    ld bc, _SCRN0-_VRAM_BLOCK0
    call copy

    ;restore store_bank
    pop af
    SWAP_BANK

    ;restore currentStage
    pop af
    ld [currentStage], a
    ret

macro image_entry
    db BANK(\1)
    dw \1
endm

image_list:
    image_entry bank_img_stage1
    image_entry bank_img_stage2
    image_entry bank_img_stage3
    image_entry bank_img_stage4
    image_entry bank_img_stage5
    image_entry bank_img_stage6
    image_entry bank_img_stage7
    image_entry bank_img_stage8
    image_entry bank_img_stage1_boss
    image_entry bank_img_stage2_boss
    image_entry bank_img_stage3_boss
    image_entry bank_img_stage4_boss
    image_entry bank_img_stage5_boss
    image_entry bank_img_stage6_boss
    image_entry bank_img_stage7_boss
    image_entry bank_img_stage8_boss
    image_entry bank_img_levelMap
    image_entry bank_img_stageTransition
    image_entry bank_img_intro1
    image_entry bank_img_intro2
    image_entry bank_img_ending
    image_entry bank_img_jss
    image_entry bank_img_last

Call_000_2db9:
    ld de, $378c
    add hl, de
    ld a, l
    ld e, a
    and $0f
    swap a
    add $08
    ld h, a
    ld a, [unk_c803]
    cpl
    inc a
    add h
    ld h, a
    ld a, e
    and $f0
    add $10
    ld l, a
    ld a, [unk_c804]
    cpl
    inc a
    add l
    ld l, a
    ret


Call_000_2ddb:
    ld de, $378c
    add hl, de
    ld a, l
    ld d, a
    and $0f
    add a
    ld e, a
    ld a, d
    and $f0
    ld h, $00
    ld l, a
    add hl, hl
    add hl, hl
    ld a, e
    add l
    ld l, a
    ld a, h
    adc $00
    ld de, $9800
    add hl, de
    ret

;palette stuff???
;darken/lighten?

;a == type
;0 == normal -> light
;1 == light -> normal
;2 == normal -> dark
;3 or greater == dark -> normal

;d == bitflag for each (21B)

def PALFADE_NTL equ 0
def PALFADE_LTN equ 1
def PALFADE_NTD equ 2
def PALFADE_DTN equ 3
def PALFADE_CHOOSE_BG equ %001
def PALFADE_CHOOSE_OAM1 equ %010
def PALFADE_CHOOSE_OAM2 equ %100
def PALFADE_CHOOSE_ALL equ %111
Init_Pal_Fade:
    ;store a
    ld [pal_fade_type], a

    ;store d
    ld a, d
    ld [pal_fade_choices], a

    ;store 4
    ld a, 4
    ld [fade_counts], a

    ;store 0
    xor a
    ld [fade_timei], a

    ;restore a
    ld a, [pal_fade_type]

    ;if type != 0
    cp PALFADE_NTL
    jr nz, .not_zero

    ;reset these and end
    xor a
    ld [rBGP_fade], a
    ld [rOBP0_fade], a
    ld [rOBP1_fade], a
    jr .end

    .not_zero:
    ;if type != 2
    cp PALFADE_NTD
    jr nz, .not_two

    ;set these as high as possible and end
    ld a, $ff
    ld [rBGP_fade], a
    ld [rOBP0_fade], a
    ld [rOBP1_fade], a
    jr .end

    .not_two:
    ld a, [rBGP_store]
    ld [rBGP_fade], a
    ld a, [rOBP0_store]
    ld [rOBP0_fade], a
    ld a, [rOBP1_store]
    ld [rOBP1_fade], a

    ;restore d
    ld a, [pal_fade_choices]
    ld d, a

    ;restore a
    ld a, [pal_fade_type]

    ;if type != 1
    cp PALFADE_LTN
    jr nz, .not_one

    ;a = 0
    xor a
    jr .is_one

    .not_one:
    ;a = $FF
    ld a, %11111111

    .is_one:
    ;check if change bg
    bit 0, d
    jr z, .skip_bg

    ldh [rBGP], a

    .skip_bg:
    ;check if change obj1
    bit 1, d
    jr z, .skip_obj1

    ldh [rOBP0], a

    .skip_obj1:
    ;check if change obj2
    bit 2, d
    jr z, .end

    ldh [rOBP1], a

    .end:
    ret


Fade_Proc:
    ld [fade_speed], a

    ;if fade_counts == 0, return 1 (exit jr z's)
    ld a, [fade_counts]
    and a
    jp z, end_fade_proc.return_one
    ;else

    ;if fade_speed != fade_timei, jump
    ld a, [fade_speed]
    ld d, a
    ld a, [fade_timei]
    inc a
    ld [fade_timei], a
    cp d
    jp nz, end_fade_proc

    ;fade_timei = 0
    xor a
    ld [fade_timei], a

    ;fade_counts--
    ld hl, fade_counts
    dec [hl]


    ld hl, rBGP_fade
    ld de, rBGP
    ld a, [pal_fade_choices]
    bit 0, a
    call nz, do_fade_proc

    ld hl, rOBP0_fade
    ld de, rOBP0
    ld a, [pal_fade_choices]
    bit 1, a
    call nz, do_fade_proc

    ld hl, rOBP1_fade
    ld de, rOBP1
    ld a, [pal_fade_choices]
    bit 2, a
    call nz, do_fade_proc

    jr end_fade_proc

;hl = current palette data
;de = palette register
;a = pal_fade_choices
do_fade_proc:
    ;c <- register palette
    ld a, [de]
    ld c, a

    ;b <- highest intensity
    and %11000000
    ld b, a

    ;if current palette data (highest intensity)
    ; == register  palette (highest intensity), jump
    ld a, [hl]
    and %11000000
    cp b
    jr z, .skip_highest_intensity
    jr nc, .highest_intensity_is_darker

    ;make darker
    ld a, c
    sub %01000000
    ld c, a
    jr .skip_highest_intensity

    ;make brighter
    .highest_intensity_is_darker:
    ld a, c
    add %01000000
    ld c, a

    .skip_highest_intensity:
    ;load register palette
    ld a, c

    ;b <- 2nd highest intensity
    and %00110000
    ld b, a

    ;if current palette data (2nd highest intensity)
    ; == register  palette (highest intensity), jump
    ld a, [hl]
    and %00110000
    cp b
    jr z, .skip_2nd_highest_intensity
    jr nc, .highest_2nd_intensity_is_darker

    ;make darker
    ld a, c
    sub %00010000
    ld c, a
    jr .skip_2nd_highest_intensity

    ;make brighter
    .highest_2nd_intensity_is_darker:
    ld a, c
    add %00010000
    ld c, a

    .skip_2nd_highest_intensity:
    ;load register palette
    ld a, c

    ;b <- 2nd lowest intensity
    and %00001100
    ld b, a

    ;if current palette data (2nd lowest intensity)
    ; == register  palette (2nd lowest intensity), jump
    ld a, [hl]
    and %00001100
    cp b
    jr z, .skip_2nd_lowest_intensity
    jr nc, .lowest_2nd_intensity_is_darker

    ;make darker
    ld a, c
    sub %00000100
    ld c, a
    jr .skip_2nd_lowest_intensity

    ;make brighter
    .lowest_2nd_intensity_is_darker:
    ld a, c
    add %00000100
    ld c, a

    .skip_2nd_lowest_intensity:
    ;load register palette
    ld a, c

    ;b <- 2nd lowest intensity
    and %00000011
    ld b, a

    ;if current palette data (lowest intensity)
    ; == register  palette (lowest intensity), jump
    ld a, [hl]
    and %00000011
    cp b
    jr z, .skip_lowest_intensity
    jr nc, .lowest_intensity_is_darker

    ;make darker
    ld a, c
    sub %00000001
    ld c, a
    jr .skip_lowest_intensity

    ;make brighter
    .lowest_intensity_is_darker:
    ld a, c
    add %00000001
    ld c, a

    .skip_lowest_intensity:
    ld a, c
    call AddTileToQueue
    ret

end_fade_proc:
    xor a
    jr .skip_fade_set1
    .return_one:
    or 1
    .skip_fade_set1:
    ret

Call_000_2f12:
    ld [unk_c842], a
    cp $00
    jr nz, jr_000_2f1e

    ld a, [unk_c803]
    jr jr_000_2f21

jr_000_2f1e:
    ld a, [unk_c804]

jr_000_2f21:
    ld [unk_c841], a
    xor a
    ldh [rLYC], a
    ld hl, rSTAT
    set 6, [hl]
    xor a
    ldh [rIF], a
    ld de, rIE
    ld a, [de]
    set 1, a
    call AddTileToQueue
    ret

Call_000_2f39:
    ld de, rIE
    ld a, [de]
    res 1, a
    call AddTileToQueue
    ret


lcdc_i:
    di
    push af
    push de
    push hl
    ld a, [unk_c842]
    and a
    jr nz, jr_000_2f54

    ld a, [unk_c841]
    ldh [rSCX], a
    jr jr_000_2f59

jr_000_2f54:
    ld a, [unk_c841]
    ldh [rSCY], a

jr_000_2f59:
    ldh a, [rLYC]
    add $02
    cp $90
    jr c, jr_000_2f62

    xor a

jr_000_2f62:
    ldh [rLYC], a
    srl a
    ld h, 0
    ld l, a

    ld a, [unk_c840]
    ld d, a
    ld a, [unk_c83f]
    ld e, a

    add hl, de
    ld de, whatever_this_is2
    add hl, de
    ld a, [hl]
    ld d, a
    ld a, [unk_c842]
    cp $00
    jr nz, jr_000_2f88

    ld a, [unk_c803]
    add d
    ld [unk_c841], a
    jr jr_000_2f8f

jr_000_2f88:
    ld a, [unk_c804]
    add d
    ld [unk_c841], a

jr_000_2f8f:
    pop hl
    pop de
    pop af
    ei
    reti

whatever_this_is2:
db $00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$02,$02
db $02,$02,$02,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00
db $00,$00,$00,$00,$00,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FE
db $FE,$FE,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$00,$00
db $00,$00,$00,$01,$01,$01,$02,$02,$02,$03,$03,$03,$03,$03,$04,$04
db $04,$04,$04,$03,$03,$03,$03,$03,$02,$02,$02,$01,$01,$01,$00,$00
db $00,$00,$00,$FF,$FF,$FF,$FE,$FE,$FE,$FD,$FD,$FD,$FD,$FD,$FC,$FC
db $FC,$FC,$FC,$FD,$FD,$FD,$FD,$FD,$FE,$FE,$FE,$FF,$FF,$FF,$00,$00
db $00,$00,$01,$01,$02,$02,$03,$03,$04,$04,$05,$05,$05,$05,$05,$06
db $06,$06,$05,$05,$05,$05,$04,$04,$04,$03,$03,$02,$02,$01,$01,$00
db $00,$00,$FF,$FF,$FE,$FE,$FD,$FD,$FC,$FC,$FB,$FB,$FB,$FB,$FB,$FA
db $FA,$FA,$FB,$FB,$FB,$FB,$FC,$FC,$FC,$FD,$FD,$FE,$FE,$FF,$FF,$00
db $00,$00,$01,$02,$03,$03,$04,$05,$05,$06,$06,$07,$07,$07,$07,$08
db $08,$08,$07,$07,$07,$07,$06,$06,$05,$05,$04,$03,$02,$02,$01,$00
db $00,$00,$FF,$FE,$FD,$FD,$FC,$FB,$FB,$FA,$FA,$F9,$F9,$F9,$F9,$F8
db $F8,$F8,$F9,$F9,$F9,$F9,$FA,$FA,$FB,$FB,$FC,$FD,$FD,$FE,$FF,$00
db $00,$01,$02,$03,$03,$04,$05,$06,$07,$07,$08,$08,$09,$09,$09,$09
db $0A,$09,$09,$09,$09,$08,$08,$07,$06,$06,$05,$04,$03,$02,$01,$00
db $00,$FF,$FE,$FE,$FD,$FC,$FB,$FA,$F9,$F9,$F8,$F8,$F7,$F7,$F7,$F7
db $F6,$F7,$F7,$F7,$F7,$F8,$F8,$F9,$F9,$FA,$FB,$FC,$FD,$FE,$FF,$00
db $00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0A,$0B,$0B,$0B,$0B
db $0C,$0B,$0B,$0B,$0B,$0A,$09,$09,$08,$07,$06,$05,$04,$03,$02,$01
db $00,$FF,$FE,$FD,$FC,$FB,$FA,$F9,$F8,$F7,$F6,$F6,$F5,$F5,$F5,$F5
db $F4,$F5,$F5,$F5,$F5,$F6,$F7,$F7,$F8,$F9,$FA,$FB,$FC,$FD,$FE,$FF
db $00,$01,$02,$04,$05,$06,$07,$09,$0A,$0A,$0B,$0C,$0D,$0D,$0D,$0D
db $0E,$0D,$0D,$0D,$0C,$0C,$0B,$0A,$09,$08,$07,$06,$05,$03,$02,$01
db $00,$FF,$FE,$FC,$FB,$FA,$F9,$F8,$F7,$F6,$F5,$F4,$F4,$F3,$F3,$F3
db $F2,$F3,$F3,$F3,$F4,$F4,$F5,$F6,$F7,$F8,$F9,$FA,$FB,$FC,$FE,$FF
db $00,$01,$03,$04,$06,$07,$09,$0A,$0B,$0C,$0D,$0E,$0E,$0F,$0F,$0F
db $10,$0F,$0F,$0F,$0E,$0E,$0D,$0C,$0B,$0A,$08,$07,$05,$04,$02,$01
db $00,$FF,$FD,$FC,$FA,$F9,$F8,$F6,$F5,$F4,$F3,$F2,$F2,$F1,$F1,$F1
db $F0,$F1,$F1,$F1,$F2,$F2,$F3,$F4,$F5,$F6,$F8,$F9,$FA,$FC,$FD,$FF
db $00,$02,$03,$05,$07,$08,$0A,$0B,$0C,$0E,$0F,$0F,$10,$11,$11,$11
db $12,$11,$11,$11,$10,$0F,$0E,$0D,$0C,$0B,$09,$08,$06,$05,$03,$01
db $00,$FF,$FD,$FB,$F9,$F8,$F6,$F5,$F4,$F3,$F1,$F1,$F0,$EF,$EF,$EF
db $EE,$EF,$EF,$EF,$F0,$F1,$F2,$F3,$F4,$F5,$F7,$F8,$FA,$FB,$FD,$FF
db $00,$02,$04,$06,$07,$09,$0B,$0C,$0E,$0F,$10,$11,$12,$13,$13,$13
db $14,$13,$13,$13,$12,$11,$10,$0F,$0D,$0C,$0A,$09,$07,$05,$03,$01
db $00,$FE,$FC,$FB,$F9,$F7,$F5,$F4,$F2,$F1,$F0,$EF,$EE,$ED,$ED,$ED
db $EC,$ED,$ED,$ED,$EE,$EF,$F0,$F1,$F2,$F4,$F5,$F7,$F9,$FB,$FD,$FF
db $00,$02,$04,$06,$08,$0A,$0C,$0E,$0F,$11,$12,$13,$14,$15,$15,$15
db $16,$15,$15,$14,$14,$13,$12,$10,$0F,$0D,$0C,$0A,$08,$06,$04,$01
db $00,$FE,$FC,$FA,$F8,$F6,$F4,$F2,$F1,$EF,$EE,$ED,$EC,$EB,$EB,$EB
db $EA,$EB,$EB,$EB,$EC,$ED,$EE,$F0,$F1,$F3,$F4,$F6,$F8,$FA,$FC,$FE
db $00,$02,$05,$07,$09,$0B,$0D,$0F,$11,$12,$14,$15,$16,$17,$17,$17
db $18,$17,$17,$16,$16,$15,$13,$12,$10,$0F,$0D,$0B,$08,$06,$04,$02
db $00,$FE,$FC,$F9,$F7,$F5,$F3,$F1,$EF,$EE,$EC,$EB,$EA,$E9,$E9,$E9
db $E8,$E9,$E9,$EA,$EA,$EB,$ED,$EE,$F0,$F1,$F3,$F5,$F7,$FA,$FC,$FE
db $00,$02,$05,$07,$0A,$0C,$0E,$10,$12,$14,$15,$17,$18,$18,$19,$19
db $1A,$19,$19,$18,$17,$16,$15,$13,$12,$10,$0E,$0C,$09,$07,$04,$02
db $00,$FE,$FB,$F9,$F6,$F4,$F2,$F0,$EE,$EC,$EB,$EA,$E8,$E8,$E7,$E7
db $E6,$E7,$E7,$E8,$E9,$EA,$EB,$EC,$EE,$F0,$F2,$F4,$F7,$F9,$FB,$FE
db $00,$03,$05,$08,$0B,$0D,$0F,$12,$14,$15,$17,$18,$1A,$1A,$1B,$1B
db $1C,$1B,$1B,$1A,$19,$18,$17,$15,$13,$11,$0F,$0C,$0A,$07,$05,$02
db $00,$FE,$FB,$F8,$F6,$F3,$F1,$EF,$ED,$EB,$E9,$E8,$E7,$E6,$E5,$E5
db $E4,$E5,$E5,$E6,$E7,$E8,$E9,$EB,$ED,$EF,$F1,$F3,$F6,$F8,$FB,$FE
db $00,$03,$06,$09,$0B,$0E,$11,$13,$15,$17,$19,$1A,$1B,$1C,$1D,$1D
db $1E,$1D,$1D,$1C,$1B,$1A,$18,$16,$14,$12,$10,$0D,$0B,$08,$05,$02
db $00,$FD,$FA,$F8,$F5,$F2,$F0,$ED,$EB,$E9,$E7,$E6,$E5,$E4,$E3,$E3
db $E2,$E3,$E3,$E4,$E5,$E6,$E8,$E9,$EB,$EE,$F0,$F2,$F5,$F8,$FB,$FE
db $00,$03,$06,$09,$0C,$0F,$12,$14,$16,$19,$1A,$1C,$1D,$1E,$1F,$1F
db $20,$1F,$1F,$1E,$1D,$1C,$1A,$18,$16,$14,$11,$0E,$0B,$08,$05,$02
db $00,$FD,$FA,$F7,$F4,$F1,$EF,$EC,$EA,$E8,$E6,$E4,$E3,$E2,$E1,$E1
db $E0,$E1,$E1,$E2,$E3,$E4,$E6,$E8,$EA,$EC,$EF,$F1,$F4,$F7,$FA,$FD

Jump_000_3394:
    push de
    ld hl, 0
    add hl, de
    ld a, [hl]
    bit 0, a
    jp nz, Jump_000_34be

unk_routine:
    get_actor_value 4
    ld hl, unk_c803
    add [hl]
    sub 8
    ld [unk_c827], a

    get_actor_value 5
    ld hl, unk_c804
    add [hl]
    sub $10
    ld [unk_c829], a


    ld hl, $0004
    add hl, de
    ld a, [hl]
    ld hl, unk_c803
    add [hl]
    sub $08
    ld [unk_c82b], a
    ld hl, $0005
    add hl, de
    ld a, [hl]
    ld hl, unk_c804
    add [hl]
    sub $10
    ld [unk_c82d], a
    ld hl, $0002
    add hl, de
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    add hl, hl
    add hl, hl
    add hl, hl
    ld a, [store_bank]
    ld [unk_c821], a
    ld a, $03

    SWAP_BANK

    ld de, $5ef9
    add hl, de
    ld de, $0004
    add hl, de
    ld a, [hl+]
    ld [unk_c835], a
    ld a, [hl+]
    ld [unk_c836], a
    ld a, [hl+]
    ld [unk_c837], a
    ld a, [hl]
    ld [unk_c838], a
    ld hl, $0002
    add hl, bc
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    add hl, hl
    add hl, hl
    add hl, hl
    ld de, $5ef9
    add hl, de
    ld a, [hl+]
    ld [unk_c831], a
    ld a, [hl+]
    ld [unk_c831+1], a
    ld a, [hl+]
    ld [unk_c833], a
    ld a, [hl]
    ld [unk_c834], a
    ld a, [unk_c821]

    SWAP_BANK

    ld a, [unk_c827]
    ld d, a
    ld a, [unk_c831]
    add d
    ld [unk_c821], a
    ld a, [unk_c82b]
    ld d, a
    ld a, [unk_c835]
    add d
    ld d, a
    ld a, [unk_c837]
    add d
    ld [unk_c825], a
    ld d, a
    ld a, [unk_c821]
    dec a
    cp d
    jp nc, Jump_000_34be

    inc a
    ld d, a
    ld a, [unk_c833]
    add d
    ld [unk_c821], a
    ld a, [unk_c837]
    ld d, a
    ld a, [unk_c825]
    sub d
    ld d, a
    ld a, [unk_c821]
    cp d
    jp c, Jump_000_34be

    ld a, [unk_c829]
    ld d, a
    ld a, [unk_c831+1]
    add d
    ld [unk_c821], a
    ld a, [unk_c82d]
    ld d, a
    ld a, [unk_c836]
    add d
    ld d, a
    ld a, [unk_c838]
    add d
    ld [unk_c825], a
    ld d, a
    ld a, [unk_c821]
    dec a
    cp d
    jp nc, Jump_000_34be

    inc a
    ld d, a
    ld a, [unk_c834]
    add d
    ld [unk_c821], a
    ld a, [unk_c838]
    ld d, a
    ld a, [unk_c825]
    sub d
    ld d, a
    ld a, [unk_c821]
    cp d
    jp c, Jump_000_34be

    or $01
    jr jr_000_34bf

Jump_000_34be:
    xor a

jr_000_34bf:
    pop de
    ret


Interpret_AnimSet:
    ld [fade_speed], a

    ld a, [store_bank]
    ld [unk_c821], a

    ld a, 3
    SWAP_BANK

    ;if actor.ACTOR_unka == actor.ACTOR_unkd, jump
    get_actor_value ACTOR_unka
    ld hl, ACTOR_unkd
    add hl, bc
    cp [hl]
    jr z, .dont_reset
    ;else,

    ;actor.ACTOR_unkd = actor.ACTOR_unka
    ld [hl], a
    ;actor.ACTOR_unkc = 0
    xor a
    ld hl, ACTOR_unkc
    add hl, bc
    ld [hl], a
    ;actor.ACTOR_unkb = 0
    ld hl, ACTOR_unkb
    add hl, bc
    ld [hl], a

    .dont_reset:
    ;if actor.ACTOR_unkc == 0, skip
    get_actor_value ACTOR_unkc
    and a
    jr z, .skip
    ;else, jump
    jp .finish

    .skip:
    ;hl = fade_speed * 2
    ld a, [fade_speed]
    ld h, 0
    ld l, a
    add hl, hl

    ;de <- animation set from unkAnimPointers
    ld de, unkAnimPointers
    add hl, de
    ld e, [hl]
    inc hl
    ld d, [hl]

    ;hl <- actor.ACTOR_unka * 2
    get_actor_value ACTOR_unka
    ld h, 0
    ld l, a
    add hl, hl

    ;get animation from animation set
    add hl, de
    ld e, [hl]
    inc hl
    ld d, [hl]

    ;unk_c831 <- de
    ld a, d
    ld [unk_c831+1], a
    ld a, e
    ld [unk_c831], a

    ;hl <- actor.ACTOR_unkb * 4
    get_actor_value ACTOR_unkb
    ld h, 0
    ld l, a
    add hl, hl
    add hl, hl

    ;get animation command from animation
    add hl, de
    ld a, [hl]

    ;if isn't ANIM_COMMAND_STOP, jump
    cp ANIM_COMMAND_STOP
    jr nz, .no_stop
    ;else, stop

    ld a, [unk_c821]
    SWAP_BANK

    or 1
    jp .end

    .no_stop:
    ;if isn't ANIM_COMMAND_LOOP, jump
    cp ANIM_COMMAND_LOOP
    jr nz, .no_loop
    ;else, loop

    ;get loop frame
    inc hl
    inc hl
    ld a, [hl]

    ;actor.ACTOR_unkb = loop frame
    ld hl, ACTOR_unkb
    add hl, bc
    ld [hl], a

    ;hl <- loop frame * 4
    ld h, 0
    ld l, a
    add hl, hl
    add hl, hl

    ;de <- unk_c831
    ld a, [unk_c831+1]
    ld d, a
    ld a, [unk_c831]
    ld e, a

    ;set hl to the correct frame
    add hl, de

    .no_loop:
    ;apply the frame

    ;de <- hl
    ld d, h
    ld e, l

    set_actor_value ACTOR_unkc, [de]

    ;de += 2
    inc de
    inc de

    ;actor.ACTOR_framedef = [de]
    ld hl, ACTOR_framedef
    add hl, bc
    ld a, [de]
    ld [hl+], a
    ;actor.ACTOR_unk = [de] (hi)
    inc de
    ld a, [de]
    ld [hl+], a

    inc de ;why

    ;actor.ACTOR_unkb++
    ld hl, ACTOR_unkb
    add hl, bc
    inc [hl]

    .finish:
    ld a, [unk_c821]
    SWAP_BANK

    ;actor.ACTOR_unkc--
    ld hl, ACTOR_unkc
    add hl, bc
    dec [hl]
    xor a

    .end:
    ret


do_scene_jmptbl:
    ld a, [sceneState]
    ld de, .jump_table_default
    push de
    rst $00
    .jumplist:
    dw sceneState0_logo_init
    dw sceneState1_init
    dw sceneState2_title_init
    dw sceneState3_inputpassword_init
    dw sceneState4_init
    dw sceneState5_init
    dw sceneState6_init
    dw sceneState7_init
    dw sceneState8_init
    dw sceneState9_soundtest_init
    dw sceneState10_init
    dw sceneState11_init
    dw sceneState12_init
    dw sceneState13_doIntro_init
    dw sceneState14_init
    .jump_table_default:
    ret

;logo
sceneState0_logo_init:
    SWAP_AND_CALL sceneState0_logo_proc
    ret

sceneState1_init:
    ld a, [store_bank]
    push af

    ld a, [unk_c803]
    push af

    ld a, [unk_c804]
    push af

    xor a
    ld [unk_c803], a
    ld [unk_c804], a

    ;fill screen
    ld a, BANK(Fill_SCRN0)
    SWAP_BANK
    call Fill_SCRN0

    ;load image
    ld a, BANK(bank_img_stageTransition2)
    SWAP_BANK
    ld hl, bank_img_stageTransition2
    ld de, _VRAM_BLOCK0
    ld bc, _VRAM_BLOCK2-_VRAM_BLOCK0
    call copy

    ;show continue
    ld a, BANK(ShowContinue)
    SWAP_BANK
    call ShowContinue

    cp $00
    jr nz, .jr_000_3647

    ld a, $05
    ld [playerLives], a
    pop af
    ld [unk_c804], a
    pop af
    ld [unk_c803], a
    pop af

    SWAP_BANK

    ld a, $07
    ld [sceneState], a
    xor a
    ld [procState], a
    ret


    .jr_000_3647:
    ;clear scrn0
    ld a, BANK(Fill_SCRN0)
    SWAP_BANK
    call Fill_SCRN0

    ;load stage transition gfx
    ld a, BANK(bank_img_stageTransition)
    SWAP_BANK
    ld hl, bank_img_stageTransition
    ld de, _VRAM_BLOCK0
    ld bc, _VRAM_BLOCK2-_VRAM_BLOCK0
    call copy

    ld a, BANK(ShowGameOver)
    SWAP_BANK
    call ShowGameOver

    pop af
    ld [unk_c804], a

    pop af
    ld [unk_c803], a

    pop af
    SWAP_BANK

    ld a, $02
    ld [sceneState], a

    xor a
    ld [procState], a

    ret

;title
sceneState2_title_init:
    ;store current bank
    ld a, [store_bank]
    push af

    ;clear ram stuff
    xor a
    ld [unk_c803], a
    ld [unk_c804], a
    ld [menu_roll_lastinput], a
    ld [menu_roll_waittime], a
    ld [menu_roll_delay], a
    ld [titleDemoTimer], a
    ld [titleDemoTimer+1], a

    ;fill scrn0 with ff
    ld a, BANK(Fill_SCRN0)
    SWAP_BANK
    call Fill_SCRN0

    ;load title img
    ld a, BANK(bank_img_title)
    SWAP_BANK
    ld hl, bank_img_title
    ld de, _VRAM_BLOCK0
    ld bc, _VRAM_BLOCK2-_VRAM_BLOCK0 ;size
    call copy

    ;run title_init
    ld a, BANK(Title_Init)
    SWAP_BANK
    call Title_Init

    ;pop current bank & load
    pop af
    SWAP_BANK

    ;if !demoing, go to title_menu_progress
    ld a, [demoing]
    and a
    jr z, .title_menu_progress
    ;else, go to sceneState 14, procsState 0

    ld a, 14
    ld [sceneState], a
    xor a
    ld [procState], a
    ret

    .title_menu_progress:
    ;if last choice == 1, jump
    ld a, c
    or a
    jr nz, .title_goto_password
    ;else, goto intro cutscene
    ld a, 0
    ld [currentStage], a

    ld a, 5
    ld [playerLives], a

    ld a, 13
    ld [sceneState], a

    xor a
    ld [procState], a
    ret

    .title_goto_password:
    ld a, 3
    ld [sceneState], a

    xor a
    ld [procState], a

    ret

sceneState3_inputpassword_init:
    xor a
    ld [unk_c803], a
    ld [unk_c804], a

    ;clear _SCRN0
    ld a, BANK(Fill_SCRN0)
    SWAP_BANK
    call Fill_SCRN0

    ;load bank_img_password into vram
    ld a, BANK(bank_img_password)
    SWAP_BANK
    ld hl, bank_img_password
    ld de, _VRAM_BLOCK0
    ld bc, _VRAM_BLOCK2-_VRAM_BLOCK0
    call copy

    ld a, BANK(PasswordEntry_Init)
    SWAP_BANK
    call PasswordEntry_Init

    ;if password is valid, jump
    or a
    jr z, .password_is_valid
    ;else, leave back to title

    ld a, 2
    ld [sceneState], a
    xor a
    ld [procState], a

    ret

    .password_is_valid:
    ld a, 7
    ld [sceneState], a
    xor a
    ld [procState], a

    ret

sceneState4_init:
    ld a, [store_bank]
    push af

    ld a, [unk_c803]
    push af

    ld a, [unk_c804]
    push af

    xor a
    ld [unk_c803], a
    ld [unk_c804], a

    ld a, BANK(Fill_SCRN0)
    SWAP_BANK
    call Fill_SCRN0

    ld a, BANK(bank_img_password)
    SWAP_BANK
    ld hl, bank_img_password
    ld de, _VRAM_BLOCK0
    ld bc, _VRAM_BLOCK2-_VRAM_BLOCK0
    call copy

    ld a, BANK(jr_001_719d)
    SWAP_BANK
    call jr_001_719d

    pop af
    ld [unk_c804], a

    pop af
    ld [unk_c803], a

    pop af
    SWAP_BANK

    ld a, $07
    ld [sceneState], a

    xor a
    ld [procState], a

    ret


Do_WorldMap:
    ;if currentStage == 9 (Special Stage), return
    ld a, [currentStage]
    cp 8
    ret z

    ;fill scrn0
    ld a, BANK(Fill_SCRN0)
    SWAP_BANK
    call Fill_SCRN0

    ;copy bank_img_worldMap
    ld a, BANK(bank_img_worldMap)
    SWAP_BANK
    ld hl, bank_img_worldMap
    ld de, _VRAM_BLOCK0
    ld bc, _VRAM_BLOCK2-_VRAM_BLOCK0
    call copy

    ;show world map
    ld a, BANK(ShowWorldMap)
    SWAP_BANK
    call ShowWorldMap

    ;turn lcdcf_on
    ld a, LCDCF_ON | LCDCF_BLK01 | LCDCF_BGON
    ldh [rLCDC], a

    ret


sceneState5_init:
    SWAP_AND_CALL b5_root
    ret


sceneState6_init:
    xor a
    ld [unk_c803], a
    ld [unk_c804], a

    ld a, BANK(Fill_SCRN0)
    SWAP_BANK
    call Fill_SCRN0

    ld a, BANK(bank_img_font)
    SWAP_BANK
    ld hl, bank_img_font
    ld de, _VRAM_BLOCK0
    ld bc, _VRAM_BLOCK2-_VRAM_BLOCK0
    call copy

    ld a, BANK(StartCredits)
    SWAP_BANK
    call StartCredits

    ld a, $02
    ld [sceneState], a

    xor a
    ld [procState], a

    ret

sceneState7_init:
    ld a, [store_bank]
    push af
    ld a, [unk_c803]
    push af
    ld a, [unk_c804]
    push af

    ;?
    xor a
    ld [unk_c803], a
    ld [unk_c804], a

    call Do_WorldMap

    xor a
    ld [unk_c803], a
    ld [unk_c804], a

    ld a, BANK(Fill_SCRN0)
    SWAP_BANK
    call Fill_SCRN0

    ld a, BANK(bank_img_stageTransition)
    SWAP_BANK
    ld hl, bank_img_stageTransition
    ld de, _VRAM_BLOCK0
    ld bc, _VRAM_BLOCK2-_VRAM_BLOCK0
    call copy

    ld a, BANK(ShowStageScreen)
    SWAP_BANK
    ld a, $18
    call Play_Mus
    call ShowStageScreen

    pop af
    ld [unk_c804], a

    pop af
    ld [unk_c803], a

    pop af
    SWAP_BANK

    ld a, $08
    ld [sceneState], a

    xor a
    ld [procState], a

    ret


    ret


sceneState8_init:
    ld a, [procState]
    ld de, unkjumptable_default
    push de
    rst $00
unkjumptable:
    dw unkjumptable_1
    dw unkjumptable_2
unkjumptable_default:
    ret

unkjumptable_1:
    LCDC_OFF_SAFE

    ld a, [demoing]
    and a
    jr nz, jr_000_39a0

    xor a
    ld [titleDemoTimer], a
    ld [titleDemoTimer+1], a
    ld [unk_cb29], a
    ld a, $00
    ld [holdTimer], a
    ld hl, $d000
    ld a, h
    ld [unk_cb28], a
    ld a, l
    ld [unk_cb27], a
    ld hl, unk_cb2c
    res 1, [hl]

jr_000_39a0:
    ld a, [procState]
    inc a
    ld [procState], a
    ret

unkjumptable_2:
    xor a
    ld [unk_c983], a
    call Do_Load_Image

    LCDC_ON

    ld a, $0a
    ld [sceneState], a

    xor a
    ld [procState], a
    ret


sceneState9_soundtest_init:
    SWAP_AND_CALL Soundtest_Menu
    ret


sceneState10_init:
    SWAP_AND_CALL Game_Jumptable
    ret

sceneState11_init:
    push af
    push bc
    push de
    push hl
    ld a, [store_bank]
    push af
    ld a, [unk_c803]
    push af
    ld a, [unk_c804]
    push af
    ld a, [unk_cb2e]
    push af
    call Call_000_0a65
    push hl
    push af
    ld hl, SFX_Unk6
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    xor a
    ld [unk_c998], a

jr_000_39f9:
    call Call_000_3a63
    or a
    jr nz, jr_000_3a07

    call Call_000_3ab7
    or a
    jr nz, jr_000_3a07

    jr jr_000_39f9

jr_000_3a07:
    call Call_000_3a3c
    ld a, $0a
    ld [sceneState], a

    ld a, PADF_START
    ldh [INPUT_HOLD], a

    pop af
    bit 1, a
    jr z, jr_000_3a1b

    call Call_000_0a79

jr_000_3a1b:
    pop af
    ld [unk_c804], a

    pop af
    ld [unk_c803], a

    ld a, LCDCF_ON | LCDCF_WIN9C00 | LCDCF_BLK01 | LCDCF_OBJON | LCDCF_BGON
    ldh [rLCDC], a

    pop af

    SWAP_BANK

    pop hl
    pop de
    pop bc
    pop af
    ret


Call_000_3a3c:
    call Call_000_3afd
    ld a, [unk_cb11]
    ld l, a
    ld a, [unk_cb11+1]
    ld h, a
    ld a, [unk_cb10]

    SWAP_BANK

    ld de, $8000
    ld bc, $1000
    call copy
    ret


Call_000_3a63:
    ld a, $01
    ld [sceneState], a
    call Call_000_3afd

    ;load gfx
    ld a, BANK(bank_img_levelMap)
    SWAP_BANK
    ld hl, bank_img_levelMap
    ld de, _VRAM_BLOCK0
    ld bc, _VRAM_BLOCK2-_VRAM_BLOCK0
    call copy

    ;load tiles
    ld de, _SCRN1
    ld hl, levelmap_bgTiles
    call Draw_EntireScreenTiles

    ;draw map
    call Call_000_3b4e

    call Call_000_3bd2
    call Call_000_3be9
    call Call_000_3bfc

    ld a, LCDCF_ON | LCDCF_WIN9C00 | LCDCF_BLK01 | LCDCF_BG9C00 | LCDCF_BGON
    ldh [rLCDC], a

jr_000_3aa1:
    call Call_000_3b21
    bit 3, a
    jr nz, jr_000_3ab6

    bit 0, a
    jr nz, jr_000_3aae

    jr jr_000_3aa1

jr_000_3aae:
    ld a, [currentStage]
    cp $08
    jr z, jr_000_3aa1

    xor a

jr_000_3ab6:
    ret


Call_000_3ab7:
    ld a, $02
    ld [sceneState], a
    call Call_000_3afd

    ld a, BANK(bank_img_worldMap)
    SWAP_BANK
    ld hl, bank_img_worldMap
    ld de, _VRAM_BLOCK0
    ld bc, _VRAM_BLOCK2-_VRAM_BLOCK0
    call copy

    ld a, BANK(ShowWorldMap)
    SWAP_BANK
    call ShowWorldMap

    ;set lcdc
    ld a, LCDCF_ON | LCDCF_BLK01 | LCDCF_BG9C00 | LCDCF_BGON
    ldh [rLCDC], a

    ;set palette
    ld a, %00011110
    ldh [rBGP], a
    ld [rBGP_store], a

    xor a
    ret


Call_000_3afd:
    ldh a, [rLY]
    cp $91
    jr nc, jr_000_3b06

    nop
    jr Call_000_3afd

jr_000_3b06:
    xor a
    ldh [rLCDC], a

    ;fill scrn1 with ff
    ld a, $ff
    ld hl, _SCRN1
    ld bc, _SRAM-_SCRN1
    .jr_000_3b11:
    ld a, $ff
    ld [hl+], a
    dec bc
    ld a, b
    or c
    jr nz, .jr_000_3b11

    xor a
    ld [unk_c803], a
    ld [unk_c804], a

    ret


Call_000_3b21:
    call Call_000_3c43
    call CheckPad
    ld a, [unk_c803]
    ld [unk_c805], a
    ld [unk_c807], a
    ld a, [unk_c804]
    ld [unk_c806], a
    ld [unk_c808], a
    ld hl, unk_ffa1
    set 0, [hl]
    halt

jr_000_3b3f:
    call Music_Player
    ld hl, unk_ffa1
    bit 1, [hl]
    jr z, jr_000_3b3f

    res 1, [hl]
    ldh a, [INPUT_PRESS]
    ret


Call_000_3b4e:
    ld a, [currentStage]
    swap a
    ld hl, levelmap_roomtable
    ld b, $00
    ld c, a
    add hl, bc
    push hl
    pop de
    ld hl, unk_c983
    bit 0, [hl]
    jr nz, jr_000_3b6a

    ld hl, unk_c983
    bit 2, [hl]
    jr z, jr_000_3b74

jr_000_3b6a:
    ld de, $0101
    ld hl, $61cf
    call Draw_Thing
    ret


jr_000_3b74:
    ld a, [currentStage]
    cp $08
    jr z, jr_000_3b86

    ld a, [currentPassword]
    ld l, a
    ld h, $00
    add hl, de
    bit 7, [hl]
    jr z, jr_000_3b90

jr_000_3b86:
    ld de, $0101
    ld hl, $624a
    call Draw_Thing
    ret


jr_000_3b90:
    ld b, $00
    ld hl, $cb13

jr_000_3b95:
    ld a, [de]
    inc de
    inc a
    ret z

    dec a
    bit 7, a
    jr z, jr_000_3ba1

    inc hl
    jr jr_000_3b95

jr_000_3ba1:
    ld c, a
    ld a, [hl+]
    or a
    jr z, DoMapSquare_Dither

DoMapSquare_White:
    push hl
    push de
    sla c
    ld hl, levelmap_tilemap_xylut
    add hl, bc

    ld a, [hl+]
    ld d, a
    ld a, [hl]
    ld e, a

    ld hl, levelmap_whiteSquareTiles
    call Draw_Thing
    pop de
    pop hl
    jr jr_000_3b95

DoMapSquare_Dither:
    push hl
    push de
    sla c
    ld hl, levelmap_tilemap_xylut
    add hl, bc

    ld a, [hl+]
    ld d, a
    ld a, [hl]
    ld e, a

    ld hl, levelmap_ditherSquareTiles
    call Draw_Thing
    pop de
    pop hl
    jr jr_000_3b95

Call_000_3bd2:
    ld a, [currentStage]
    ld b, $00
    rlca
    ld c, a
    ld hl, $3de5
    add hl, bc
    ld a, [hl+]
    ld e, a
    ld d, [hl]
    push de
    pop hl
    ld de, $0f06
    call Draw_Thing
    ret


Call_000_3be9:
    ld a, [diamonds]
    ld de, $010c
    ld hl, $61ad

jr_000_3bf2:
    or a
    ret z

    call Draw_Thing
    inc d
    inc d
    dec a
    jr jr_000_3bf2

Call_000_3bfc:
    ld a, [playerLives]
    dec a
    cp $64
    jr c, jr_000_3c06

    ld a, $63

jr_000_3c06:
    ld b, $00

jr_000_3c08:
    sub $0a
    inc b
    jr nc, jr_000_3c08

    add $0a
    dec b
    ld l, b
    ld h, $00
    ld e, a
    ld d, $00
    ld a, h
    or l
    jr z, jr_000_3c2e

    push de
    sla l
    ld de, levelmap_tilepointers
    add hl, de
    ld a, [hl+]
    ld c, a
    ld a, [hl]
    ld b, a
    push bc
    pop hl
    ld de, $0d0b
    call Draw_Thing
    pop de

jr_000_3c2e:
    push de
    pop hl
    sla l
    ld de, levelmap_tilepointers
    add hl, de
    ld a, [hl+]
    ld c, a
    ld a, [hl]
    ld b, a
    push bc
    pop hl
    ld de, (16 << 8) | 11
    call Draw_Thing
    ret


Call_000_3c43:
    ld a, [sceneState]
    cp $02
    jr z, jr_000_3c75

    ld hl, hidden_room_list

jr_000_3c4d:
    ld a, [currentStage]
    cp [hl]
    jr nz, jr_000_3c5a

    ld a, [currentPassword]
    inc hl
    cp [hl]
    ret z

    dec hl

jr_000_3c5a:
    ld a, [unk_c983]
    bit 0, a
    ret nz

    ld a, [unk_c983]
    bit 2, a
    ret nz

    ld a, [currentStage]
    cp $08
    ret z

    inc hl
    inc hl
    ld a, $ff
    cp [hl]
    jr z, jr_000_3c75

    jr jr_000_3c4d

jr_000_3c75:
    ld a, [sceneState]
    cp $01
    jp nz, Jump_000_3cc4

    ld a, [unk_c998]
    cp $08
    jr z, jr_000_3c89

    inc a
    ld [unk_c998], a
    ret


jr_000_3c89:
    xor a
    ld [unk_c998], a
    ld a, [unk_c999]
    inc a
    and $01
    ld [unk_c999], a
    jr z, jr_000_3c9d

    ld hl, levelmap_ditherSquareTiles
    jr jr_000_3ca0

jr_000_3c9d:
    ld hl, levelmap_whiteSquareTiles

jr_000_3ca0:
    push hl
    ld b, $00
    ld a, [currentPassword]
    ld c, a
    ld hl, levelmap_roomtable
    ld d, $00
    ld a, [currentStage]
    swap a
    ld e, a
    add hl, de
    add hl, bc
    ld a, [hl]
    ld hl, levelmap_tilemap_xylut
    rlca
    ld c, a
    add hl, bc
    ld a, [hl+]
    ld d, a
    ld a, [hl]
    ld e, a
    pop hl
    call Draw_Thing
    ret


Jump_000_3cc4:
    ld a, [unk_c998]
    cp $08
    jr z, jr_000_3cd0

    inc a
    ld [unk_c998], a
    ret


jr_000_3cd0:
    xor a
    ld [unk_c998], a
    ld a, [unk_c999]
    inc a
    and $01
    ld [unk_c999], a
    jr z, jr_000_3ce4

    ld hl, 0
    jr jr_000_3ce7

jr_000_3ce4:
    ld hl, $0002

jr_000_3ce7:
    push hl
    ld b, $00
    ld a, [currentStage]
    rlca
    ld c, a
    ld hl, unused_levelmap_tilemap_xylut
    add hl, bc
    ld d, [hl]
    inc hl
    ld e, [hl]
    sla c
    ld hl, unused_levelmap_tilepointers
    add hl, bc
    push hl
    pop bc
    pop hl
    add hl, bc
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    call Draw_Thing
    ret

;these are the map tiles for each stage on the small map view
;ordered by room id
levelmap_roomtable:
    db 13, 12, 14, 8, 9, 10, 4, 5, 6, 0
    db $80,$FF,$FF,$FF,$FF,$FF
    db 2, 1, 0, 6, 5, 4, 10, 9, 8, 13, 12
    db $80,$80,$80,$80,$FF
    db 4, 0, 8, 1, 5, 9, 2, 6, 10, 3, 7, 11
    db $80,$FF,$FF,$FF
    db 0, 1, 2, 4, 5, 6, 8, 9, 10, 12, 13, 14
    db $80,$FF,$FF,$FF
    db 5, 0, 1, 2, 4, 6, 8, 9, 10, 12, 13, 14
    db $80,$80,$FF,$FF
    db 9, 8, 10, 11, 4, 5, 6, 7, 0, 1, 2, 3
    db $80,$80,$FF,$FF
    db 14, 13, 15, 9, 10, 11, 5, 6, 7, 1, 2, 3
    db $80,$80,$FF,$FF
    db 7, 3, 11, 2, 6, 10, 1, 5, 9, 0, 4, 8
    db $80,$FF,$FF,$FF

;hidden rooms
;rooms that arent the boss room that hide the map
;basically just the bonus rooms
hidden_room_list:
    db 1,13
    db 1,12
    db 4,12
    db 5,12
    db 6,12
    db $FF,$FF

;these are the tiles on the small map view
;x,y
levelmap_tilemap_xylut:
    db 1, 1 ;0, 0
    db 4, 1 ;1, 0
    db 7, 1 ;2, 0
    db 10, 1 ;3, 0
    db 1, 4 ;0, 1
    db 4, 4 ;1, 1
    db 7, 4 ;2, 1
    db 10, 4 ;3, 1
    db 1, 7 ;0, 2
    db 4, 7 ;1, 2
    db 7, 7 ;2, 2
    db 10, 7 ;3, 2
    db 1, 10 ;0, 3
    db 4, 10 ;1, 3
    db 7, 10 ;2, 3
    db 10, 10 ;3, 3

unused_levelmap_tilemap_xylut:
    db 1, 12
    db 7, 11
    db 13, 12
    db 15, 8
    db 9, 7
    db 3, 8
    db 2, 4
    db 8, 2

;bro???
unused_levelmap_tilepointers:
    dw unusedLevelMap_1Tiles
    dw unusedLevelMap_1darkTiles
    dw unusedLevelMap_2Tiles
    dw unusedLevelMap_2darkTiles
    dw unusedLevelMap_3Tiles
    dw unusedLevelMap_3darkTiles
    dw unusedLevelMap_4Tiles
    dw unusedLevelMap_4darkTiles
    dw unusedLevelMap_5Tiles
    dw unusedLevelMap_5darkTiles
    dw unusedLevelMap_6Tiles
    dw unusedLevelMap_6darkTiles
    dw unusedLevelMap_7Tiles
    dw unusedLevelMap_7darkTiles
    dw unusedLevelMap_8Tiles
    dw unusedLevelMap_8darkTiles

;the actual numbers
levelmap_tilepointers:
    dw levelmap_0Tiles
    dw levelmap_1Tiles
    dw levelmap_2Tiles
    dw levelmap_3Tiles
    dw levelmap_4Tiles
    dw levelmap_5Tiles
    dw levelmap_6Tiles
    dw levelmap_7Tiles
    dw levelmap_8Tiles
    dw levelmap_9Tiles

sceneState12_init:
    SWAP_AND_CALL jr_005_4c60
    ret

sceneState13_doIntro_init:
    ld a, [procState]
    cp 3
    jp c, .normal_proc

    cp 10
    jp c, .can_skip

    cp 13
    jp c, .normal_proc

    cp 19
    jp nc, .normal_proc

    .can_skip:
    ldh a, [INPUT_HOLD]
    and PADF_START | PADF_A
    jr z, .normal_proc

    ld a, 19
    ld [procState], a

    .normal_proc:
    SWAP_AND_CALL do_intro_cutscene
    ret

sceneState14_init:
    SWAP_AND_CALL jr_005_7431
    ret

unk_thing_thing:
    db 4, 2
    db $CA,$CB,$CC,$CD
    db $8E,$8F,$CE,$CF

    db 4, 2
    db $FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF

    db 4, 2
    db $FF,$FF,$FF,$FF
    db $F2,$F3,$F3,$F4

    db 4, 2
    db $FF,$FF,$FF,$FF
    db $F5,$F6,$F6,$F7

    db 4, 2
    db $F2,$F3,$F3,$F4
    db $F5,$F6,$F6,$F7

    ;exits???
    db $0A,$FF,$FF,$0A
    db $FF,$00,$0A,$01
    db $00,$0A,$01,$01
    db $00,$FF,$FF,$00
    db $FF,$00,$00,$01
    db $00,$00,$01,$01
    db $05,$01,$00,$05
    db $01,$01,$05,$02
    db $01,$05,$02,$02
    db $05,$FE,$FE,$05
    db $FE,$FF,$05,$FF
    db $FF,$05,$FF,$00