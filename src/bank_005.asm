SECTION "ROM Bank $005", ROMX[$4000], BANK[5]

b5_root:
    ld a, [procState]
    ld de, .jumptable_default
    push de
    rst $00

.jumptable:
    dw table_entry1
    dw jr_005_4058
    dw jr_005_40f4
    dw jr_005_4103
    dw Jump_005_430d
    dw Jump_005_432e
    dw Jump_005_4363
    dw Jump_005_436b
    dw Jump_005_4479
    dw Jump_005_449a
    dw Jump_005_4511
    dw Jump_005_4519
    dw Jump_005_4522
    dw jr_005_405d
    dw jr_005_405d
    dw jr_005_405d
    dw jr_005_405d
.jumptable_default:
    ret


table_entry1:
    xor a
    ld [playerState], a
    ld [levelDiamondsBitFlag], a
    ld [diamonds], a
    ld [chalvoPosCheckpointX], a
    ld [unk_c983], a
    ld b, $10
    ld hl, $cb13

jr_005_4040:
    ld [hl+], a
    dec b
    jr nz, jr_005_4040

    call StartActorCleanup

    LCDC_OFF_SAFE

    ld a, [procState]
    inc a
    ld [procState], a
    ret


jr_005_4058:
    ld a, $14
    ld [currentStage], a
jr_005_405d:
    call Do_Load_Image
    ld hl, $46e6
    ld de, $9800
    ld bc, $0400
    call copy
    ld a, $58
    ld [unk_c803], a
    ld a, $00
    ld [unk_c804], a
    ld de, $c120
    ld a, $01
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $03
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $2c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $aa
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, $6e
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $01
    ld hl, $001e
    add hl, de
    ld [hl], a
    ld hl, $0000
    add hl, de
    ld hl, $0011
    add hl, de
    ld [hl], $60
    inc hl
    ld [hl], $00
    xor a
    ld hl, $000f
    add hl, de
    ld [hl+], a
    ld [hl], $01
    ld a, $fc
    ld hl, $000e
    add hl, de
    ld [hl], a
    ld de, $c140
    ld a, $02
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $58
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, $00
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $04
    ld hl, $001e
    add hl, de
    ld [hl], a

    ld a, PALFADE_LTN
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    LCDC_ON

    ld a, [procState]
    inc a
    ld [procState], a
    ret


jr_005_40f4:
    ld a, $04
    call Fade_Proc
    jr z, jr_005_4102

    ld a, [procState]
    inc a
    ld [procState], a

jr_005_4102:
    ret

jr_005_4103:
    SWAP_AND_CALL Jump_005_46b7

    ret


jr_005_410c:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, unkjmptable5_default
    push de
    rst $00
unkjmptable5:
    dw jr_005_405d
    dw unkjmptable5_1
    dw jr_005_413c
    dw jr_005_418e
    dw Jump_005_41d2
unkjmptable5_default:
    ret

unkjmptable5_1:
    ld hl, $001e
    add hl, bc
    inc [hl]
    ld a, $10
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, $04
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $04
    ld hl, $0016
    add hl, bc
    ld [hl], a
    ret


jr_005_413c:
    call Call_000_22e6
    call Call_005_41ea
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $8e
    jp c, Jump_005_4153

    ld a, $f6
    ld hl, $0010
    add hl, bc
    ld [hl], a

Jump_005_4153:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $60
    jp nc, Jump_005_418d

    xor a
    ld hl, $000e
    add hl, bc
    ld [hl], a

    ld hl, $001e
    add hl, bc
    ld a, [hl]

    inc a
    ld hl, $001e
    add hl, bc
    ld [hl], a

    ld a, $07
    ld hl, $0015
    add hl, bc
    ld [hl], a

    ld a, $10
    ld hl, $0017
    add hl, bc
    ld [hl], a

    ld de, $c140
    ld a, $05
    ld hl, $001e
    add hl, de
    ld [hl], a

    ld a, $08
    ld hl, $0015
    add hl, de
    ld [hl], a

Jump_005_418d:
    ret

jr_005_418e:
    call Call_005_4208
    call Call_000_22e6
    call Call_005_41ea
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $8e
    jp c, Jump_005_41d1

    ld hl, $0015
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    cp $01
    jp nz, Jump_005_41b7

    ld de, $c140
    ld hl, $001e
    add hl, de
    ld a, [hl]
    inc a
    ld [hl], a

Jump_005_41b7:
    ld hl, $0015
    add hl, bc
    ld a, [hl]
    cp $00
    jp nz, Jump_005_41ca

    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    jr Jump_005_41d1

Jump_005_41ca:
    ld a, $f6
    ld hl, $0010
    add hl, bc
    ld [hl], a

Jump_005_41d1:
    ret


Jump_005_41d2:
    call Call_000_22e6
    call Call_005_41ea
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $b4
    jp c, Jump_005_41e9

    ld a, [procState]
    inc a
    ld [procState], a

Jump_005_41e9:
    ret


Call_005_41ea:
    ld hl, $000f
    add hl, bc
    ld a, [hl+]
    bit 7, [hl]
    jr z, jr_005_41fe

    ld hl, $0002
    add hl, bc
    ld [hl], $03
    inc hl
    ld [hl], $00
    jr jr_005_4207

jr_005_41fe:
    ld hl, $0002
    add hl, bc
    ld [hl], $04
    inc hl
    ld [hl], $00

jr_005_4207:
    ret


Call_005_4208:
    ld hl, $0016
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_424e

    ld a, $0c
    ld hl, $0016
    add hl, bc
    ld [hl], a
    ld de, $c180
    ld a, $0a
    call Call_000_26c7
    jp nz, Jump_005_424e

    ld a, $80
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, $4c
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $02
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $01
    ld hl, $001e
    add hl, de
    ld [hl], a
    ld a, $03
    ld hl, $000a
    add hl, de
    ld [hl], a
    ld a, $ff
    ld hl, $000d
    add hl, de
    ld [hl], a

Jump_005_424e:
    ret


Jump_005_424f:
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld d, a
    call Call_000_24cd
    and $3f
    add d
    ld [hl], a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld d, a
    call Call_000_24cd
    and $1f
    add d
    ld [hl], a
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, $04
    ld hl, $0006
    add hl, bc
    ld [hl], a
    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    ret


Jump_005_428b:
    ld a, $0c
    ld hl, $0000
    add hl, bc
    ld [hl], a

    SWAP_AND_CALL MOVE_ACTOR

    xor a
    call Interpret_AnimSet
    jr z, jr_005_42ab

    xor a
    ld hl, $0001
    add hl, bc
    ld [hl], a
    ld hl, $0000
    add hl, bc
    ld [hl], a

jr_005_42ab:
    ret


jr_005_42ac:
    ret


jr_005_42ad:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, unkjmptable4_default
    push de
    rst $00
unkjmptable4:
    dw jr_005_405d
    dw Jump_005_424f
    dw Jump_005_428b
    dw jr_005_42ac
    dw jr_005_42c8
    dw jr_005_42cb
    dw Jump_005_42f0
    dw Jump_005_430c
unkjmptable4_default:
    ret


jr_005_42c8:
    jr Jump_005_42e7
    ret


jr_005_42cb:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    ld hl, $0015
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_42e7

    ld a, $10
    ld [hl], a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $10
    ld [hl], a

Jump_005_42e7:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [unk_c803], a
    ret


Jump_005_42f0:
    ld de, $c120
    ld a, $fc
    ld hl, $000e
    add hl, de
    ld [hl], a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_42e7

    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ret


Jump_005_430c:
    ret


Jump_005_430d:
    xor a
    ld [playerState], a
    ld [levelDiamondsBitFlag], a
    ld [diamonds], a
    ld [chalvoPosCheckpointX], a
    call StartActorCleanup

    LCDC_OFF_SAFE

    ld a, [procState]
    inc a
    ld [procState], a
    ret


Jump_005_432e:
    ld hl, unk5_tiles2
    ld de, _SCRN0
    call Draw_EntireScreenTiles

    ld a, $00
    ld [unk_c803], a
    ld a, [procState]
    inc a
    ld [procState], a
    ld de, $c120
    ld a, $03
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $01
    ld hl, $001e
    add hl, de
    ld [hl], a
    ld a, $30
    ld hl, $0015
    add hl, de
    ld [hl], a

    LCDC_ON

    ret

Jump_005_4363:
    ld a, [procState]
    inc a
    ld [procState], a
    ret

Jump_005_436b:
    SWAP_AND_CALL Jump_005_46b7
    ret

Jump_005_4374:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, unkjmptable3_default
    push de
    rst $00
unkjmptable3:
    dw jr_005_405d
    dw Jump_005_4389
    dw Jump_005_43b0
    dw jr_005_4467
    dw Jump_005_444e
unkjmptable3_default:
    ret


Jump_005_4389:
    ld hl, $0015
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_43af

    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ld a, $03
    ld hl, $0016
    add hl, bc
    ld [hl], a
    ld a, $3c
    ld hl, $0015
    add hl, bc
    ld [hl], a
    ld a, $0a
    ld hl, $0017
    add hl, bc
    ld [hl], a

Jump_005_43af:
    ret


Jump_005_43b0:
    ld hl, $0015
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_43d8

    ld a, $3c
    ld [hl], a
    ld hl, $0016
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_43d8

    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ld a, $78
    ld hl, $0015
    add hl, bc
    ld [hl], a
    jp Jump_005_444d


Jump_005_43d8:
    ld hl, $0017
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_444d

    ld a, $0a
    ld [hl], a
    ld de, $c180
    ld a, $0a
    call Call_000_26c7
    jp nz, Jump_005_444d

    ld a, $03
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $04
    ld hl, $001e
    add hl, de
    ld [hl], a
    ld a, $03
    ld hl, $000a
    add hl, de
    ld [hl], a
    ld a, $ff
    ld hl, $000d
    add hl, de
    ld [hl], a
    ld a, $4b
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, $49
    ld hl, $0005
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $1f
    push bc
    ld b, a
    ld hl, $0004
    add hl, de
    ld a, [hl]
    add b
    ld hl, $0004
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $1f
    ld b, a
    ld hl, $0005
    add hl, de
    ld a, [hl]
    add b
    ld hl, $0005
    add hl, de
    ld [hl], a
    pop bc
    call Call_000_24cd
    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl

Jump_005_444d:
    ret

Jump_005_444e:
    ld a, $04
    ld hl, $0000
    add hl, bc
    ld [hl], a
    xor a
    call Interpret_AnimSet
    jr z, jr_005_4466

    xor a
    ld hl, $0001
    add hl, bc
    ld [hl], a
    ld hl, $0000
    add hl, bc
    ld [hl], a

jr_005_4466:
    ret


jr_005_4467:
    ld hl, $0015
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_4478

    ld a, [procState]
    inc a
    ld [procState], a

Jump_005_4478:
    ret

Jump_005_4479:
    xor a
    ld [playerState], a
    ld [levelDiamondsBitFlag], a
    ld [diamonds], a
    ld [chalvoPosCheckpointX], a
    call StartActorCleanup

    LCDC_OFF_SAFE

    ld a, [procState]
    inc a
    ld [procState], a
    ret

Jump_005_449a:
    ld hl, unk5_tiles3
    ld de, _SCRN0
    call Draw_EntireScreenTiles

    ld a, $00
    ld [unk_c803], a
    ld a, [procState]
    inc a
    ld [procState], a
    ld de, $c120
    ld a, $04
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $01
    ld hl, $001e
    add hl, de
    ld [hl], a
    ld a, $04
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $30
    ld hl, $0015
    add hl, de
    ld [hl], a
    ld a, $59
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $3a
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, $90
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $04
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld de, $c140
    ld a, $05
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $01
    ld hl, $001e
    add hl, de
    ld [hl], a
    ld a, $30
    ld hl, $0015
    add hl, de
    ld [hl], a
    ld a, $24
    ld hl, $0000
    add hl, de
    ld [hl], a

    LCDC_ON

    ret


Jump_005_4511:
    ld a, [procState]
    inc a
    ld [procState], a
    ret


Jump_005_4519:
    SWAP_AND_CALL Jump_005_46b7
    ret


Jump_005_4522:
    call StartActorCleanup
    ld a, $06
    ld [sceneState], a
    ld a, $00
    ld [procState], a
    ret


Jump_005_4530:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, unkjmptable2_default
    push de
    rst $00
unkjmptable2:
    dw jr_005_405d
    dw Jump_005_454b
    dw Jump_005_4553
    dw Jump_005_455b
    dw Jump_005_457b
    dw Jump_005_45a6
    dw Jump_005_45bf
    dw jr_005_45d0
unkjmptable2_default:
    ret


Jump_005_454b:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ret

Jump_005_4553:
    ld a, $3c
    ld hl, $0015
    add hl, bc
    ld [hl], a
    ret


Jump_005_455b:
    ld a, $57
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld hl, $0015
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_457a

    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ld a, $3c
    ld hl, $0015
    add hl, bc
    ld [hl], a

Jump_005_457a:
    ret

Jump_005_457b:
    ld a, $58
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld hl, $0015
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_45a4

    ld de, $c140
    ld hl, $001e
    add hl, de
    ld a, [hl]
    inc a
    ld [hl], a
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ld a, $3c
    ld hl, $0015
    add hl, bc
    ld [hl], a

Jump_005_45a4:
    ret

Jump_005_45a5:
    ret

Jump_005_45a6:
    ld hl, $0015
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_45be

    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a

    ld a, PALFADE_NTL
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

Jump_005_45be:
    ret

Jump_005_45bf:
    push bc
    ld a, $10
    call Fade_Proc
    jr z, jr_005_45ce

    ld a, [procState]
    inc a
    ld [procState], a

jr_005_45ce:
    pop bc
    ret


jr_005_45d0:
    ret

jr_005_45d1:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, unkjmptable_default
    push de
    rst $00
unkjmptable:
    dw jr_005_405d
    dw unkjmptable_1
    dw unkjmptable_2
    dw unkjmptable_3
    dw unkjmptable_4
    dw unkjmptable_5
    dw unkjmptable_4
    dw unkjmptable_6
unkjmptable_default:
    ret

unkjmptable_1:
    ld a, $04
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld a, $9e
    ld hl, $0004
    add hl, bc
    ld [hl], a
    ld a, $00
    ld hl, $0005
    add hl, bc
    ld [hl], a
    ld a, $10
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, $04
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ld hl, $0011
    add hl, bc
    ld [hl], $50
    inc hl
    ld [hl], $00
    ret


unkjmptable_2:
    call Call_000_22e6
    ld hl, $0005
    add hl, bc

jr_005_4627:
    ld a, [hl]
    cp $7c
    jp c, Jump_005_4664

    ld a, $08
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $90
    jp c, Jump_005_4664

    ld a, $90
    ld hl, $0005
    add hl, bc
    ld [hl], a
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ld a, $3c
    ld hl, $0015
    add hl, bc
    ld [hl], a
    ld a, $01
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld de, $c120
    ld hl, $001e
    add hl, de
    ld a, [hl]
    inc a
    ld [hl], a

Jump_005_4664:
    ret


unkjmptable_3:
    ld hl, $0015
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jp nz, Jump_005_468b

    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, $02
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $01
    ld hl, $000a
    add hl, bc
    ld [hl], a

Jump_005_468b:
    ret


unkjmptable_4:
    ret


unkjmptable_5:
    ld a, $01
    call Interpret_AnimSet

    SWAP_AND_CALL MOVE_ACTOR

    ld de, $c120
    ld hl, $0004
    add hl, de
    ld a, [hl]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $10
    cp d
    jp nc, Jump_005_46b5

    ld hl, $001e
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a

Jump_005_46b5:
    ret


unkjmptable_6:
    ret

Jump_005_46b7:
    ld d, $1c
    ld bc, actors

jr_005_46bc:
    ld hl, $0001
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_005_46d9

    push de
    ld de, .jmptable_default
    push de
    rst $00
.jmptable:
    dw jr_005_46e3
    dw jr_005_410c
    dw jr_005_42ad
    dw Jump_005_4374
    dw Jump_005_4530
    dw jr_005_45d1
    dw jr_005_46e3
.jmptable_default:
    pop de

jr_005_46d9:
    ld hl, $0020
    add hl, bc
    ld b, h
    ld c, l
    dec d
    jr nz, jr_005_46bc

    ret


jr_005_46e3:
    ret

unk5_tiles1:
db 32, 18
db $04,$24,$04,$04,$04,$04,$04,$04,$04,$04,$A6,$A7,$A6,$A7,$A6,$A7,$A6,$A7,$A6,$A7,$A6,$A7,$A6,$A7,$A6,$A7,$A6,$A7,$A6,$A7,$A6,$A7
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$05,$C6,$C7,$C6,$C7,$C6,$C7,$C6,$C7,$C6,$C7,$C6,$C7,$C6,$C7,$C6,$C7,$C6,$C7,$C6,$C7,$C6,$C7
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$8E,$8F,$8E,$8F,$8E,$8F,$8E,$8F,$8E,$8F,$8E,$8F,$8E,$8F,$8E,$8F,$8E,$8F,$8E,$8F,$8E,$8F
db $04,$04,$04,$04,$04,$04,$04,$25,$04,$04,$AE,$AF,$AE,$AF,$AE,$AF,$AE,$AF,$AE,$AF,$AE,$AF,$AE,$AF,$AE,$AF,$AE,$AF,$AE,$AF,$AE,$AF
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$AC,$AD,$AC,$AD,$AC,$AD,$AC,$AD,$AC,$AD,$AC,$AD,$AC,$AD,$AC,$AD,$AC,$AD,$AC,$AD,$AC,$AD
db $04,$04,$05,$04,$04,$04,$04,$04,$04,$04,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $04,$04,$04,$04,$25,$04,$05,$04,$04,$04,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $24,$04,$04,$04,$04,$04,$04,$04,$04,$04,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$24,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA,$EA
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9,$A8,$A9
db $04,$04,$04,$04,$04,$04,$04,$05,$04,$04,$C8,$C9,$C8,$C9,$C8,$C9,$C8,$C9,$C8,$C9,$C8,$C9,$C8,$C9,$C8,$C9,$C8,$C9,$C8,$C9,$C8,$C9

unk5_tiles2:
db 20, 18
db $04,$04,$04,$04,$04,$04,$24,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$25,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$05,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$25,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$25
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$25,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$25,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $25,$04,$04,$04,$04,$04,$04,$04,$05,$04,$04,$04,$04,$04,$04,$04,$04,$25,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $24,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$25,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$04
db $04,$04,$04,$04,$04,$04,$04,$04,$04,$04,$24,$04,$04,$04,$04,$05,$04,$04,$04,$04


unk5_tiles3:
db 20, 18
db $A3,$64,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $43,$A3,$64,$FF,$65,$66,$67,$68,$69,$6A,$6B,$FF,$FF,$FF,$65,$66,$67,$68,$69,$6A
db $43,$43,$A3,$64,$FF,$FF,$FF,$FF,$FF,$65,$66,$67,$68,$69,$FF,$FF,$FF,$FF,$FF,$FF
db $40,$41,$42,$04,$64,$65,$66,$67,$68,$69,$6A,$6B,$68,$69,$65,$66,$67,$68,$69,$6A
db $60,$61,$62,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$65,$66
db $80,$81,$82,$65,$66,$67,$68,$69,$6A,$6B,$FF,$65,$66,$67,$68,$69,$FF,$FF,$FF,$FF
db $A0,$A1,$A2,$FF,$FF,$65,$66,$67,$68,$69,$6A,$6B,$FF,$65,$66,$67,$68,$69,$6A,$6B
db $44,$44,$44,$67,$68,$69,$6A,$6B,$65,$66,$67,$68,$69,$6A,$6B,$FF,$FF,$65,$66,$67
db $04,$44,$44,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $04,$44,$44,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $04,$44,$44,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $04,$70,$71,$72,$73,$74,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $04,$90,$91,$92,$93,$94,$94,$96,$97,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $04,$B0,$B1,$B2,$B3,$B4,$B4,$B6,$B7,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $CF,$D0,$D1,$D2,$D3,$D4,$D4,$D6,$D7,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $EF,$F0,$F1,$F2,$F3,$F4,$F4,$F6,$F7,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63
db $83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83

unk5_tiles4:
db 4, 7
db $FF,$FF,$FF,$FF
db $1C,$1D,$1E,$1F
db $3C,$3D,$3E,$3F
db $5C,$5D,$5E,$5F
db $7C,$7D,$7E,$7F
db $9C,$9D,$9E,$9F
db $BC,$BD,$BE,$BF

unk5_tiles5:
db 4,7
db $FF,$FF,$FF,$FF
db $18,$19,$1A,$1B
db $38,$39,$3A,$3B
db $58,$59,$5A,$5B
db $78,$79,$7A,$7B
db $98,$99,$9A,$9B
db $B8,$B9,$BA,$BB

unk5_tiles6:
db 4, 7
db $D8,$D9,$DA,$DB
db $F8,$F9,$FA,$FB
db $DC,$DD,$DE,$DF
db $5C,$5D,$5E,$5F
db $7C,$7D,$7E,$7F
db $9C,$9D,$9E,$9F
db $BC,$BD,$BE,$BF

unk5_tilepointers:
dw unk5_tiles1
dw unk5_tiles2
dw unk5_tiles3
dw unk5_tiles4
dw unk5_tiles5
dw unk5_tiles6

jr_005_4c60:
    ld hl, unk_cb2c
    res 5, [hl]
    call Call_005_5233

    ld a, [procState]
    ld de, $4c88
    push de

    db $c7, $89, $4c, $b0, $4c, $e4, $4e, $f8, $4e, $57, $4f, $9e, $4f, $dc, $4f, $21
    db $50, $64, $50, $8a, $50, $b6, $50, $de, $50, $c9

    ld hl, unk_cb2c
    res 6, [hl]
    xor a
    ld [unk_c803], a
    ld [unk_c804], a
    call StartActorCleanup
    call Clear_tile_anims
    xor a
    ld [unk_c983], a

    LCDC_OFF_SAFE

    ld a, [procState]
    inc a
    ld [procState], a
    ret


    ld a, [currentStage]
    push af
    ld a, $11
    ld [currentStage], a
    call Do_Load_Image
    pop af
    ld [currentStage], a
    cp $09
    jr nz, jr_005_4cc9

    ld hl, $4d7a
    jr jr_005_4cd5

jr_005_4cc9:
    ld b, $00
    dec a
    rlca
    ld c, a
    ld hl, unk5_tilepointers3+(2*9) ;Clear_ start
    add hl, bc
    ld a, [hl+]
    ld h, [hl]
    ld l, a

jr_005_4cd5:
    ld de, _SCRN0
    call Draw_EntireScreenTiles

    ld bc, $c120

    ld a, $04
    ld hl, $0000
    add hl, bc
    ld [hl], a

    ld a, $01
    ld hl, $0002
    add hl, bc
    ld [hl], a

    ld a, $14
    ld hl, $0004
    add hl, bc
    ld [hl], a

    ld a, $30
    ld hl, $0005
    add hl, bc
    ld [hl], a

    xor a
    ld hl, $000f
    add hl, bc
    ld [hl+], a

    ld [hl], $01

    ld hl, $0011
    add hl, bc
    ld [hl], $50

    inc hl
    ld [hl], $00

    ld a, $04
    ld hl, $000a
    add hl, bc
    ld [hl], a

    ld a, $02
    ld hl, $0006
    add hl, bc
    ld [hl], a

    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a


    ld bc, $c140
    ld a, $04
    ld hl, $0000
    add hl, bc
    ld [hl], a

    ld a, $49
    ld hl, $0002
    add hl, bc
    ld [hl], a

    ld a, $24
    ld hl, $0004
    add hl, bc
    ld [hl], a

    ld a, $30
    ld hl, $0005
    add hl, bc
    ld [hl], a

    xor a
    ld hl, $000f
    add hl, bc
    ld [hl+], a

    ld [hl], a

    ld hl, $0011
    add hl, bc
    ld [hl], $50

    inc hl
    ld [hl], $00

    ld a, $02
    ld hl, $0006
    add hl, bc
    ld [hl], a

    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a

    ld a, $28
    ld hl, $001f
    add hl, bc
    ld [hl], a

    ld a, PALFADE_LTN
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    LCDC_ON

    ld a, [procState]
    inc a
    ld [procState], a
    ret

idklol:
    db 20, 18
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$B0,$B1,$B2,$B3,$B4,$B5,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $7D,$7C,$7D,$7C,$7D,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $9D,$9C,$9D,$9C,$9D,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$C6,$FF,$62,$63,$04,$05,$C2,$C3,$C7,$C8,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$E6,$FF,$82,$83,$24,$25,$E2,$E3,$E7,$E8,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$AE,$AF,$A2,$A3,$44,$45,$AA,$AB,$C9,$CA,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF

    ld a, $04
    call Fade_Proc
    jr z, jr_005_4ef7

    ld a, $12
    call Play_Mus
    ld a, [procState]
    inc a
    ld [procState], a

jr_005_4ef7:
    ret


    call Call_005_524f
    ld bc, $c120
    ld a, $02
    ld hl, $001e
    add hl, bc
    ld [hl], a

    SWAP_AND_CALL MOVE_ACTOR

    ld a, $01
    call Interpret_AnimSet
    ld de, $c2e0
    ld a, $0c
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $02
    ld hl, $000a
    add hl, de
    ld [hl], a
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    and $2c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld bc, $c140

    SWAP_AND_CALL MOVE_ACTOR

    ld hl, $001f
    add hl, bc
    dec [hl]
    jr nz, jr_005_4f4e

    ld hl, $c2e0
    call FreeActor
    ld a, [procState]
    inc a
    ld [procState], a

jr_005_4f4e:
    SWAP_AND_CALL b2_root_2
    ret


    call Call_005_524f
    ld bc, $c120
    ld a, $01
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld bc, $c140
    call Call_000_22e6
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $70
    jp c, Jump_005_4f95

    ld [hl], $70
    ld bc, $c120
    ld a, $10
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ld a, $04
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $01
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, [procState]
    inc a
    ld [procState], a

Jump_005_4f95:
    SWAP_AND_CALL b2_root_2
    ret


    call Call_005_524f
    ld bc, $c120

    SWAP_AND_CALL MOVE_ACTOR

    ld a, $01
    call Interpret_AnimSet
    call Call_005_5147
    ld bc, $c120
    ld hl, $001f
    add hl, bc
    dec [hl]
    jr nz, jr_005_4fd3

    xor a
    ld hl, $000f
    add hl, bc
    ld [hl+], a
    ld [hl], a
    ld a, $06
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld a, [procState]
    inc a
    ld [procState], a

jr_005_4fd3:
    SWAP_AND_CALL b2_root_2
    ret


    call Call_005_524f
    ld bc, $c120
    call Call_000_22e6
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $58
    jp c, Jump_005_5018

    call Call_005_51b8
    ld bc, $c120
    ld a, $01
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $12
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ld a, $04
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, [procState]
    inc a
    ld [procState], a

Jump_005_5018:
    SWAP_AND_CALL b2_root_2
    ret


    call Call_005_524f
    ld bc, $c120
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    set 5, a
    ld [hl], a

    SWAP_AND_CALL MOVE_ACTOR

    call Call_005_5147
    ld a, $01
    call Interpret_AnimSet
    ld hl, $001f
    add hl, bc
    dec [hl]
    jr nz, jr_005_505b

    xor a
    ld hl, $000f
    add hl, bc
    ld [hl+], a
    ld [hl], a
    ld a, $06
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld a, [procState]
    inc a
    ld [procState], a

jr_005_505b:
    SWAP_AND_CALL b2_root_2
    ret


    call Call_005_524f
    ld bc, $c120
    call Call_000_22e6
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $70
    jp c, Jump_005_5081

    call Call_005_51b8
    ld a, [procState]
    inc a
    ld [procState], a

Jump_005_5081:
    SWAP_AND_CALL b2_root_2
    ret


    call Call_005_524f
    ld bc, $c120
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    res 5, a
    ld [hl], a
    ld a, $01
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld a, $78
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ld a, [procState]
    inc a
    ld [procState], a
    SWAP_AND_CALL b2_root_2
    ret


    ldh a, [INPUT_HOLD]
    and PADF_START | PADF_A
    jp nz, Jump_005_50c7

    ld bc, $c120
    ld hl, $001f
    add hl, bc
    dec [hl]
    jr nz, jr_005_50d5

Jump_005_50c7:
    ld a, PALFADE_NTL
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    ld a, [procState]
    inc a
    ld [procState], a

jr_005_50d5:
    SWAP_AND_CALL b2_root_2
    ret


    ld a, $08
    call Fade_Proc
    jr z, jr_005_513e

    call StartActorCleanup
    ld hl, unk_cb2c
    bit 6, [hl]
    jr z, jr_005_50f7

    ld a, [demoing]
    and a
    jr z, jr_005_5100

    jr jr_005_5107

jr_005_50f7:
    xor a
    ld [demoing], a
    ld [unk_cb2c], a
    jr jr_005_5125

jr_005_5100:
    ld a, $ff
    ldh [INPUT_HOLD], a
    call Call_000_263a

jr_005_5107:
    ld hl, unk_cb2c
    set 7, [hl]
    ld hl, currentStage
    dec [hl]
    ld a, $01
    ld [demoing], a
    ld a, $0e
    ld [sceneState], a
    xor a
    ld [procState], a
    ld a, $02
    ld [procState], a
    jr jr_005_513e

jr_005_5125:
    ld a, $04
    ld [sceneState], a
    xor a
    ld [procState], a
    ld a, [currentStage]
    cp $08
    jr c, jr_005_513e

    ld a, $05
    ld [sceneState], a
    xor a
    ld [procState], a

jr_005_513e:
    SWAP_AND_CALL b2_root_2
    ret


Call_005_5147:
    ld hl, $0019
    add hl, bc
    ld a, [hl]
    and a
    jr nz, jr_005_51ac

    ld de, $c2a0
    ld a, $02
    call Call_000_26c7
    jp nz, Jump_005_51ab

    ld a, $0b
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $02
    ld hl, $0006
    add hl, de
    ld [hl], a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld hl, $0000
    add hl, bc
    bit 5, [hl]
    jr nz, jr_005_5196

    sub $06
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, $18
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, $08
    ld hl, $0000
    add hl, de
    ld [hl], a
    jr jr_005_51ab

jr_005_5196:
    add $06
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, $28
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $08
    ld hl, $0007
    add hl, de
    ld [hl], a

Jump_005_51ab:
jr_005_51ab:
    xor a

jr_005_51ac:
    inc a
    cp $14
    jr nz, jr_005_51b2

    xor a

jr_005_51b2:
    ld hl, $0019
    add hl, bc
    ld [hl], a
    ret


Call_005_51b8:
    ld de, $c2a0
    ld a, $02
    call Call_000_26c7
    jp nz, Jump_005_5232

    ld a, $08
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $0b
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $06
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $18
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, $02
    ld hl, $0006
    add hl, de
    ld [hl], a
    ld de, $c2a0
    ld a, $02
    call Call_000_26c7
    jp nz, Jump_005_5232

    ld a, $28
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $0b
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $06
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $08
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, $02
    ld hl, $0006
    add hl, de
    ld [hl], a

Jump_005_5232:
    ret


Call_005_5233:
    ld hl, unk_cb2c
    bit 6, [hl]
    jr nz, jr_005_524e

    ;replay
    ldh a, [INPUT_HOLD]
    cp PADF_DOWN | PADF_B
    jr nz, jr_005_524e

    set 6, [hl]

    push hl
    push af

    ld hl, SFX_Unk17
    ld a, 4
    call Play_SFX

    pop af
    pop hl

jr_005_524e:
    ret


Call_005_524f:
    ldh a, [INPUT_HOLD]
    and PADF_A | PADF_START
    jp z, Jump_005_525b

    ld hl, unk_cb2c
    set 5, [hl]

Jump_005_525b:
    ret

Stage_1_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$00,$01,$02,$03,$04,$05,$60,$61,$62,$63,$09,$0a,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$20,$21,$22,$23,$24,$25,$80,$81,$82,$83,$ff,$cb,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$40,$41,$42,$43,$44,$45,$a0,$a1,$a2,$a3,$ff,$1b,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Stage_2_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$00,$01,$02,$03,$04,$05,$60,$61,$62,$63,$ff,$0b,$0c,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$20,$21,$22,$23,$24,$25,$80,$81,$82,$83,$ff,$cc,$cd,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$40,$41,$42,$43,$44,$45,$a0,$a1,$a2,$a3,$ff,$1c,$1d,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Stage_3_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$00,$01,$02,$03,$04,$05,$60,$61,$62,$63,$ff,$0d,$0e,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$20,$21,$22,$23,$24,$25,$80,$81,$82,$83,$ff,$ce,$cf,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$40,$41,$42,$43,$44,$45,$a0,$a1,$a2,$a3,$ff,$1e,$ef,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Stage_4_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$00,$01,$02,$03,$04,$05,$60,$61,$62,$63,$ff,$d0,$d1,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$20,$21,$22,$23,$24,$25,$80,$81,$82,$83,$ff,$f0,$f1,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$40,$41,$42,$43,$44,$45,$a0,$a1,$a2,$a3,$ff,$d2,$d3,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Stage_5_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$00,$01,$02,$03,$04,$05,$60,$61,$62,$63,$ff,$f2,$f3,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$20,$21,$22,$23,$24,$25,$80,$81,$82,$83,$ff,$d4,$d5,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$40,$41,$42,$43,$44,$45,$a0,$a1,$a2,$a3,$ff,$f4,$f5,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Stage_6_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$00,$01,$02,$03,$04,$05,$60,$61,$62,$63,$ff,$b6,$b7,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$20,$21,$22,$23,$24,$25,$80,$81,$82,$83,$ff,$d6,$d7,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$40,$41,$42,$43,$44,$45,$a0,$a1,$a2,$a3,$ff,$f6,$f7,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Stage_7_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$00,$01,$02,$03,$04,$05,$60,$61,$62,$63,$ff,$b8,$b9,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$20,$21,$22,$23,$24,$25,$80,$81,$82,$83,$ff,$d8,$d9,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$40,$41,$42,$43,$44,$45,$a0,$a1,$a2,$a3,$ff,$f8,$f9,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Stage_8_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$00,$01,$02,$03,$04,$05,$60,$61,$62,$63,$ff,$ba,$bb,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$20,$21,$22,$23,$24,$25,$80,$81,$82,$83,$ff,$da,$db,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$40,$41,$42,$43,$44,$45,$a0,$a1,$a2,$a3,$ff,$fa,$fb,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Game_Over_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$60,$61,$04,$05,$64,$65,$62,$63,$66,$67,$c0,$c1,$62,$63,$c2,$c3,$ff,$ff
    db $ff,$ff,$80,$81,$24,$25,$84,$85,$82,$83,$86,$87,$e0,$e1,$82,$83,$e2,$e3,$ff,$ff
    db $ff,$ff,$a0,$a1,$44,$45,$a4,$a5,$a2,$a3,$a6,$a7,$a8,$a9,$a2,$a3,$aa,$ab,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Clear_1_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$b0,$b1,$b2,$b3,$b4,$b5,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $6f,$6e,$6f,$6e,$6f,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $8f,$8e,$8f,$8e,$8f,$ff,$ff,$ff,$ff,$09,$0a,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$cb,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$1b,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$c6,$ff,$62,$63,$04,$05,$c2,$c3,$c7,$c8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$e6,$ff,$82,$83,$24,$25,$e2,$e3,$e7,$e8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ae,$af,$a2,$a3,$44,$45,$aa,$ab,$c9,$ca,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Clear_2_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$b0,$b1,$b2,$b3,$b4,$b5,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $71,$70,$71,$70,$71,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $91,$90,$91,$90,$91,$ff,$ff,$ff,$ff,$0b,$0c,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$cc,$cd,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$1c,$1d,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$c6,$ff,$62,$63,$04,$05,$c2,$c3,$c7,$c8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$e6,$ff,$82,$83,$24,$25,$e2,$e3,$e7,$e8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ae,$af,$a2,$a3,$44,$45,$aa,$ab,$c9,$ca,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Clear_3_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$b0,$b1,$b2,$b3,$b4,$b5,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $73,$72,$73,$72,$73,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $93,$92,$93,$92,$93,$ff,$ff,$ff,$ff,$0d,$0e,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ce,$cf,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$1e,$ef,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$c6,$ff,$62,$63,$04,$05,$c2,$c3,$c7,$c8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$e6,$ff,$82,$83,$24,$25,$e2,$e3,$e7,$e8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ae,$af,$a2,$a3,$44,$45,$aa,$ab,$c9,$ca,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Clear_4_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$b0,$b1,$b2,$b3,$b4,$b5,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $75,$74,$75,$74,$75,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $95,$94,$95,$94,$95,$ff,$ff,$ff,$ff,$d0,$d1,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$f0,$f1,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$d2,$d3,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$c6,$ff,$62,$63,$04,$05,$c2,$c3,$c7,$c8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$e6,$ff,$82,$83,$24,$25,$e2,$e3,$e7,$e8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ae,$af,$a2,$a3,$44,$45,$aa,$ab,$c9,$ca,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Clear_5_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$b0,$b1,$b2,$b3,$b4,$b5,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $77,$76,$77,$76,$77,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $97,$96,$97,$96,$97,$ff,$ff,$ff,$ff,$f2,$f3,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$d4,$d5,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$f4,$f5,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$c6,$ff,$62,$63,$04,$05,$c2,$c3,$c7,$c8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$e6,$ff,$82,$83,$24,$25,$e2,$e3,$e7,$e8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ae,$af,$a2,$a3,$44,$45,$aa,$ab,$c9,$ca,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Clear_6_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$b0,$b1,$b2,$b3,$b4,$b5,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $79,$78,$79,$78,$79,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $99,$98,$99,$98,$99,$ff,$ff,$ff,$ff,$b6,$b7,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$d6,$d7,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$f6,$f7,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$c6,$ff,$62,$63,$04,$05,$c2,$c3,$c7,$c8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$e6,$ff,$82,$83,$24,$25,$e2,$e3,$e7,$e8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ae,$af,$a2,$a3,$44,$45,$aa,$ab,$c9,$ca,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Clear_7_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$b0,$b1,$b2,$b3,$b4,$b5,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $7b,$7a,$7b,$7a,$7b,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $9b,$9a,$9b,$9a,$9b,$ff,$ff,$ff,$ff,$b8,$b9,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$d8,$d9,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$f8,$f9,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$c6,$ff,$62,$63,$04,$05,$c2,$c3,$c7,$c8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$e6,$ff,$82,$83,$24,$25,$e2,$e3,$e7,$e8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ae,$af,$a2,$a3,$44,$45,$aa,$ab,$c9,$ca,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Clear_8_Tiles:
    db 20, 18
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$b0,$b1,$b2,$b3,$b4,$b5,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $7d,$7c,$7d,$7c,$7d,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $9d,$9c,$9d,$9c,$9d,$ff,$ff,$ff,$ff,$ba,$bb,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$da,$db,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$fa,$fb,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$c6,$ff,$62,$63,$04,$05,$c2,$c3,$c7,$c8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$e6,$ff,$82,$83,$24,$25,$e2,$e3,$e7,$e8,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ae,$af,$a2,$a3,$44,$45,$aa,$ab,$c9,$ca,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff
    db $ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff,$ff

Clear_C_Tiles:
    db 2, 3
    db $c4,$c5
    db $e4,$e5
    db $ac,$ad

unk5_tilepointers3:
    dw Stage_1_Tiles
    dw Stage_2_Tiles
    dw Stage_3_Tiles
    dw Stage_4_Tiles
    dw Stage_5_Tiles
    dw Stage_6_Tiles
    dw Stage_7_Tiles
    dw Stage_8_Tiles
    dw Game_Over_Tiles
    dw Clear_1_Tiles
    dw Clear_2_Tiles
    dw Clear_3_Tiles
    dw Clear_4_Tiles
    dw Clear_5_Tiles
    dw Clear_6_Tiles
    dw Clear_7_Tiles
    dw Clear_8_Tiles
    dw Clear_C_Tiles

;jumptable for the intro cutscene
do_intro_cutscene:
    ld a, [procState]
    ld de, .jump_table_default
    push de
    rst $00
    dw intro_cutscene_0_init
    dw intro_cutscene_1_get_ready
    dw intro_cutscene_2_wait_for_fade
    dw intro_cutscene_3_wait_for_timer
    dw intro_cutscene_4_wait_for_transition1
    dw intro_cutscene_5_get_ready2
    dw intro_cutscene_6_timer1
    dw intro_cutscene_7_mobwalk
    dw intro_cutscene_8_waitforpoint
    dw intro_cutscene_9_waitforfadeout
    dw intro_cutscene_10_dofadeout
    dw StartCutscene_End
    dw intro_cutscene_12_fadein
    dw intro_cutscene_13_thumbsup
    dw intro_cutscene_14_chalvotimer
    dw intro_cutscene_15_startjump
    dw intro_cutscene_16_jumptimer
    dw intro_cutscene_17_movejump
    dw intro_cutscene_18_endwait
    dw intro_cutscene_19_startexit
    dw intro_cutscene_20_finish
    .jump_table_default:
    ret


intro_cutscene_0_init:
    ;clear ram values
    xor a
    ld [unk_c803], a
    ld [unk_c804], a
    ld [soundtest_i], a

    call StartActorCleanup

    call Clear_tile_anims

    xor a
    ld [unk_c983], a

    LCDC_OFF_SAFE

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    ret

intro_cutscene_1_get_ready:
    ;load image 18
    ld a, 18
    ld [currentStage], a
    call Do_Load_Image

    ;draw bg
    ld de, _SCRN0
    ld hl, Cutscene_ImageTiles1
    call Draw_EntireScreenTiles

    ;fade in
    ld a, PALFADE_LTN
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    LCDC_ON

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    ret

intro_cutscene_2_wait_for_fade:
    ;wait with fadespeed 8
    ld a, 8
    call Fade_Proc
    jr z, .not_done

    ;setup ship actor
    ld bc, actors+(1*ACTOR_sizeof)
    set_actor_value ACTOR_unk0, 4
    set_actor_value ACTOR_framedef, 74
    set_actor_value ACTOR_screenX, 168
    set_actor_value ACTOR_screenY, 40
    set_actor_value ACTOR_speed, 1
    set_actor_value ACTOR_direction, ACTOR_dir_202_5d
    set_actor_value ACTOR_unk1f, 180

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_3_wait_for_timer:
    ;actor 1.1f--
    ld bc, actors+(1*ACTOR_sizeof)
    ld hl, ACTOR_unk1f
    add hl, bc
    dec [hl]

    ;when actor 1.1f == 0, break
    jr nz, .not_done

    ;play music
    ld a, $1a
    call Play_Mus

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_4_wait_for_transition1:
    ld hl, unk_c81d
    bit 0, [hl]
    jr z, intro_cutscene_3_wait_for_timer.not_done

    ;move the ship
    ld bc, actors+(1*ACTOR_sizeof)
    SWAP_AND_CALL MOVE_ACTOR

    get_actor_value ACTOR_screenX
    cp 121
    jp nc, .not_done

    ;clean up the scene
    call StartActorCleanup
    LCDC_OFF_SAFE

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_5_get_ready2:
    ;draw tiles
    ld de, _SCRN0
    ld hl, MOB_ship_cutscene_tiles
    call Draw_EntireScreenTiles

    LCDC_ON

    ;actor 1.unk1f = 120
    ld a, 120
    ld [actors+(1*ACTOR_sizeof)+ACTOR_unk1f], a

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    ret

intro_cutscene_6_timer1:
    ;actor 1.unk1f--
    ld hl, actors+(1*ACTOR_sizeof)+ACTOR_unk1f
    dec [hl]
    jp nz, .not_done

    ;set up actor 1
    ld bc, actors+(1*ACTOR_sizeof)
    set_actor_value ACTOR_unk0, $24
    set_actor_value ACTOR_screenX, 192
    set_actor_value ACTOR_screenY, 96
    set_actor_value ACTOR_direction, ACTOR_dir_180d
    set_actor_value ACTOR_speed, 4
    set_actor_value ACTOR_unka, 0

    ;set up actor 2
    ld bc, actors+(2*ACTOR_sizeof)
    set_actor_value ACTOR_unk0, $24
    set_actor_value ACTOR_screenX, 212
    set_actor_value ACTOR_screenY, 96
    set_actor_value ACTOR_direction, ACTOR_dir_180d
    set_actor_value ACTOR_speed, 4
    set_actor_value ACTOR_unka, 1

    ;set up actor 3
    ld bc, actors+(3*ACTOR_sizeof)
    set_actor_value ACTOR_unk0, $24
    set_actor_value ACTOR_screenX, 232
    set_actor_value ACTOR_screenY, 96
    set_actor_value ACTOR_direction, ACTOR_dir_180d
    set_actor_value ACTOR_speed, 4
    set_actor_value ACTOR_unka, 2

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_7_mobwalk:
    ;animate actor 1
    ld bc, actors+(1*ACTOR_sizeof)
    SWAP_AND_CALL MOVE_ACTOR
    ld a, 12
    call Interpret_AnimSet

    ;animate actor 2
    ld bc, actors+(2*ACTOR_sizeof)
    SWAP_AND_CALL MOVE_ACTOR
    ld a, 12
    call Interpret_AnimSet

    ;animate actor 3
    ld bc, actors+(3*ACTOR_sizeof)
    SWAP_AND_CALL MOVE_ACTOR
    ld a, 12
    call Interpret_AnimSet

    ;if actor 1.ACTOR_screenX > 109, keep looping
    ld bc, actors+(1*ACTOR_sizeof)
    get_actor_value ACTOR_screenX
    cp 109
    jp nc, .not_done
    ;else, go to next

    ;start timer
    set_actor_value ACTOR_unk1f, 120

    ;make them stop on a dime
    ld a, 76
    ld [actors+(1*ACTOR_sizeof)+ACTOR_framedef], a
    ld a, 79
    ld [actors+(2*ACTOR_sizeof)+ACTOR_framedef], a
    ld a, 82
    ld [actors+(3*ACTOR_sizeof)+ACTOR_framedef], a

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_8_waitforpoint:
    ;actor 1.ACTOR_unk1f--
    ld bc, actors+(1*ACTOR_sizeof)
    ld hl, ACTOR_unk1f
    add hl, bc
    dec [hl]
    ;if actor 1.ACTOR_unk1f > 0, loop
    jr nz, .not_done
    ;else,

    ;set timer
    ld a, 120
    ld [hl], a

    ;draw tiles
    ld hl, _SCRN0+(7*$20)+6
    ld de, MOB_leader_point_tiles
    call Draw_Tiles_At

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_9_waitforfadeout:
    ;actor 1.ACTOR_unk1f--
    ld bc, actors+(1*ACTOR_sizeof)
    ld hl, ACTOR_unk1f
    add hl, bc
    dec [hl]
    ;if actor 1.ACTOR_unk1f > 0, loop
    jr nz, .not_done
    ;else,

    ;fade out
    ld a, PALFADE_NTL
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_10_dofadeout:
    ;fade with speed 8
    ld a, 8
    call Fade_Proc
    ;if not done, loop
    jr z, .not_done

    ;cleanup previous actors
    call StartActorCleanup

    LCDC_OFF_SAFE

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret


StartCutscene_End:
    ;this is more like the init func but hey im working on it
    ;presumably sets the music???? very strange
    ;addendum: it doesnt
    ld a, 19
    ld [currentStage], a
    call Do_Load_Image

    ;draw tiles
    ld de, _SCRN0
    ld hl, intro_field_tiles
    call Draw_EntireScreenTiles

    ;load charlie
    ld bc, actors+(1*ACTOR_sizeof)
    set_actor_value ACTOR_unk0, 4
    set_actor_value ACTOR_screenX, 64
    set_actor_value ACTOR_screenY, 144
    set_actor_value ACTOR_framedef, 84 ; Charlie stand
    ;sets the timer until he does a thumbs up
    set_actor_value ACTOR_unk1f, 120

    ;load chalvo
    ld bc, actors+(2*ACTOR_sizeof)
    set_actor_value ACTOR_unk0, $24
    set_actor_value ACTOR_screenX, 112
    set_actor_value ACTOR_screenY, 144
    set_actor_value ACTOR_framedef, 1 ; Chalvo Stand

    ;fade in
    ld a, PALFADE_LTN
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    LCDC_ON

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    ret

intro_cutscene_12_fadein:
    ;wait for fade in to finish with speed 8
    ld a, 8
    call Fade_Proc
    jr z, .not_done

    ;play music
    ld a, $1c
    call Play_Mus

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_13_thumbsup:
    ;do soundtest input. if input, exit immediately
    call Check_For_SoundTest
    ret nz

    ;load charlie
    ld bc, actors+(1*ACTOR_sizeof)
    ld hl, ACTOR_unk1f
    add hl, bc
    dec [hl]
    ;if actor 1.ACTOR_unk1f > 0, loop
    jr nz, .not_done
    ;else,

    ;thumbs up
    set_actor_value ACTOR_framedef, 85

    ;load chalvo
    ld bc, actors+(2*ACTOR_sizeof)
    set_actor_value ACTOR_unk1f, 90

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_14_chalvotimer:
    ;do soundtest input. if input, exit immediately
    call Check_For_SoundTest
    ret nz

    ;load chalvo
    ;actor 2.ACTOR_unk1f--
    ld bc, actors+(2*ACTOR_sizeof)
    get_actor_value ACTOR_unk1f
    dec a
    ld [hl], a

    ;if timer == 0, finish
    jr z, .finish
    ;if timer != 30, loop
    cp 30
    jr nz, .end
    ;else, put charlies thumb back

    ;load charlie
    ;put his thumb down
    ld bc, actors+(1*ACTOR_sizeof)
    set_actor_value ACTOR_framedef, 84
    ;go back to the loop
    jr .end

    .finish:
    ;flip chalvo around
    ld hl, ACTOR_unk0
    add hl, bc
    res 5, [hl]

    ;set jump timer
    set_actor_value ACTOR_unk1f, 60

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .end:
    ret

intro_cutscene_15_startjump:
    ;do soundtest input. if input, exit immediately
    call Check_For_SoundTest
    ret nz

    ;load chalvo
    ;actor 2.ACTOR_unk1f--
    ld bc, actors+(2*ACTOR_sizeof)
    ld hl, ACTOR_unk1f
    add hl, bc
    dec [hl]
    ;if actor 2.ACTOR_unk1f > 0, loop
    jr nz, .not_done
    ;else

    set_actor_value ACTOR_framedef, ANIM_FRAME_Chalvo_Jump
    set_actor_value ACTOR_unk1f, 12

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_16_jumptimer:
    ;do soundtest input. if input, exit immediately
    call Check_For_SoundTest
    ret nz

    ;load chalvo
    ;actor 2.ACTOR_unk1f--
    ld bc, actors+(2*ACTOR_sizeof)
    ld hl, ACTOR_unk1f
    add hl, bc
    dec [hl]
    ;if actor 2.ACTOR_unk1f > 0, loop
    jr nz, .not_down
    ;else,

    ;set chavlo frame to ballup
    set_actor_value ACTOR_framedef, ANIM_FRAME_Chalvo_BallUp
    set_actor_value ACTOR_direction, ACTOR_dir_67_5d
    set_actor_value ACTOR_speed, 16

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_down:
    ret

intro_cutscene_17_movejump:
    ;do soundtest input. if input, exit immediately
    call Check_For_SoundTest
    ret nz

    ;load chalvo
    ld bc, actors+(2*ACTOR_sizeof)
    SWAP_AND_CALL MOVE_ACTOR

    ;if actor 2.ACTOR_screenY >= 216, keep looping
    get_actor_value ACTOR_screenY
    cp 216
    jp c, .not_done
    ;else

    ;load charlie
    ;make him look up
    ld bc, actors+(1*ACTOR_sizeof)
    set_actor_value ACTOR_framedef, 86
    ;set a timer of (what is basically) $0100
    ;(it will decrement right before it gets checked, so)
    set_actor_value ACTOR_unk1f, 0

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_18_endwait:
    ;do soundtest input. if input, exit immediately
    call Check_For_SoundTest
    ret nz

    ;load charlie
    ld bc, actors+(1*ACTOR_sizeof)
    ld hl, ACTOR_unk1f
    add hl, bc
    dec [hl]
    ;if actor.ACTOR_unk1f > 0, keep looping
    jr nz, .not_done
    ;else,

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

intro_cutscene_19_startexit:
    ;init fade out
    ld a, PALFADE_NTL
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    ;init music fader
    ld a, $10
    call Init_Mus_Fade

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    ret

intro_cutscene_20_finish:
    ;do fade with speed 8
    ld a, 8
    call Fade_Proc
    jr z, .not_done

    ;clean up and get ready for the game to begin
    call StartActorCleanup

    ;set stage to 0
    xor a
    ld [currentStage], a

    ;set the sceneState to 7 (mob ship)
    ld a, 7
    ld [sceneState], a

    ;0 seems to be stage init
    xor a
    ld [procState], a

    ;?? why dont you just load 1 LMFAO
    ld a, [procState]
    inc a
    ld [procState], a

    .not_done:
    ret

;camera seen from space
Cutscene_ImageTiles1:
db 20, 18
db $E6,$00,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E0,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$00,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E0,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$E6,$01,$02,$03,$04,$05,$06,$E6,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$20,$21,$22,$23,$24,$25,$26,$27,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$40,$41,$42,$43,$44,$45,$46,$47,$E6,$E6,$E0,$E6,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$60,$61,$62,$63,$64,$65,$66,$67,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$00,$E6,$E6,$E6,$E6,$80,$81,$82,$83,$84,$85,$86,$87,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$A0,$A1,$A2,$A3,$A4,$A5,$A6,$A7,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$C0,$C1,$C2,$C3,$C4,$C5,$C6,$C7,$E6,$E6,$E6,$E6,$E0,$E6
db $E6,$E6,$E6,$E6,$E6,$00,$E6,$E1,$E2,$E3,$E4,$E5,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E6,$00,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$00,$E6,$E6,$E6,$E6,$E0
db $E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6
db $E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E0,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6,$E6

unk5_tiles8:
db 6, 6
db $08,$09,$0A,$0B,$0C,$0D
db $28,$29,$2A,$2B,$2C,$2D
db $48,$49,$4A,$4B,$4C,$4D
db $68,$69,$6A,$6B,$6C,$6D
db $88,$89,$8A,$8B,$8C,$8D
db $A8,$A9,$AA,$AB,$AC,$AD

MOB_ship_cutscene_tiles:
db 20, 18
db $C5,$C5,$C5,$C5,$C5,$C5,$C5,$00,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$E0,$C5,$C5,$CA,$F2
db $C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$00,$C5,$C5,$C5,$C5,$C5,$CA,$F2
db $C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$CA,$F2
db $C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$CA,$F2
db $C5,$00,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$8E,$8F,$90,$91,$C5,$CA,$F2
db $C5,$C5,$C5,$C5,$00,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$AE,$AF,$B0,$B1,$C5,$CA,$F3
db $C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$CE,$CF,$D0,$D1,$C5,$C5,$C5
db $C5,$C5,$C5,$C5,$C5,$C5,$92,$93,$94,$C5,$C5,$00,$C5,$EE,$EF,$F0,$F1,$C5,$C5,$C5
db $C5,$C5,$C5,$C5,$C5,$C5,$B2,$B3,$B4,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5,$C5
db $C5,$C5,$C5,$C5,$C5,$C5,$D2,$D3,$D4,$C5,$C5,$C5,$C5,$C5,$E0,$C5,$C5,$C5,$C5,$00
db $C5,$C5,$C5,$C5,$0E,$0F,$10,$11,$10,$13,$11,$11,$12,$11,$12,$10,$10,$CB,$12,$13
db $C5,$C5,$C5,$00,$2E,$2F,$30,$31,$32,$33,$4F,$14,$14,$14,$14,$14,$14,$EB,$4F,$14
db $C5,$C5,$C5,$C5,$4E,$4F,$50,$51,$52,$53,$14,$14,$15,$16,$17,$11,$11,$CC,$18,$12
db $C5,$C5,$C5,$C5,$6E,$6F,$70,$71,$72,$73,$37,$34,$35,$36,$37,$37,$37,$EC,$38,$38
db $F4,$E8,$F4,$F4,$F4,$F4,$DC,$E9,$F4,$DC,$EA,$CD,$E8,$D6,$D7,$D8,$D9,$DA,$DB,$DC
db $14,$14,$14,$14,$14,$4F,$4F,$4F,$14,$14,$14,$ED,$F5,$F6,$F7,$F8,$F9,$FA,$FB,$FC
db $07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07,$07
db $14,$14,$6F,$14,$14,$14,$14,$4F,$14,$14,$14,$14,$6F,$14,$14,$14,$14,$14,$14,$14

MOB_leader_point_tiles:
db 3, 3
db $92,$93,$94
db $95,$96,$97
db $B5,$B6,$B7

unk5_tiles11:
db 3, 3
db $1C,$1D,$1E
db $54,$55,$56
db $74,$75,$76

unk5_tiles12:
db 3, 3
db $1C,$1D,$1E
db $57,$58,$59
db $77,$78,$79

unk5_tiles13:
db 3, 3
db $1C,$1D,$1E
db $5A,$5B,$5C
db $7A,$7B,$7C

unk5_tiles14:
db 3, 3
db $39,$3A,$3B
db $54,$55,$56
db $74,$75,$76

unk5_tiles15:
db 3, 3
db $39,$3A,$3B
db $57,$58,$59
db $77,$78,$79

unk5_tiles16:
db 3, 3
db $39,$3A,$3B
db $5A,$5B,$5C
db $7A,$7B,$7C

unk5_tiles17:
db 3, 3
db $3C,$3D,$3E
db $54,$55,$56
db $74,$75,$76

unk5_tiles18:
db 3, 3
db $3C,$3D,$3E
db $57,$58,$59
db $77,$78,$79

unk5_tiles19:
db 3, 3
db $3C,$3D,$3E
db $5A,$5B,$5C
db $7A,$7B,$7C

intro_field_tiles:
db 20, 18
db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $69,$6A,$6B,$FF,$65,$66,$67,$68,$69,$6A,$65,$66,$67,$68,$69,$6A,$6B,$FF,$FF,$65
db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $65,$66,$67,$68,$69,$6A,$6B,$FF,$FF,$65,$66,$67,$68,$69,$6A,$6B,$FF,$FF,$65,$66
db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $FF,$FF,$FF,$65,$66,$67,$68,$69,$FF,$FF,$FF,$65,$66,$67,$68,$69,$6A,$6B,$FF,$FF
db $67,$68,$69,$6A,$6B,$FF,$65,$66,$67,$68,$69,$6A,$6B,$FF,$FF,$FF,$65,$66,$67,$68
db $65,$66,$67,$68,$69,$6A,$6B,$FF,$FF,$FF,$FF,$65,$66,$67,$68,$69,$6A,$6B,$FF,$FF
db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
db $63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63,$63
db $83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83,$83

unk5_tiles21:
db 4, 7
db $FF,$FF,$FF,$FF
db $1C,$1D,$1E,$1F
db $3C,$3D,$3E,$3F
db $5C,$5D,$5E,$5F
db $7C,$7D,$7E,$7F
db $9C,$9D,$9E,$9F
db $BC,$BD,$BE,$BF

unk5_tiles22:
db 4, 7
db $FF,$FF,$FF,$FF
db $18,$19,$1A,$1B
db $38,$39,$3A,$3B
db $58,$59,$5A,$5B
db $78,$79,$7A,$7B
db $98,$99,$9A,$9B
db $B8,$B9,$BA,$BB

unk5_tiles23:
db 4, 7
db $D8,$D9,$DA,$DB
db $F8,$F9,$FA,$FB
db $DC,$DD,$DE,$DF
db $5C,$5D,$5E,$5F
db $7C,$7D,$7E,$7F
db $9C,$9D,$9E,$9F
db $BC,$BD,$BE,$BF

unk5_tilepointers2:
dw Cutscene_ImageTiles1
dw unk5_tiles8
dw MOB_ship_cutscene_tiles
dw MOB_leader_point_tiles
dw unk5_tiles11
dw unk5_tiles12
dw unk5_tiles13
dw unk5_tiles14
dw unk5_tiles15
dw unk5_tiles16
dw unk5_tiles17
dw unk5_tiles18
dw unk5_tiles19
dw intro_field_tiles
dw unk5_tiles21
dw unk5_tiles22
dw unk5_tiles23

;do soundtest
Check_For_SoundTest:
    ;d <- Sound_Test_Inputs[soundtest_i]
    ld a, [soundtest_i]
    ld hl, Sound_Test_Inputs
    add l
    ld l, a
    ld a, h
    adc 0
    ld h, a
    ld d, [hl]

    ;if INPUT_PRESS matches, jump
    ldh a, [INPUT_PRESS]
    cp d
    jp z, .correct_input
    ;else,

    ;if INPUT_PRESS is nothing, ignore
    and a
    jp z, .end
    ;else,

    ;reset soundtest_i
    xor a
    ld [soundtest_i], a
    jr .end

    .correct_input:
    ;soundtest_i++
    ld a, [soundtest_i]
    inc a
    ld [soundtest_i], a

    ;if you haven't completed, jump to end
    cp Sound_Test_Inputs_END-Sound_Test_Inputs
    jp nz, .end
    ;else,

    ld a, 9
    ld [sceneState], a

    xor a
    ld [procState], a

    ;do something with music
    call Call_000_0a65

    or 1

    ret


    .end:
    xor a
    ret

Sound_Test_Inputs:
    db PADF_UP
    db PADF_UP
    db PADF_RIGHT
    db PADF_RIGHT
    db PADF_DOWN
    db PADF_DOWN
    db PADF_LEFT
    db PADF_LEFT
Sound_Test_Inputs_END:

jr_005_7431:
    ld a, [procState]
    ld de, .jumplist_default
    push de
    rst $00
    .jumplist:
    dw .jumplist_entry1
    dw .jumplist_entry2
    dw .jumplist_entry3
    dw jr_005_74ca
    dw jr_005_74d9
.jumplist_default:
    ret

.jumplist_entry1:
    ;start fade
    ld a, PALFADE_NTL
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    ret

.jumplist_entry2:
    ;do fade with speed $10
    ld a, $10
    call Fade_Proc

    jr z, .jump2_exit
    ;when done,
    ;procState++
    ld a, [procState]
    inc a
    ld [procState], a

    .jump2_exit:
    ret

.jumplist_entry3:
    ld hl, unk_cb2c
    res 1, [hl]
    bit 7, [hl]
    jr nz, jr_005_7489

    ld a, [unk_cb26]
    inc a
    cp $03
    jr nz, jr_005_7474

    xor a

jr_005_7474:
    ld [unk_cb26], a
    ld d, $00
    cp $00
    jr z, jr_005_7485

    ld d, $01
    cp $01
    jr z, jr_005_7485

    ld d, $06

jr_005_7485:
    ld a, d
    ld [currentStage], a

jr_005_7489:
    xor a
    ld [titleDemoTimer], a
    ld [titleDemoTimer+1], a
    ld [unk_cb29], a
    ld a, $00
    ld [holdTimer], a
    ld a, [unk_cb2c]
    bit 7, a
    jr z, jr_005_74a4

    ld hl, $d000
    jr jr_005_74b8

jr_005_74a4:
    ld hl, $6000
    ld a, [unk_cb26]
    cp $00
    jr z, jr_005_74b8

    ld hl, $6800
    cp $01
    jr z, jr_005_74b8

    ld hl, $7000

jr_005_74b8:
    ld a, h
    ld [unk_cb28], a
    ld a, l
    ld [unk_cb27], a
    ld a, $08
    ld [sceneState], a
    xor a
    ld [procState], a
    ret


jr_005_74ca:
    ld a, PALFADE_NTL
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    ld a, [procState]
    inc a
    ld [procState], a
    ret

jr_005_74d9:
    ld a, $10
    call Fade_Proc
    jr z, jr_005_752a

    ld a, [unk_cb2c]
    push af
    xor a
    ld [demoing], a
    ld [unk_c983], a
    ld [titleDemoTimer], a
    ld [titleDemoTimer+1], a
    ld [unk_cb2c], a
    call StartActorCleanup
    call Clear_tile_anims
    pop af
    bit 7, a
    jr z, jr_005_7521

    ld hl, currentStage
    inc [hl]
    ld a, $04
    ld [sceneState], a
    xor a
    ld [procState], a
    ld a, [currentStage]
    cp $08
    jr c, jr_005_752a

    call Call_000_0a65
    ld a, $05
    ld [sceneState], a
    xor a
    ld [procState], a
    jr jr_005_752a

jr_005_7521:
    ld a, $02
    ld [sceneState], a
    xor a
    ld [procState], a

jr_005_752a:
    ret


sceneState0_logo_proc:
    ld a, [procState]
    ld de, .jumplist_default
    push de
    ;do jumptable
    rst $00
    .jumplist:
    dw .jumpentry1
    dw .jumpentry2
    dw .jumpentry3
    dw .jumpentry4
    dw .jumpentry5
    dw .jumpentry6
    dw .jumpentry7
.jumplist_default:
    ret

.jumpentry1:
    ld a, 2
    ld [unk_cb26], a

    ld a, [procState]
    inc a
    ld [procState], a
    ld a, [procState]
    inc a
    ld [procState], a

    ret

.jumpentry2:
    ret

.jumpentry3:
    LCDC_OFF_SAFE

    ;set procState to 4
    ld a, [procState]
    inc a
    ld [procState], a

    ret

.jumpentry4: ;this is when it is loaded
    ;set the stage to $15
    ld a, $15
    ld [currentStage], a
    ;load the image
    call Do_Load_Image

    ;draw bg
    ld de, _SCRN0
    ld hl, jss_logo_tiles
    call Draw_EntireScreenTiles

    ;fade in from white
    ld a, PALFADE_LTN
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    ;turn lcdc back on
    LCDC_ON

    ;set currentStage (timer) to 120
    ld a, 120
    ld [currentStage], a

    ;set procState to 5
    ld a, [procState]
    inc a
    ld [procState], a
    ret

.jumpentry5: ;this is when it is fading in
    ld a, $10
    call Fade_Proc
    jr z, .skip_jumpentry5

    ;set procState to 6
    ld a, [procState]
    inc a
    ld [procState], a

    .skip_jumpentry5:
    ret

.jumpentry6: ;this is when it is waiting to fade out
    ;currentStage--
    ld hl, currentStage
    dec [hl]
    ;skip if > 0
    jr nz, .jumpentry6_not_finished

    ld a, PALFADE_NTL
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    ;set procState to 7
    ld a, [procState]
    inc a
    ld [procState], a

    .jumpentry6_not_finished:
    ret


.jumpentry7: ;this is when it is fading out
    ld a, $10
    call Fade_Proc
    jr z, .jumpentry7_not_done

    ;set sceneState to 2
    ld a, 2
    ld [sceneState], a

    ;reset procState
    xor a
    ld [procState], a

    .jumpentry7_not_done:
    ret

jss_logo_tiles:
    db 20, 18
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $0a, $0b, $ff, $ff, $ff, $ff
    db $ff, $20, $21, $22, $23, $24, $25, $26, $27, $28, $29, $2a, $2b, $2c, $2d, $2e, $2f, $30, $31, $ff
    db $ff, $40, $41, $42, $43, $44, $45, $46, $47, $48, $49, $4a, $4b, $4c, $4d, $4e, $4f, $50, $51, $ff
    db $ff, $60, $61, $62, $63, $64, $65, $66, $67, $68, $69, $6a, $6b, $6c, $6d, $6e, $6f, $70, $71, $ff
    db $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $8c, $8d, $8e, $8f, $90, $91, $ff
    db $ff, $a0, $a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $aa, $ab, $ac, $ad, $ae, $af, $b0, $b1, $ff
    db $ff, $c0, $c1, $c2, $c3, $c4, $c5, $c6, $c7, $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf, $d0, $d1, $ff
    db $ff, $e0, $e1, $e2, $e3, $e4, $e5, $e6, $e7, $e8, $e9, $ea, $eb, $ec, $ed, $ee, $ef, $f0, $f1, $ff
    db $ff, $12, $13, $14, $15, $16, $17, $18, $19, $1a, $92, $93, $94, $95, $96, $97, $98, $99, $9a, $ff
    db $ff, $32, $33, $34, $35, $36, $37, $38, $39, $3a, $b2, $b3, $b4, $b5, $b6, $b7, $b8, $b9, $ba, $ff
    db $ff, $52, $53, $54, $55, $56, $57, $58, $59, $5a, $d2, $d3, $d4, $d5, $d6, $d7, $d8, $d9, $da, $ff
    db $ff, $72, $73, $74, $75, $76, $77, $78, $79, $7a, $f2, $f3, $f4, $f5, $f6, $f7, $f8, $f9, $fa, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff

jss_logo_tiles_pointer:
    dw jss_logo_tiles
