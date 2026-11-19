SECTION "ROM Bank $002", ROMX[$4000], BANK[$2]

    ret

;iterate over actors?
b2_root_2:
    ld d, MAX_ACTORS
    ld bc, actors

jr_002_4006:
    ld hl, ACTOR_actorType
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_002_404f

    push de
    ld de, b2_jptable_common
    push de
    rst $00
b2_jptable:
    dw null_type ;0
    dw null_type ;1
    dw player_actor ;2
    dw null_type ;3
    dw jr_002_75c9 ;4
    dw null_type ;5
    dw Jump_002_75e2 ;6
    dw null_type ;7
    dw null_type ;8
    dw null_type ;9
    dw null_type ;$A
    dw Jump_002_5f21 ;$B
    dw jr_002_5f4d ;$C
    dw Jump_002_726f ;$D
    dw Jump_002_7387
    dw jr_002_74c0
    dw jr_002_7f67
    dw Jump_002_6ec6
    dw jr_002_6da2
    dw jr_002_6b27
    dw null_type
    dw Jump_002_699d
    dw Jump_002_682a
    dw jr_002_6595
    dw Jump_002_64de
    dw jr_002_7f73
    dw jr_002_61c6
    dw jr_002_7fa1
    dw jr_002_6161
b2_jptable_common:
    pop de
jr_002_404f:
    ;go to next entry?
    ld hl, ACTOR_sizeof
    add hl, bc
    ld b, h
    ld c, l
    ;i--
    dec d
    ;if i > 0, keep iterating
    jr nz, jr_002_4006

    ;$c81e++
    ld hl, $c81e
    inc [hl]

    ret

;null case
null_type:
    ret

;is player actor
player_actor:
    ld a, [playerState]
    bit 1, a
    jr nz, jr_002_40a0

    bit 4, a
    jr nz, jr_002_40a0

    get_actor_value $1e
    and a
    jr z, jr_002_407a

    call Call_002_429a
    call Call_002_40a1
    call Call_002_41b0

jr_002_407a:
    get_actor_value $1e
    ld de, jr_002_40a0
    push de
    rst $00
b2_jptable2:
    dw jr_002_4345
    dw player_state_normal
    dw player_state_pushing
    dw null_type
    dw player_state_falling
    dw player_state_jumpprep
    dw player_state_ball
    dw null_type
    dw player_state_dead
    dw null_type
    dw player_state_deadfalling
    dw null_type
    dw Jump_002_4724
    dw jr_002_4776
jr_002_40a0:
    ret


Call_002_40a1:
    get_actor_value $13
    and a
    jp z, .Jump_002_41af

    cp 2
    jr z, .jr_002_4128

    cp 3
    jp z, .Jump_002_4133

    ld a, $10
    call Play_Mus

    ld hl, unk_c983
    res 1, [hl]

    set_actor_value $1e, 8

    ;val0.0 = 1
    ld hl, 0
    add hl, bc
    set 0, [hl]

    xor a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ld de, $c2e0
    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $05
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $1a
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $08
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr z, .jr_002_4112

    ld a, $05
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld hl, $0005
    add hl, de
    ld [hl], a
    jp .jr_002_41a9


    .jr_002_4112:
    ld a, $07
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $18
    ld hl, $0005
    add hl, de
    ld [hl], a
    jp .jr_002_41a9


    .jr_002_4128:
    ld hl, $000f
    add hl, bc
    ld [hl], $ce
    inc hl
    ld [hl], $f4
    jr .jr_002_41a9

    .Jump_002_4133:
    ld hl, $c982
    set 2, [hl]
    ld hl, $c2e0
    res 2, [hl]
    ld hl, unk_c983
    res 1, [hl]
    ld a, $0c
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $ff
    ld hl, $000d
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ld hl, $0014
    add hl, bc
    ld a, [hl]
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, $02
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld hl, $0000
    add hl, bc
    set 0, [hl]
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr z, .jr_002_418f

    ld hl, $0000
    add hl, bc
    bit 5, [hl]
    jr nz, .jr_002_4186

    ld a, $09
    ld hl, $000a
    add hl, bc
    ld [hl], a
    jr .jr_002_41a9

    .jr_002_4186:
    ld a, $0a
    ld hl, $000a
    add hl, bc
    ld [hl], a
    jr .jr_002_41a9

    .jr_002_418f:
    ld hl, $0000
    add hl, bc
    bit 5, [hl]
    jr nz, .jr_002_41a0

    ld a, $07
    ld hl, $000a
    add hl, bc
    ld [hl], a
    jr .jr_002_41a9

    .jr_002_41a0:
    ld a, $08
    ld hl, $000a
    add hl, bc
    ld [hl], a
    jr .jr_002_41a9

    .jr_002_41a9:
    xor a
    ld hl, $0013
    add hl, bc
    ld [hl], a

    .Jump_002_41af:
    ret


Call_002_41b0:
    ld hl, $0000
    add hl, bc
    bit 0, [hl]
    jp nz, .Jump_002_4299

    ld hl, $001c
    add hl, bc
    res 3, [hl]
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld hl, $001c
    add hl, bc
    cp $06
    jp nc, .Jump_002_41d1

    res 2, [hl]
    jr .jr_002_41d3

    .Jump_002_41d1:
    set 2, [hl]

    .jr_002_41d3:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    cp $04
    jp nc, .Jump_002_423c

    call Call_002_4a2a
    jr nz, .jr_002_420e

    ld a, $04
    ld hl, $001e
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $000f
    add hl, bc
    ld [hl+], a
    ld [hl], $01
    ld hl, $000e
    add hl, bc
    ld [hl], a
    ld a, $ff
    ld hl, $0009
    add hl, bc
    ld [hl], a
    ld a, $02
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $ff
    ld hl, $000d
    add hl, bc
    ld [hl], a
    jp .Jump_002_4299


    .jr_002_420e:
    ldh a, [INPUT_HOLD]
    bit PADB_B, a
    jr z, .jr_002_421e

    ld a, $02
    ld hl, $001e
    add hl, bc
    ld [hl], a
    jp .Jump_002_4299


    .jr_002_421e:
    ldh a, [INPUT_PRESS]
    bit PADB_A, a
    jp z, .Jump_002_4299

    ld a, $05
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $03
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $ff
    ld hl, $000d
    add hl, bc
    ld [hl], a
    jr .Jump_002_4299

    .Jump_002_423c:
    cp $06
    jp nz, .Jump_002_4299

    ld hl, $001c
    add hl, bc
    ld a, [hl]
    bit 0, a
    jr nz, .jr_002_4256

    ldh a, [INPUT_PRESS]
    bit PADB_A, a
    jr z, .Jump_002_4299

    ld hl, $001c
    add hl, bc
    set 0, [hl]

    .jr_002_4256:
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $28
    jp c, .Jump_002_4289

    ld hl, $0002
    add hl, bc
    ld d, [hl]
    inc hl
    ld e, [hl]
    xor a
    ld [hl], a
    dec hl
    ld [hl], a
    push de
    ld hl, $001c
    add hl, bc
    res 2, [hl]
    res 1, [hl]
    call Call_002_4b4a
    pop de
    push af
    ld hl, $0002
    add hl, bc
    ld [hl], d
    inc hl
    ld [hl], e
    ld hl, $001c
    add hl, bc
    set 2, [hl]
    pop af
    jr nz, .Jump_002_4299

    .Jump_002_4289:
    ld a, $04
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $05
    ld hl, $000a
    add hl, bc
    ld [hl], a
    jr .Jump_002_4299

    .Jump_002_4299:
    ret


Call_002_429a:
    get_actor_value $1b
    and a
    jr z, .jr_002_42bc

    dec a
    ld [hl], a
    jr z, .jr_002_42b4

    and %00000011
    jr nz, .jr_002_42bc

    ;val0 ^= %00000100
    get_actor_value 0
    xor %00000100
    ld [hl], a
    jr .jr_002_42bc

    .jr_002_42b4:
    ;val0.1 = 0
    ;val0.2 = 1
    ld hl, 0
    add hl, bc
    res 1, [hl]
    set 2, [hl]

    .jr_002_42bc:
    get_actor_value $19
    and a
    jr z, .jr_002_4305

    get_actor_value $19
    dec [hl]
    jr nz, .jr_002_42eb

    dec hl
    dec [hl]
    jr z, .jr_002_42d5

    inc hl
    ld [hl], $3c
    jr .jr_002_42eb

    .jr_002_42d5:
    ;val0.4 = 0
    ld hl, 0
    add hl, bc
    res 4, [hl]

    ld hl, unk_c983
    bit 2, [hl]
    jr nz, .jr_002_4305

    bit 0, [hl]
    jr nz, .jr_002_4305

    call Load_Stage_Music
    jr .jr_002_4305

    .jr_002_42eb:
    get_actor_value $18
    cp 3
    jr nc, .jr_002_4305

    get_actor_value $19
    and %00000011
    jr nz, .jr_002_4305

    ;val0 ^= %00010000
    get_actor_value 0
    xor %00010000
    ld [hl], a

    .jr_002_4305:
    ld hl, $17
    add hl, bc
    bit 0, [hl]
    jr z, .jr_002_4319

    res 0, [hl]
    ld hl, $0004
    add hl, bc
    inc [hl]
    call Call_002_4870
    jr .jr_002_432b

    .jr_002_4319:
    ld hl, $0017
    add hl, bc
    bit 1, [hl]
    jr z, .jr_002_432b

    res 1, [hl]
    ld hl, $0004
    add hl, bc
    dec [hl]
    call Call_002_494c

    .jr_002_432b:
    get_actor_value $16
    and a
    jr z, .jr_002_4344

    get_actor_value $16
    dec [hl]
    jr nz, .jr_002_4344

    dec hl
    dec [hl]
    jr z, .jr_002_4344

    inc hl
    ld [hl], $3c
    jr .jr_002_4344

    .jr_002_4344:
    ret


jr_002_4345:
    ld a, $00
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $01
    call Interpret_AnimSet
    ld a, [playerState]
    bit 0, a
    jr z, .jr_002_4368

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld hl, $0011
    add hl, bc
    ld [hl], $50
    inc hl
    ld [hl], $00

    .jr_002_4368:
    ret

player_state_normal:
    ld hl, $c982
    res 2, [hl]

    set_actor_value 6, 4

    ldh a, [INPUT_HOLD]
    bit PADB_RIGHT, a
    jr z, .no_right

    set_actor_value $a, 1

    ;val0.5 = 0
    ld hl, 0
    add hl, bc
    res 5, [hl]

    set_actor_value 7, 8

    call Call_002_47a1
    jr .do_move

    .no_right:
    bit PADB_LEFT, a
    jr z, .no_left

    set_actor_value $a, 1
    ;val0.5 = 1
    ld hl, 0
    add hl, bc
    set 5, [hl]

    set_actor_value 7, $18

    call Call_002_47a1
    jr .do_move

    .no_left:
    set_actor_value $a, 0
    call Call_002_4bad
    ld hl, $1f
    add hl, bc
    ld [hl], a
    jr .end

    .do_move:
    ;move
    SWAP_AND_CALL MOVE_ACTOR

    ldh a, [INPUT_HOLD]
    bit PADB_RIGHT, a
    jr z, .not_right_2

    call Call_002_4870
    jr .end

    .not_right_2:
    bit PADB_LEFT, a
    jr z, .end

    call Call_002_494c
    jr .end

    .end:
    ld a, $01
    call Interpret_AnimSet
    ret

player_state_pushing:
    ld a, $02
    ld hl, $0006
    add hl, bc
    ld [hl], a

    ldh a, [INPUT_HOLD]
    bit PADB_RIGHT, a
    jr z, .not_right

    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld hl, $0000
    add hl, bc
    res 5, [hl]
    ld a, $04
    ld hl, $000a
    add hl, bc
    ld [hl], a
    jr .jr_002_441f

    .not_right:
    bit PADB_LEFT, a
    jr z, .not_left

    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld hl, $0000
    add hl, bc
    set 5, [hl]
    ld a, $04
    ld hl, $000a
    add hl, bc
    ld [hl], a

    .jr_002_441f:
    SWAP_AND_CALL MOVE_ACTOR

    ldh a, [INPUT_HOLD]
    bit PADB_RIGHT, a
    jr z, .not_hold_right

    call Call_002_5c66
    jr .not_hold_left

    .not_hold_right:
    bit PADB_LEFT, a
    jr z, .not_hold_left

    call Call_002_5d50
    jr .not_hold_left

    .not_left:
    ld a, $06
    ld hl, $000a
    add hl, bc
    ld [hl], a
    call Call_002_4bad
    ld de, $c2e0
    xor a
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld hl, $0001
    add hl, de
    ld [hl], a

    .not_hold_left:
    ld a, $01
    call Interpret_AnimSet
    ldh a, [INPUT_HOLD]
    bit PADB_B, a
    jr nz, .hold_b

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld hl, $0017
    add hl, bc
    res 2, [hl]

    .hold_b:
    ret

player_state_falling:
    ;val1d++
    ld hl, $1d
    add hl, bc
    inc [hl]

    ldh a, [INPUT_HOLD]
    bit PADB_RIGHT, a
    jr z, .jr_002_447f

    ;val0.5 = 0
    ld hl, 0
    add hl, bc
    res 5, [hl]
    jr .jr_002_448b

    .jr_002_447f:
    bit 5, a
    jr z, .jr_002_448b

    ;val0.5 = 1
    ld hl, 0
    add hl, bc
    set 5, [hl]
    jr .jr_002_448b

    .jr_002_448b:
    get_actor_value $1d
    and %00000011
    jp nz, .Jump_002_44a9

    get_actor_value $e
    and a
    jp z, .Jump_002_44a9

    bit 7, a
    jp nz, .Jump_002_44a7

    dec a
    ld [hl], a
    jr .Jump_002_44a9

    .Jump_002_44a7:
    inc a
    ld [hl], a

    .Jump_002_44a9:
    call Call_002_4812
    jp z, .Jump_002_453c

    ;play sfx
    push hl
    push af
    ld hl, SFX_Unk15
    ld a, 4
    call Play_SFX
    pop af
    pop hl

    set_actor_value $1e, 1

    ld de, $c2a0
    ld a, $02
    call Call_000_26c7
    jp nz, .Jump_002_453c

    set_actor_value_de 0, 8
    set_actor_value_de 1, $b

    ;val4 -= 6
    ;to de
    get_actor_value 4
    sub 6
    ld hl, 4
    add hl, de
    ld [hl], a

    ;val5
    ;to de
    get_actor_value 5
    ld hl, 5
    add hl, de
    ld [hl], a

    set_actor_value_de 7, $18
    set_actor_value_de 6, 2

    ld de, $c2a0
    ld a, $02
    call Call_000_26c7
    jp nz, .Jump_002_453c

    set_actor_value_de 0, $28
    set_actor_value_de 1, $b

    ;val4 += 6
    ;to de
    get_actor_value 4
    add 6
    ld hl, 4
    add hl, de
    ld [hl], a


    ;val5
    ;to de
    get_actor_value 5
    ld hl, 5
    add hl, de
    ld [hl], a

    set_actor_value_de 7, $8
    set_actor_value_de 6, 2

    .Jump_002_453c:
    ld a, $01
    call Interpret_AnimSet
    ret

player_state_jumpprep:
    call Call_002_4a2a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    call Call_002_5028
    push af
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    pop af
    jr z, .jr_002_4569

    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $06
    jr nz, .jr_002_4569

    ld hl, $001c
    add hl, de
    set 2, [hl]

    .jr_002_4569:
    ld a, $01
    call Interpret_AnimSet
    jr z, .jr_002_458c

    ld a, $06
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld hl, $000f
    add hl, bc
    ld [hl], $ce
    inc hl
    ld [hl], $f4
    xor a
    ld hl, $000e
    add hl, bc
    ld [hl], a
    ld hl, $001c
    add hl, bc
    res 0, [hl]

    .jr_002_458c:
    ret

player_state_ball:
    ld hl, $001c
    add hl, bc
    res 4, [hl]
    ld hl, $001d
    add hl, bc
    inc [hl]
    ldh a, [INPUT_PRESS]
    and PADF_LEFT | PADF_RIGHT
    jp z, .not_both

    xor a
    ld hl, $001d
    add hl, bc
    ld [hl], a

    .not_both:
    ldh a, [INPUT_HOLD]
    bit PADB_RIGHT, a
    jr z, .not_right

    ld hl, $0000
    add hl, bc
    res 5, [hl]
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    and $01
    jp nz, .Jump_002_4609

    ld hl, $000e
    add hl, bc
    ld a, [hl]
    cp $06
    jp z, .Jump_002_4609

    inc a
    ld [hl], a
    jr .Jump_002_4609

    .not_right:
    bit PADB_LEFT, a
    jr z, .not_left

    ld hl, $0000
    add hl, bc
    set 5, [hl]
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    and $01
    jp nz, .Jump_002_4609

    ld hl, $000e
    add hl, bc
    ld a, [hl]
    cp $fa
    jp z, .Jump_002_4609

    dec a
    ld [hl], a
    jr .Jump_002_4609

    .not_left:
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    and $03
    jp nz, .Jump_002_4609

    ld hl, $000e
    add hl, bc
    ld a, [hl]
    and a
    jp z, .Jump_002_4609

    bit 7, a
    jp nz, .Jump_002_4607

    dec a
    ld [hl], a
    jr .Jump_002_4609

    .Jump_002_4607:
    inc a
    ld [hl], a

    .Jump_002_4609:
    call Call_002_4c67
    jr z, .jr_002_465e

    ld hl, $001c
    add hl, bc
    res 0, [hl]
    bit 4, [hl]
    jr z, .jr_002_4623

    ld hl, $000f
    add hl, bc
    ld [hl], $00
    inc hl
    ld [hl], $ed
    jr .jr_002_465e

    .jr_002_4623:
    ld hl, $0016
    add hl, bc
    ld a, [hl]
    and a
    jr z, .jr_002_4642

    ;play sfx
    push hl
    push af
    ld hl, SFX_Unk5
    ld a, 1
    call Play_SFX
    pop af
    pop hl

    ld hl, $000f
    add hl, bc
    ld [hl], $00
    inc hl
    ld [hl], $ed
    jr .jr_002_465e

    .jr_002_4642:
    ld hl, unk_cb2e
    bit 5, [hl]
    jr nz, .jr_002_4655

    ;play sfx
    push hl
    push af
    ld hl, SFX_Unk15
    ld a, 4
    call Play_SFX
    pop af
    pop hl

    .jr_002_4655:
    ld hl, $000f
    add hl, bc
    ld [hl], $ce
    inc hl
    ld [hl], $f4

    .jr_002_465e:
    ld hl, $000f
    add hl, bc
    ld a, [hl+]
    bit 7, [hl]
    jr z, .jr_002_4672

    ld hl, $0002
    add hl, bc
    ld [hl], $03
    inc hl
    ld [hl], $00
    jr .jr_002_467b

    .jr_002_4672:
    ld hl, $0002
    add hl, bc
    ld [hl], $04
    inc hl
    ld [hl], $00

    .jr_002_467b:
    ret

;not called????
jr_002_467c:
    ld a, $01
    call Interpret_AnimSet
    jr z, .jr_002_4694

    ld hl, $001a
    add hl, bc
    ld a, [hl]
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $78
    ld hl, $001b
    add hl, bc
    ld [hl], a

    .jr_002_4694:
    ret

player_state_dead:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    cp $08
    jp nc, .Jump_002_46c4

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $02
    ld [hl], a
    ld de, $c2e0
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr z, .jr_002_46bd

    sub $10
    ld hl, $0005
    add hl, de
    ld [hl], a
    jr .Jump_002_46c4

    .jr_002_46bd:
    sub $18
    ld hl, $0005
    add hl, de
    ld [hl], a

    .Jump_002_46c4:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    cp $40
    jp c, .Jump_002_46e9

    ld a, $0a
    ld hl, $001e
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $000f
    add hl, bc
    ld [hl+], a
    ld [hl], $01
    ld hl, $000e
    add hl, bc
    ld [hl], a
    ld a, $ff
    ld hl, $0009
    add hl, bc
    ld [hl], a

    .Jump_002_46e9:
    ret

player_state_deadfalling:
    call Call_000_22e6
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld de, $c2e0
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr z, .jr_002_4706

    sub $10
    ld hl, $0005
    add hl, de
    ld [hl], a
    jr .jr_002_470d

    .jr_002_4706:
    sub $18
    ld hl, $0005
    add hl, de
    ld [hl], a

    .jr_002_470d:
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $c8
    jp c, .Jump_002_4723

    ld a, $09
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld hl, playerState
    set 3, [hl]

    .Jump_002_4723:
    ret

Jump_002_4724:
    ld hl, $001f
    add hl, bc
    inc [hl]
    ld de, $c2e0
    ld hl, $0004
    add hl, de
    ld a, [hl]
    ld [unk_c821], a
    ld hl, $0005
    add hl, de
    ld a, [hl]
    ld [unk_c823], a

    SWAP_AND_CALL jr_001_5ff7

    ld a, [unk_c821]
    cp $02
    jp c, Jump_002_475c

    ld a, [fade_speed]
    ld hl, $0007
    add hl, bc
    ld [hl], a

    SWAP_AND_CALL MOVE_ACTOR


Jump_002_475c:
    ld a, $01
    call Interpret_AnimSet
    jr z, jr_002_4775

    ld a, $0d
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld hl, $0000
    add hl, bc
    res 2, [hl]
    ld hl, $c982
    res 2, [hl]

jr_002_4775:
    ret

jr_002_4776:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    cp $28
    jr z, jr_002_4787

    cp $8c
    jr z, jr_002_478e

    jr jr_002_47a0

jr_002_4787:
    ld a, $10
    call Play_Mus
    jr jr_002_47a0

jr_002_478e:
    ld a, $09
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld hl, playerState
    set 3, [hl]
    xor a
    ld hl, $001f
    add hl, bc
    ld [hl], a

jr_002_47a0:
    ret


Call_002_47a1:
    get_actor_value $1f
    and a
    jr nz, .jr_002_4806

    ld de, $c2a0
    ld a, $02
    call Call_000_26c7
    jp nz, .Jump_002_4805

    set_actor_value_de 1, $b

    get_actor_value 5
    ;val5
    ;to de
    ld hl, 5
    add hl, de
    ld [hl], a

    set_actor_value_de 6, 2

    get_actor_value 4

    ld hl, 0
    add hl, bc
    bit 5, [hl]
    jr nz, .jr_002_47f0

    sub 6
    ld hl, 4
    add hl, de
    ld [hl], a

    set_actor_value_de 7, $18
    set_actor_value_de 0, 8
    jr .Jump_002_4805

    .jr_002_47f0:
    add 6
    ld hl, 4
    add hl, de
    ld [hl], a

    set_actor_value_de 0, $28
    set_actor_value_de 7, 8

    .Jump_002_4805:
    xor a

    .jr_002_4806:
    inc a
    cp $14
    jr nz, .jr_002_480c

    xor a

    .jr_002_480c:
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ret


Call_002_4812:
    call Call_000_2365
    ld hl, $000e
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_002_4829

    bit 7, a
    jr nz, jr_002_4826

    call Call_002_4870
    jr jr_002_4829

jr_002_4826:
    call Call_002_494c

jr_002_4829:
    call Call_000_2393
    ld hl, $000f
    add hl, bc
    ld a, [hl+]
    bit 7, [hl]
    jr z, jr_002_4865

    or [hl]
    jr z, jr_002_486e

    call Call_002_4b1f
    jr z, jr_002_486e

    cp $02
    jr z, jr_002_4850

    ld a, [unk_c827]
    ld d, a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub d
    add $10
    ld [hl], a
    jr jr_002_485c

jr_002_4850:
    ld hl, $0005
    add hl, de
    ld a, [hl]
    add $18
    ld hl, $0005
    add hl, bc
    ld [hl], a

jr_002_485c:
    xor a
    ld hl, $000f
    add hl, bc
    ld [hl+], a
    ld [hl], a
    jr jr_002_486e

jr_002_4865:
    call Call_002_4a2a
    jr z, jr_002_486e

    or $01
    jr jr_002_486f

jr_002_486e:
    xor a

jr_002_486f:
    ret


Call_002_4870:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, .jr_002_494b

    ld hl, $001c
    add hl, bc
    set 1, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_5028
    jp nz, .Jump_002_4919

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, .jr_002_4906

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $20
    jp c, .Jump_002_4904

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, .jr_002_4906

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $28
    jp c, .Jump_002_4904

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $18
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, .jr_002_4906

    .Jump_002_4904:
    jr .jr_002_494b

    .jr_002_4906:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld [hl], a
    ld hl, $000e
    add hl, bc
    ld [hl], $00
    jr .jr_002_494b

    .Jump_002_4919:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $12
    jp c, .Jump_002_4939

    ld hl, $001a
    add hl, de
    ld a, [hl]
    add $07
    push af
    ld hl, $0004
    add hl, de
    ld a, [hl]
    pop de
    sub d
    ld hl, $0004
    add hl, bc
    ld [hl], a
    jr .jr_002_4945

    .Jump_002_4939:
    ld hl, $0004
    add hl, de
    ld a, [hl]
    sub $0f
    ld hl, $0004
    add hl, bc
    ld [hl], a

    .jr_002_4945:
    ld hl, $000e
    add hl, bc
    ld [hl], $00

    .jr_002_494b:
    ret


Call_002_494c:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $10
    jp c, .jr_002_4a29

    ld hl, $001c
    add hl, bc
    set 1, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_5028
    jp nz, .Jump_002_49f7

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, .jr_002_49e2

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $20
    jp c, .Jump_002_49e0

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, .jr_002_49e2

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $28
    jp c, .Jump_002_49e0

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $18
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, .jr_002_49e2

    .Jump_002_49e0:
    jr .jr_002_4a29

    .jr_002_49e2:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    add $10
    ld [hl], a
    ld hl, $000e
    add hl, bc
    ld [hl], $00
    jr .jr_002_4a29

    .Jump_002_49f7:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $12
    jp c, .Jump_002_4a17

    ld hl, $001a
    add hl, de
    ld a, [hl]
    add $07
    push af
    ld hl, $0004
    add hl, de
    ld a, [hl]
    pop de
    add d
    ld hl, $0004
    add hl, bc
    ld [hl], a
    jr .jr_002_4a23

    .Jump_002_4a17:
    ld hl, $0004
    add hl, de
    ld a, [hl]
    add $0f
    ld hl, $0004
    add hl, bc
    ld [hl], a

    .jr_002_4a23:
    ld hl, $000e
    add hl, bc
    ld [hl], $00

    .jr_002_4a29:
    ret


Call_002_4a2a:
    ld hl, $001c
    add hl, bc
    set 5, [hl]
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4abf

    ld hl, $001c
    add hl, bc
    set 1, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_002_51b5
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4a77

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $06
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4ac2

Jump_002_4a77:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $10
    jp c, Jump_002_4abf

    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4ac2

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $10
    jp c, Jump_002_4abf

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4abf

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    call Call_002_5028
    push af
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    pop af
    jr nz, jr_002_4ad4

Jump_002_4abf:
    xor a
    jr jr_002_4b18

jr_002_4ac2:
    ld a, [unk_c827]
    ld d, a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub d
    ld [hl], a
    call SetCheckpointOnTouch
    or $01
    jr jr_002_4b18

jr_002_4ad4:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $12
    jp c, Jump_002_4af8

    ld hl, $001c
    add hl, de
    set 2, [hl]
    ld hl, $001b
    add hl, de
    ld a, [hl]
    push af
    ld hl, $0005
    add hl, de
    ld a, [hl]
    pop de
    sub d
    ld hl, $0005
    add hl, bc
    ld [hl], a
    jr jr_002_4b13

Jump_002_4af8:
    ld hl, $0005
    add hl, de
    ld a, [hl]
    sub $10
    ld hl, $0005
    add hl, bc
    ld [hl], a
    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $06
    jr nz, jr_002_4b13

    ld hl, $001c
    add hl, de
    set 2, [hl]

jr_002_4b13:
    call SetCheckpointOnTouch
    or $01

jr_002_4b18:
    ld hl, $001c
    add hl, bc
    res 5, [hl]
    ret


Call_002_4b1f:
    ld hl, $001c
    add hl, bc
    set 6, [hl]
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $28
    jp c, Jump_002_4b9b

    ld hl, $001c
    add hl, bc
    set 1, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5

Call_002_4b4a:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4b70

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $06
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $18
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4b9e

Jump_002_4b70:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $10
    jp c, Jump_002_4b9b

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $18
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4b9e

    call Call_002_5028
    jr nz, jr_002_4ba3

Jump_002_4b9b:
    xor a
    jr jr_002_4ba6

jr_002_4b9e:
    ld a, $01
    and a
    jr jr_002_4ba6

jr_002_4ba3:
    ld a, $02
    and a

jr_002_4ba6:
    ld hl, $001c
    add hl, bc
    res 6, [hl]
    ret


Call_002_4bad:
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $28
    jp c, Jump_002_4c5b

    ld hl, $001c
    add hl, bc
    set 1, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4c14

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $05
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $18
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4c5e

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $05
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4c5e

Jump_002_4c14:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $10
    jp c, Jump_002_4c5b

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $06
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $18
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4c5e

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $06
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4c5e

    call Call_002_5028
    jr nz, jr_002_4c63

Jump_002_4c5b:
    xor a
    jr jr_002_4c66

jr_002_4c5e:
    ld a, $01
    and a
    jr jr_002_4c66

jr_002_4c63:
    ld a, $02
    and a

jr_002_4c66:
    ret


Call_002_4c67:
    call Call_000_2365
    ld hl, $000e
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_002_4cb6

    bit 7, a
    jr nz, jr_002_4c97

    call Call_002_4cd5
    jp z, Jump_002_4cb6

    ld hl, $001c
    add hl, bc
    bit 3, [hl]
    jr nz, jr_002_4c8d

    ld hl, $000e
    add hl, bc
    ld a, [hl]
    xor a
    ld [hl], a
    jr jr_002_4cb6

jr_002_4c8d:
    ld hl, $000e
    add hl, bc
    ld a, [hl]
    cpl
    inc a
    ld [hl], a
    jr jr_002_4cb6

jr_002_4c97:
    call Call_002_4d8d
    jp z, Jump_002_4cb6

    ld hl, $001c
    add hl, bc
    bit 3, [hl]
    jr nz, jr_002_4cae

    ld hl, $000e
    add hl, bc
    ld a, [hl]
    xor a
    ld [hl], a
    jr jr_002_4cb6

jr_002_4cae:
    ld hl, $000e
    add hl, bc
    ld a, [hl]
    cpl
    inc a
    ld [hl], a

Jump_002_4cb6:
jr_002_4cb6:
    call Call_000_2393
    ld hl, $000f
    add hl, bc
    ld a, [hl+]
    bit 7, [hl]
    jr z, jr_002_4cca

    or [hl]
    jr z, jr_002_4cd3

    call Call_002_4f7f
    jr jr_002_4cd3

jr_002_4cca:
    call Call_002_4e47
    jr z, jr_002_4cd3

    or $01
    jr jr_002_4cd4

jr_002_4cd3:
    xor a

jr_002_4cd4:
    ret


Call_002_4cd5:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4d4c

    ld hl, $001c
    add hl, bc
    set 1, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_50a2
    jr nz, jr_002_4d5e

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4d26

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4d4f

Jump_002_4d26:
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $20
    jp c, Jump_002_4d4c

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4d4f

Jump_002_4d4c:
    xor a
    jr jr_002_4d8c

jr_002_4d4f:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld [hl], a
    or $01
    jr jr_002_4d8c

jr_002_4d5e:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $12
    jp c, Jump_002_4d7e

    ld hl, $001a
    add hl, de
    ld a, [hl]
    add $07
    push af
    ld hl, $0004
    add hl, de
    ld a, [hl]
    pop de
    sub d
    ld hl, $0004
    add hl, bc
    ld [hl], a
    jr jr_002_4d8a

Jump_002_4d7e:
    ld hl, $0004
    add hl, de
    ld a, [hl]
    sub $0f
    ld hl, $0004
    add hl, bc
    ld [hl], a

jr_002_4d8a:
    or $01

jr_002_4d8c:
    ret


Call_002_4d8d:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $10
    jp c, Jump_002_4e04

    ld hl, $001c
    add hl, bc
    set 1, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_50a2
    jr nz, jr_002_4e18

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4dde

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4e07

Jump_002_4dde:
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $20
    jp c, Jump_002_4e04

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4e07

Jump_002_4e04:
    xor a
    jr jr_002_4e46

jr_002_4e07:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    add $10
    ld [hl], a
    or $01
    jr jr_002_4e46

jr_002_4e18:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $12
    jp c, Jump_002_4e38

    ld hl, $001a
    add hl, de
    ld a, [hl]
    add $07
    push af
    ld hl, $0004
    add hl, de
    ld a, [hl]
    pop de
    add d
    ld hl, $0004
    add hl, bc
    ld [hl], a
    jr jr_002_4e44

Jump_002_4e38:
    ld hl, $0004
    add hl, de
    ld a, [hl]
    add $0f
    ld hl, $0004
    add hl, bc
    ld [hl], a

jr_002_4e44:
    or $01

jr_002_4e46:
    ret


Call_002_4e47:
    ld hl, $001c
    add hl, bc
    set 5, [hl]
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4ee5

    ld hl, $001c
    add hl, bc
    set 1, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_002_51b5
    ld hl, $001c
    add hl, bc
    bit 1, [hl]
    jr z, jr_002_4ea2

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $10
    jp c, Jump_002_4ea2

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4ec6

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    call Call_002_50a2
    push af
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    pop af
    jp nz, Jump_002_4f20

Jump_002_4ea2:
jr_002_4ea2:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4ec6

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $06
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4ee9

Jump_002_4ec6:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $10
    jp c, Jump_002_4ee5

    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4ee9

Jump_002_4ee5:
    xor a
    jp Jump_002_4f78


jr_002_4ee9:
    push hl
    ld hl, $001c
    add hl, bc
    bit 4, [hl]
    pop hl
    jr z, jr_002_4f0e

    ld a, [$c83e]
    ld d, a
    ld a, [$c83d]
    ld e, a
    xor a
    ld hl, $06d6
    call Call_000_0593
    push hl
    push af
    ld hl, $1d59
    ld a, $01
    call Play_SFX
    pop af
    pop hl

jr_002_4f0e:
    ld a, [unk_c827]
    ld d, a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub d
    ld [hl], a
    call SetCheckpointOnTouch
    or $01
    jr jr_002_4f78

Jump_002_4f20:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $12
    jp c, Jump_002_4f3e

    ld hl, $001b
    add hl, de
    ld a, [hl]
    push af
    ld hl, $0005
    add hl, de
    ld a, [hl]
    pop de
    sub d
    ld hl, $0005
    add hl, bc
    ld [hl], a
    jr jr_002_4f73

Jump_002_4f3e:
    ld hl, $0005
    add hl, de
    ld a, [hl]
    sub $10
    ld hl, $0005
    add hl, bc
    ld [hl], a
    ld hl, $0002
    add hl, de
    ld a, [hl]
    cp $0b
    jr nz, jr_002_4f73

    ld hl, $001c
    add hl, bc
    set 4, [hl]
    ld a, $1b
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $04
    ld hl, $001f
    add hl, de
    ld [hl], a
    push hl
    push af
    ld hl, $1d59
    ld a, $01
    call Play_SFX
    pop af
    pop hl

jr_002_4f73:
    call SetCheckpointOnTouch
    or $01

Jump_002_4f78:
jr_002_4f78:
    ld hl, $001c
    add hl, bc
    res 5, [hl]
    ret


Call_002_4f7f:
    ld hl, $001c
    add hl, bc
    set 6, [hl]
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp $20
    jp c, Jump_002_4ff1

    ld hl, $001c
    add hl, bc
    set 1, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_4fcb

    add $06
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4ff4

Jump_002_4fcb:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $10
    jp c, Jump_002_4ff1

    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_4ff4

    call Call_002_50a2
    jr nz, jr_002_500c

Jump_002_4ff1:
    xor a
    jr jr_002_5021

jr_002_4ff4:
    ld a, [unk_c827]
    ld d, a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub d
    add $10
    ld [hl], a
    xor a
    ld hl, $000f
    add hl, bc
    ld [hl+], a
    ld [hl], a
    or $01
    jr jr_002_5021

jr_002_500c:
    ld hl, $0005
    add hl, de
    ld a, [hl]
    add $10
    ld hl, $0005
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $000f
    add hl, bc
    ld [hl+], a
    ld [hl], a
    or $01

jr_002_5021:
    ld hl, $001c
    add hl, bc
    res 6, [hl]
    ret


Call_002_5028:
    ld a, [unk_c981]
    and a
    jr z, jr_002_504f

    ld de, actors+(8*ACTOR_sizeof)
    ld [fade_speed], a

jr_002_5034:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    and a
    jr z, Call_002_5041

    call Call_002_5064
    jr nz, jr_002_5061

Call_002_5041:
    ld hl, fade_speed
    dec [hl]
    jr z, jr_002_504f

    ld hl, $0020
    add hl, de
    ld d, h
    ld e, l
    jr jr_002_5034

jr_002_504f:
    ld hl, unk_c983
    bit 0, [hl]
    jr z, jr_002_505e

    ld de, $c140
    call Jump_000_3394
    jr nz, jr_002_5061

jr_002_505e:
    xor a
    jr jr_002_5063

jr_002_5061:
    or $01

jr_002_5063:
    ret


Call_002_5064:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    push af
    ld hl, $0004
    add hl, de
    ld a, [hl]
    ld h, a
    pop af
    sub h
    bit 7, a
    jr z, jr_002_5078

    cpl
    inc a

jr_002_5078:
    cp $0f
    jr nc, jr_002_50a0

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    push af
    ld hl, $0005
    add hl, de
    ld a, [hl]
    ld h, a
    pop af
    sub h
    bit 7, a
    jr z, jr_002_5098

    cpl
    inc a
    cp $10
    jr nc, jr_002_50a0

    or $01
    jr jr_002_50a1

jr_002_5098:
    cp $18
    jr nc, jr_002_50a0

    or $01
    jr jr_002_50a1

jr_002_50a0:
    xor a

jr_002_50a1:
    ret


Call_002_50a2:
    ld a, [unk_c981]
    and a
    jr z, jr_002_50c9

    ld de, actors+(8*ACTOR_sizeof)
    ld [fade_speed], a

jr_002_50ae:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    and a
    jr z, jr_002_50bb

    call Call_002_5156
    jr nz, jr_002_511d

jr_002_50bb:
    ld hl, fade_speed
    dec [hl]
    jr z, jr_002_50c9

    ld hl, $0020
    add hl, de
    ld d, h
    ld e, l
    jr jr_002_50ae

jr_002_50c9:
    ld hl, unk_c983
    bit 0, [hl]
    jr z, jr_002_511a

    ld a, [currentStage]
    cp $08
    jr z, jr_002_50db

    bit 0, a
    jr z, jr_002_5112

jr_002_50db:
    ld de, $c140
    ld hl, $0000
    add hl, de
    bit 1, [hl]
    jr nz, jr_002_5112

    ld hl, $0018
    add hl, de
    ld a, [hl]
    ld hl, $0002
    add hl, de
    ld [hl], a
    call Jump_000_3394
    jr z, jr_002_5108

    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    ld a, $01
    ld hl, $0013
    add hl, de
    ld [hl], a

jr_002_5108:
    ld hl, $0017
    add hl, de
    ld a, [hl]
    ld hl, $0002
    add hl, de
    ld [hl], a

jr_002_5112:
    ld de, $c140
    call Jump_000_3394
    jr nz, jr_002_511d

jr_002_511a:
    xor a
    jr jr_002_511f

jr_002_511d:
    or $01

jr_002_511f:
    ret


Call_002_5120:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    push af
    ld hl, $0004
    add hl, de
    ld a, [hl]
    ld h, a
    pop af
    sub h
    bit 7, a
    jr z, jr_002_5134

    cpl
    inc a

jr_002_5134:
    cp $10
    jr nc, jr_002_5154

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    push af
    ld hl, $0005
    add hl, de
    ld a, [hl]
    ld h, a
    pop af
    sub h
    bit 7, a
    jr z, jr_002_514c

    cpl
    inc a

jr_002_514c:
    cp $10
    jr nc, jr_002_5154

    or $01
    jr jr_002_5155

jr_002_5154:
    xor a

jr_002_5155:
    ret


Call_002_5156:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    push af
    ld hl, $0004
    add hl, de
    ld a, [hl]
    ld h, a
    pop af
    sub h
    bit 7, a
    jr z, jr_002_516a

    cpl
    inc a

jr_002_516a:
    cp $0f
    jr nc, jr_002_518a

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    push af
    ld hl, $0005
    add hl, de
    ld a, [hl]
    ld h, a
    pop af
    sub h
    bit 7, a
    jr z, jr_002_5182

    cpl
    inc a

jr_002_5182:
    cp $10
    jr nc, jr_002_518a

    or $01
    jr jr_002_518b

jr_002_518a:
    xor a

jr_002_518b:
    ret


Call_002_518c:
    cp $00
    jr z, jr_002_51b3

    cp $0c
    jr z, jr_002_51b3

    cp $0d
    jr z, jr_002_51b3

    cp $30
    jr z, jr_002_51b3

    cp $2e
    jr z, jr_002_51b3

    push hl
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    pop hl
    jp z, Jump_002_51af

    cp $0a
    jr z, jr_002_51b3

Jump_002_51af:
    or $01
    jr jr_002_51b4

jr_002_51b3:
    xor a

jr_002_51b4:
    ret


Call_002_51b5:
    call Call_000_2692
    push af
    push hl
    ld hl, $001c
    add hl, bc
    bit 1, [hl]
    jp z, Jump_002_5b86

    cp $00
    jp z, Jump_002_5b86

    push hl
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    pop hl
    jp z, .Jump_002_51dd

    push hl
    ld hl, $0019
    add hl, bc
    ld a, [hl]
    pop hl
    and a
    jr nz, SwitchOnTileContact

    .Jump_002_51dd:
    res 1, [hl]

SwitchOnTileContact:
    pop hl
    pop af
    push af
    push hl

    ; basically a switch case
    ; the names speak for themselves
    ;is there a reason this isnt a jumptable LMAO
    cp TILE_BLACKHOLE
    jp z, BlackHole

    cp TILE_SPIKEUP
    jp z, SpikeUp

    cp TILE_SPIKEDOWN
    jp z, SpikeDown

    cp TILE_LASTHITBREAKABLE
    jp z, LastHitBreakable

    cp TILE_FIRSTHITBREAKABLE
    jp z, FirstHitBreakable

    cp TILE_INVISIBLEGLASS
    jp z, InvisibleGlass

    cp TILE_SPRINGBLOCK
    jp z, SpringBlock

    cp TILE_WARPBOX
    jp z, WarpBox

    cp TILE_INVINCIBILITYPICKUP
    jp z, InvincibilityPickup

    cp TILE_UPBOUNCEPICKUP
    jp z, UpBouncePickup

    cp TILE_DIAMONDPICKUP_SETFLAG0
    jp z, DiamondPickup_SetFlag0

    cp TILE_DIAMONDPICKUP_SETFLAG1
    jp z, DiamondPickup_SetFlag1

    cp TILE_DIAMONDPICKUP_SETFLAG2
    jp z, DiamondPickup_SetFlag2

    cp TILE_DIAMONDPICKUP_SETFLAG3
    jp z, DiamondPickup_SetFlag3

    cp TILE_DIAMONDPICKUP_SETFLAG4
    jp z, DiamondPickup_SetFlag4

    cp TILE_GOALCARD
    jp z, GoalCard

    cp TILE_GOALCARD2
    jp z, GoalCardDupe

    cp TILE_GOALWALL_DUPE2
    jp z, GoalWall

    cp TILE_BOUNCEBALL
    jp z, BounceBall

    cp TILE_CONVEYORRIGHT
    jp z, ConveyorRight

    cp TILE_CONVEYORLEFT
    jp z, ConveyorLeft

    cp TILE_LIFEPICKUP_SETFLAG0
    jp z, LifePickup_SetFlag0

    cp TILE_LIFEPICKUP_SETFLAG1
    jp z, LifePickup_SetFlag1

    cp TILE_LIFEPICKUP_SETFLAG2
    jp z, LifePickup_SetFlag2

    cp TILE_LIFEPICKUP_SETFLAG3
    jp z, LifePickup_SetFlag3

    cp TILE_LIFEPICKUP_SETFLAG4
    jp z, LifePickup_SetFlag4

    cp TILE_LIFEPICKUP_SETFLAG5
    jp z, LifePickup_SetFlag5

    cp TILE_LIFEPICKUP_SETFLAG6
    jp z, LifePickup_SetFlag6

    cp TILE_LIFEPICKUP_SETFLAG7
    jp z, LifePickup_SetFlag7

    cp TILE_BOSSBLOCKTRIGGER
    jp z, BossBlockTrigger

    cp TILE_BOSSAIRTRIGGER
    jp z, BossAirTrigger

    cp TILE_BOSSBUTTONLEFT
    jp z, BossButtonLeft

    cp TILE_BOSSBUTTONRIGHT
    jp z, BossButtonRight

    jp Jump_002_5b86


BlackHole:
    push hl
    get_actor_value 0
    bit 1, a
    pop hl
    jp nz, Jump_002_5b86

    push hl
    get_actor_value $19
    and a
    pop hl
    jp nz, Jump_002_5b86

    call Call_000_0a65

    push hl
    push af
    ld hl, SFX_UnkB
    ld a, 1
    call Play_SFX
    pop af
    pop hl

    call Call_000_2db9

    ld a, h
    add 8
    ld [unk_c821], a
    ld a, l
    add $10

    ld hl, $1c
    add hl, bc
    bit 2, [hl]
    jp nz, .Jump_002_52c8
    add 4
    .Jump_002_52c8:
    ld [unk_c823], a
    ld de, $c2e0

    set_actor_value_de 1, $a
    set_actor_value_de 0, 8

    ;val4 = [unk_c821]
    ld a, [unk_c821]
    ld hl, 4
    add hl, de
    ld [hl], a

    ;val5 = [unk_c823]
    ld a, [unk_c823]
    ld hl, 5
    add hl, de
    ld [hl], a

    SWAP_AND_CALL jr_001_5ff7

    ;val14 = [fade_speed]
    ld a, [fade_speed]
    ld hl, $14
    add hl, bc
    ld [hl], a

    call Call_002_5f93

    set_actor_value $13, 3
    jp Jump_002_5b86


SpikeUp:
    ld hl, $001c
    add hl, bc
    ld a, [hl]
    bit 5, a
    jp z, Jump_002_5b86

    ld hl, $0000
    add hl, bc
    ld a, [hl]
    bit 1, a
    jp nz, Jump_002_5b86

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    and a
    jp nz, Jump_002_5b86

    call Call_002_5f93
    jp Jump_002_5b86


SpikeDown:
    ld hl, $001c
    add hl, bc
    ld a, [hl]
    bit 6, a
    jp z, Jump_002_5b86

    ld hl, $0000
    add hl, bc
    ld a, [hl]
    bit 1, a
    jp nz, Jump_002_5b86

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    and a
    jp nz, Jump_002_5b86

    call Call_002_5f93
    jp Jump_002_5b86


LastHitBreakable:
    push hl
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    pop hl
    jp z, Jump_002_5b86

    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    push hl
    ld hl, $0019
    add hl, bc
    ld a, [hl]
    pop hl
    and a
    jr z, jr_002_5393

    call Call_002_5fce
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    jp Jump_002_5b8a


jr_002_5393:
    call Call_002_5fce
    push hl
    ld hl, $001c
    add hl, bc
    set 3, [hl]
    pop hl
    xor a
    ld d, h
    ld e, l
    call Call_000_2494
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    jp Jump_002_5b86


FirstHitBreakable:
    push hl
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    pop hl
    jp z, Jump_002_5b86

    push hl
    ld hl, $0019
    add hl, bc
    ld a, [hl]
    pop hl
    and a
    jr z, jr_002_5406

    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    call Call_002_5fce
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    jp Jump_002_5b8a


jr_002_5406:
    push hl
    push af
    ld hl, $1e36
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    push hl
    ld hl, $001c
    add hl, bc
    set 3, [hl]
    pop hl
    ld a, $01
    ld d, h
    ld e, l
    call Call_000_2494
    call Call_000_2ddb
    ld a, $66
    ld d, h
    ld e, l
    call AddTileToQueue
    ld a, $67
    inc de
    call AddTileToQueue
    ld a, $86
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    ld a, $87
    inc de
    call AddTileToQueue
    jp Jump_002_5b86


SpringBlock:
    push hl
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    pop hl
    jp z, Jump_002_5b86

    call Call_000_2ddb
    ld a, h
    ld [$c83e], a
    ld a, l
    ld [$c83d], a
    ld hl, $001c
    add hl, bc
    set 4, [hl]
    jp Jump_002_5b86


InvisibleGlass:
    push hl
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    pop hl
    jp z, Jump_002_5b86

    call Call_000_2ddb
    ld d, h
    ld e, l
    xor a
    ld hl, tile_anim_data.glass_hit
    call Call_000_0593
    push hl
    push af
    ld hl, $1f6f
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    jp Jump_002_5b86


WarpBox:
    ld hl, playerState
    set 2, [hl]
    ld hl, $0000
    add hl, bc
    set 2, [hl]
    jp Jump_002_5b86


InvincibilityPickup:
    call Call_002_5bce
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $0019
    add hl, bc
    ld a, [hl]
    and a
    jp nz, Jump_002_54c6

    ld a, $11
    call Play_Mus

Jump_002_54c6:
    ld hl, $0019
    add hl, bc
    ld [hl], $3c
    dec hl
    ld [hl], $06
    ld hl, $0000
    add hl, bc
    set 4, [hl]
    jp Jump_002_5b8a


UpBouncePickup:
    call Call_002_5bce
    push hl
    push af
    ld hl, $1e4d
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $0016
    add hl, bc
    ld [hl], $3c
    dec hl
    ld [hl], $12
    jp Jump_002_5b8a


DiamondPickup_SetFlag0:
    call Call_002_5bce
    ld [hl], $00
    ld a, [unk_c976]
    call Call_000_0693
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelDiamondsBitFlag
    set 0, [hl]
    ld hl, diamonds
    inc [hl]
    push hl
    push af
    ld hl, $1ff4
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [diamonds]
    cp $05
    jp nz, Jump_002_5b8a

    push hl
    push af
    ld hl, $2132
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    jp Jump_002_5b8a


DiamondPickup_SetFlag1:
    call Call_002_5bce
    ld [hl], $00
    ld a, [unk_c976]
    call Call_000_0693
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelDiamondsBitFlag
    set 1, [hl]
    ld hl, diamonds
    inc [hl]
    push hl
    push af
    ld hl, $1ff4
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [diamonds]
    cp $05
    jp nz, Jump_002_5b8a

    push hl
    push af
    ld hl, $2132
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    jp Jump_002_5b8a


DiamondPickup_SetFlag2:
    call Call_002_5bce
    ld [hl], $00
    ld a, [unk_c976]
    call Call_000_0693
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelDiamondsBitFlag
    set 2, [hl]
    ld hl, diamonds
    inc [hl]
    push hl
    push af
    ld hl, $1ff4
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [diamonds]
    cp $05
    jp nz, Jump_002_5b8a

    push hl
    push af
    ld hl, $2132
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    jp Jump_002_5b8a


DiamondPickup_SetFlag3:
    call Call_002_5bce
    ld [hl], $00
    ld a, [unk_c976]
    call Call_000_0693
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelDiamondsBitFlag
    set 3, [hl]
    ld hl, diamonds
    inc [hl]
    push hl
    push af
    ld hl, $1ff4
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [diamonds]
    cp $05
    jp nz, Jump_002_5b8a

    push hl
    push af
    ld hl, $2132
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    jp Jump_002_5b8a


DiamondPickup_SetFlag4:
    call Call_002_5bce
    ld [hl], $00
    ld a, [unk_c976]
    call Call_000_0693
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelDiamondsBitFlag
    set 4, [hl]
    ld hl, diamonds
    inc [hl]
    push hl
    push af
    ld hl, $1ff4
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [diamonds]
    cp $05
    jp nz, Jump_002_5b8a

    push hl
    push af
    ld hl, $2132
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    jp Jump_002_5b8a


GoalCard:
    call Call_002_5bce
    call SetCheckpointOnTouch
    push hl
    push af
    ld hl, $1e4d
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    push bc
    ld hl, unk_c874
    ld b, $00

jr_002_56df:
    ld a, [hl+]
    cp $19
    jr z, jr_002_56ea

    cp $18
    jr z, jr_002_56ea

    jr jr_002_570c

jr_002_56ea:
    push hl
    push bc
    dec hl
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    pop bc
    pop hl

jr_002_570c:
    dec b
    jr nz, jr_002_56df

    pop bc
    jp Jump_002_5b8a


GoalCardDupe:
    call Call_002_5bce
    call SetCheckpointOnTouch
    push hl
    push af
    ld hl, $1e4d
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    push bc
    ld hl, unk_c874
    ld b, $00

jr_002_5748:
    ld a, [hl+]
    cp $1b
    jr z, jr_002_5753

    cp $1a
    jr z, jr_002_5753

    jr jr_002_5775

jr_002_5753:
    push hl
    push bc
    dec hl
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    pop bc
    pop hl

jr_002_5775:
    dec b
    jr nz, jr_002_5748

    pop bc
    jp Jump_002_5b8a


GoalWall:
    call Call_002_5bce
    call SetCheckpointOnTouch
    push hl
    push af
    ld hl, $1e4d
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    push bc
    ld hl, unk_c874
    ld b, $00

jr_002_57b1:
    ld a, [hl+]
    cp $1d
    jr z, jr_002_57bc

    cp $1c
    jr z, jr_002_57bc

    jr jr_002_57de

jr_002_57bc:
    push hl
    push bc
    dec hl
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    pop bc
    pop hl

jr_002_57de:
    dec b
    jr nz, jr_002_57b1

    pop bc
    jp Jump_002_5b8a


BounceBall:
    push hl
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    pop hl
    jp z, Jump_002_5b86

    push hl
    push af
    ld hl, $1eb6
    ld a, $01
    call Play_SFX
    pop af
    pop hl

    push hl
    call Call_000_2ddb
    ld d, h
    ld e, l
    xor a

    ;boing
    ld hl, tile_anim_data.bumper
    call Call_000_0593

    pop hl
    call Call_000_2db9
    ld a, [unk_c825]
    ld d, a
    ld a, [unk_c827]
    ld e, a
    push de
    ld a, h
    add $08
    ld [unk_c821], a
    ld a, l
    add $10
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jp nz, Jump_002_582a

    add $04

Jump_002_582a:
    ld [unk_c823], a

    SWAP_AND_CALL jr_001_5ff7

    ld a, [fade_speed]
    jr jr_002_5848

    ld a, [fade_speed]
    dec a
    and $1f
    jr jr_002_5848

    ld a, [fade_speed]
    inc a
    and $1f

jr_002_5848:
    add a
    ld de, $5b8e
    ld h, $00
    ld l, a
    add hl, de
    ld a, [hl+]
    ld d, a
    ld a, [hl+]
    ld hl, $000e
    add hl, bc
    ld [hl], a
    ld hl, $000f
    add hl, bc
    ld a, $4c
    ld [hl+], a
    ld a, d
    ld [hl], a
    pop de
    ld a, e
    ld [unk_c827], a
    ld a, d
    ld [unk_c825], a
    jp Jump_002_5b86


ConveyorRight:
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jp nz, Jump_002_5b86

    bit 5, [hl]
    jp z, Jump_002_5b86

    ld hl, $0017
    add hl, bc
    set 0, [hl]
    ld hl, unk_c81d
    bit 0, [hl]
    jp nz, Jump_002_5b86

    push hl
    push af
    ld hl, $1f92
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    jp Jump_002_5b86


ConveyorLeft:
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jp nz, Jump_002_5b86

    bit 5, [hl]
    jp z, Jump_002_5b86

    ld hl, $0017
    add hl, bc
    set 1, [hl]
    ld hl, unk_c81d
    bit 0, [hl]
    jp nz, Jump_002_5b86

    push hl
    push af
    ld hl, $1f92
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    jp Jump_002_5b86


LifePickup_SetFlag0:
    call Call_002_5bce
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelLivesBitFlag
    set 0, [hl]
    push hl
    push af
    ld hl, $1f26
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [demoing]
    and a
    jp nz, Jump_002_5b8a

    ld hl, playerLives
    inc [hl]
    jp Jump_002_5b8a


LifePickup_SetFlag1:
    call Call_002_5bce
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelLivesBitFlag
    set 1, [hl]
    push hl
    push af
    ld hl, $1f26
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [demoing]
    and a
    jp nz, Jump_002_5b8a

    ld hl, playerLives
    inc [hl]
    jp Jump_002_5b8a


LifePickup_SetFlag2:
    call Call_002_5bce
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelLivesBitFlag
    set 2, [hl]
    push hl
    push af
    ld hl, $1f26
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [demoing]
    and a
    jp nz, Jump_002_5b8a

    ld hl, playerLives
    inc [hl]
    jp Jump_002_5b8a


LifePickup_SetFlag3:
    call Call_002_5bce
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelLivesBitFlag
    set 3, [hl]
    push hl
    push af
    ld hl, $1f26
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [demoing]
    and a
    jp nz, Jump_002_5b8a

    ld hl, playerLives
    inc [hl]
    jp Jump_002_5b8a


LifePickup_SetFlag4:
    call Call_002_5bce
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelLivesBitFlag
    set 4, [hl]
    push hl
    push af
    ld hl, $1f26
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [demoing]
    and a
    jp nz, Jump_002_5b8a

    ld hl, playerLives
    inc [hl]
    jp Jump_002_5b8a


LifePickup_SetFlag5:
    call Call_002_5bce
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelLivesBitFlag
    set 5, [hl]
    push hl
    push af
    ld hl, $1f26
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [demoing]
    and a
    jp nz, Jump_002_5b8a

    ld hl, playerLives
    inc [hl]
    jp Jump_002_5b8a


LifePickup_SetFlag6:
    call Call_002_5bce
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelLivesBitFlag
    set 6, [hl]
    push hl
    push af
    ld hl, $1f26
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [demoing]
    and a
    jp nz, Jump_002_5b8a

    ld hl, playerLives
    inc [hl]
    jp Jump_002_5b8a


LifePickup_SetFlag7:
    call Call_002_5bce
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, levelLivesBitFlag
    set 7, [hl]
    push hl
    push af
    ld hl, $1f26
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, [demoing]
    and a
    jp nz, Jump_002_5b8a

    ld hl, playerLives
    inc [hl]
    jp Jump_002_5b8a


BossBlockTrigger:
    xor a
    ld [$c81e], a
    ld hl, $0000
    add hl, bc
    set 2, [hl]
    call Call_000_0a65
    push bc
    ld hl, unk_c874
    ld b, $00

jr_002_5ace:
    ld a, [hl+]
    cp $30
    jr z, jr_002_5ad5

    jr jr_002_5afd

jr_002_5ad5:
    push hl
    push bc
    dec hl
    ld [hl], $03
    call Call_000_2ddb
    ld a, $a8
    ld d, h
    ld e, l
    call AddTileToQueue
    ld a, $a9
    inc de
    call AddTileToQueue
    ld a, $c8
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    ld a, $c9
    inc de
    call AddTileToQueue
    pop bc
    pop hl

jr_002_5afd:
    dec b
    jr nz, jr_002_5ace

    pop bc
    ld hl, unk_c874
    ld d, $00

jr_002_5b06:
    ld a, [hl+]
    cp $32
    jr nz, jr_002_5b0f

    dec hl
    ld [hl], $00
    inc hl

jr_002_5b0f:
    dec d
    jr nz, jr_002_5b06

    ld de, actors
    ld a, $01
    ld hl, $000a
    add hl, de
    ld [hl], a
    ld hl, $0000
    add hl, bc
    res 5, [hl]
    ld hl, playerState
    set 4, [hl]
    ld hl, $0017
    add hl, bc
    set 3, [hl]
    ld hl, $000e
    add hl, bc
    ld [hl], $00
    jp Jump_002_5b8a


BossAirTrigger:
    xor a
    ld [$c81e], a
    ld hl, $0000
    add hl, bc
    set 2, [hl]
    call Call_000_0a65
    ld a, [currentStage]
    cp $04
    jp z, BossBlockTrigger

    cp $06
    jp z, BossBlockTrigger

    cp $03
    jr z, jr_002_5b66

    cp $05
    jr z, jr_002_5b66

    cp $07
    jr z, jr_002_5b66

    cp $08
    jr z, jr_002_5b66

    ld hl, $0000
    add hl, bc
    res 5, [hl]

jr_002_5b66:
    ld a, $01
    ld [$c15e], a
    ld hl, playerState
    set 4, [hl]
    ld hl, $0017
    add hl, bc
    set 3, [hl]
    jp Jump_002_5b8a


BossButtonLeft:
    call Call_002_5bd7
    jp Jump_002_5b86


BossButtonRight:
    dec hl
    call Call_002_5bd7
    jp Jump_002_5b86


Jump_002_5b86:
    pop hl
    pop af
    jr Tile_DefaultCaseHandler

Jump_002_5b8a:
    pop hl
    pop af
    xor a

Tile_DefaultCaseHandler:
    ret


    rrca
    nop
    ld c, $fd
    dec c
    ei
    inc c
    ld a, [$f90b]
    add hl, bc
    ld hl, sp+$06
    rst $30
    inc bc
    or $00
    push af
    db $fd
    or $fa
    rst $30
    rst $30
    ld hl, sp-$0b
    ld sp, hl
    db $f4
    ld a, [$fbf3]
    ldh a, [c]
    db $fd
    ldh a, [rP1]
    ldh a, [c]
    inc bc
    di
    dec b
    db $f4
    ld b, $f5
    rlca
    rst $30
    ld [$09fa], sp
    db $fd
    ld a, [bc]
    nop
    dec bc
    inc bc
    ld a, [bc]
    ld b, $09
    add hl, bc
    ld [$070b], sp
    inc c
    ld b, $0d
    dec b
    ld c, $03

Call_002_5bce:
    push hl
    ld hl, $001c
    add hl, bc
    set 1, [hl]
    pop hl
    ret


Call_002_5bd7:
    ld a, [$c13c]
    bit 2, a
    jp z, Jump_002_5c65

    bit 5, a
    jp z, Jump_002_5c65

    ld a, [$c11e]
    cp $01
    jp z, Jump_002_5c65

    ld a, [$c15d]
    and a
    jp z, Jump_002_5c65

    call Call_000_2ddb
    ld de, $3e34
    call Draw_Tiles_At
    push hl
    push af
    ld hl, $2171
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld de, actors
    ld a, $01
    ld hl, $001e
    add hl, de
    ld [hl], a
    ld a, $78
    ld hl, $001f
    add hl, de
    ld [hl], a
    ld a, [$c15d]
    dec a
    ld [$c15d], a
    jr z, jr_002_5c4b

    add a
    ld d, a
    add a
    add a
    add d
    ld hl, $3e3e
    add l
    ld e, a
    ld a, h
    adc $00
    ld d, a
    push de
    ld hl, unk_c874

jr_002_5c34:
    ld a, [hl+]
    cp $28
    jr nz, jr_002_5c34

    dec hl
    call Call_000_2ddb
    pop de
    call Draw_Tiles_At
    ld a, $04
    ld de, rBGP
    call AddTileToQueue
    jr jr_002_5c65

jr_002_5c4b:
    ld a, $78
    ld [$c11f], a
    ld a, $04
    ld de, rBGP
    call AddTileToQueue
    ld hl, playerState
    set 4, [hl]
    ld a, $02
    ld [$c11e], a
    call Call_000_0a65

Jump_002_5c65:
jr_002_5c65:
    ret


Call_002_5c66:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_5d4f

    ld hl, $001c
    add hl, bc
    set 1, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_5028
    jr nz, jr_002_5cf7

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_5ce7

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_5ce7

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $18
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_5ce7

    jr jr_002_5d4f

jr_002_5ce7:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld [hl], a
    call Call_002_5fb0
    jr jr_002_5d4f

jr_002_5cf7:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $04
    jr nz, jr_002_5d20

    ld hl, $001c
    add hl, de
    bit 0, [hl]
    jr nz, jr_002_5d20

    ld a, $08
    ld hl, $0014
    add hl, de
    ld [hl], a
    ld a, $01
    ld hl, $0013
    add hl, de
    ld [hl], a
    call Call_002_5041
    jr nz, jr_002_5cf7

    call Call_002_5fb0
    jr jr_002_5d4f

jr_002_5d20:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $12
    jp c, Jump_002_5d40

    ld hl, $001a
    add hl, de
    ld a, [hl]
    add $07
    push af
    ld hl, $0004
    add hl, de
    ld a, [hl]
    pop de
    sub d
    ld hl, $0004
    add hl, bc
    ld [hl], a
    jr jr_002_5d4c

Jump_002_5d40:
    ld hl, $0004
    add hl, de
    ld a, [hl]
    sub $0f
    ld hl, $0004
    add hl, bc
    ld [hl], a

jr_002_5d4c:
    call Call_002_5fb0

Jump_002_5d4f:
jr_002_5d4f:
    ret


Call_002_5d50:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $10
    jp c, Jump_002_5f20

    ld hl, $001c
    add hl, bc
    set 1, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_5028
    jp nz, Jump_002_5ec8

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_5dd3

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_5dd3

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $18
    ld [unk_c823], a
    call Call_002_51b5
    call Call_002_518c
    jr nz, jr_002_5dd3

    jp Jump_002_5f20


jr_002_5dd3:
    cp $29
    jp nz, Jump_002_5eb6

    ld a, [currentStage]
    cp $00
    jr z, jr_002_5def

    cp $02
    jr z, jr_002_5e2a

    cp $04
    jr z, jr_002_5e48

    cp $06
    jp z, Jump_002_5e7a

    jp Jump_002_5eb6


jr_002_5def:
    ld hl, $0017
    add hl, bc
    bit 2, [hl]
    jp nz, Jump_002_5eb6

    set 2, [hl]
    ld de, $c140
    ld hl, $001e
    add hl, de
    ld a, [hl]
    cp $01
    jr z, jr_002_5e0c

    ld a, $01
    ld [hl], a
    call Call_000_27e7

jr_002_5e0c:
    ld de, $c140
    ld hl, $0006
    add hl, de
    ld a, [hl]
    cp $1f
    jp z, Jump_002_5eb6

    inc a
    ld [hl], a
    push hl
    push af
    ld hl, $2120
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    jp Jump_002_5eb6


jr_002_5e2a:
    ld de, $c140
    ld hl, $001d
    add hl, de
    ld a, [hl]
    and a
    jp nz, Jump_002_5eb6

    ld a, $01
    ld [hl], a
    call Call_000_27e7
    push hl
    push af
    ld hl, $2120
    ld a, $04
    call Play_SFX
    pop af
    pop hl

jr_002_5e48:
    ld hl, $0017
    add hl, bc
    bit 2, [hl]
    jr nz, Jump_002_5eb6

    set 2, [hl]
    ld de, $c140
    ld hl, $001e
    add hl, de
    ld a, [hl]
    and a
    jr nz, jr_002_5e63

    ld a, $01
    ld [hl], a
    call Call_000_27e7

jr_002_5e63:
    ld hl, $000e
    add hl, de
    ld a, [hl]
    cp $1f
    jr z, Jump_002_5eb6

    inc a
    ld [hl], a
    push hl
    push af
    ld hl, $2120
    ld a, $04
    call Play_SFX
    pop af
    pop hl

Jump_002_5e7a:
    ld hl, $0017
    add hl, bc
    bit 2, [hl]
    jr nz, Jump_002_5eb6

    set 2, [hl]
    ld de, actors+(8*ACTOR_sizeof)
    ld hl, $001e
    add hl, de
    ld a, [hl]
    and a
    jr nz, jr_002_5ea1

    ld a, $01
    ld [hl], a
    call Call_000_27e7
    push hl
    push af
    ld hl, $2120
    ld a, $04
    call Play_SFX
    pop af
    pop hl

jr_002_5ea1:
    ld hl, $000e
    add hl, de
    ld a, [hl]
    dec a
    ld hl, $001f
    add hl, de
    ld [hl], a
    ld hl, $0006
    add hl, de
    ld a, [hl]
    cp $1f
    jr z, Jump_002_5eb6

    inc [hl]

Jump_002_5eb6:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    add $10
    ld [hl], a
    call Call_002_5fb0
    jr Jump_002_5f20

Jump_002_5ec8:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $04
    jr nz, jr_002_5ef1

    ld hl, $001c
    add hl, de
    bit 0, [hl]
    jr nz, jr_002_5ef1

    ld a, $18
    ld hl, $0014
    add hl, de
    ld [hl], a
    ld a, $01
    ld hl, $0013
    add hl, de
    ld [hl], a
    call Call_002_5041
    jr nz, Jump_002_5ec8

    call Call_002_5fb0
    jr Jump_002_5f20

jr_002_5ef1:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    cp $12
    jp c, Jump_002_5f11

    ld hl, $001a
    add hl, de
    ld a, [hl]
    add $07
    push af
    ld hl, $0004
    add hl, de
    ld a, [hl]
    pop de
    add d
    ld hl, $0004
    add hl, bc
    ld [hl], a
    jr jr_002_5f1d

Jump_002_5f11:
    ld hl, $0004
    add hl, de
    ld a, [hl]
    add $0f
    ld hl, $0004
    add hl, bc
    ld [hl], a

jr_002_5f1d:
    call Call_002_5fb0

Jump_002_5f20:
    ret

Jump_002_5f21:
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld [hl], a

    SWAP_AND_CALL MOVE_ACTOR

    ld a, $10
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    cp $10
    jr nz, jr_002_5f4c

    ld h, b
    ld l, c
    call FreeActor

jr_002_5f4c:
    ret

jr_002_5f4d:
    ld a, [$c13e]
    cp $02
    jr nz, .jr_002_5f8d

    ld de, actors + (ACTOR_sizeof * 1)

    ;val0 &= %00101100
    get_actor_value_de 0
    and %00101100
    ld hl, 0
    add hl, bc
    ld [hl], a

    ;val5 -= $18
    get_actor_value_de 5
    sub $18
    ld hl, 5
    add hl, bc
    ld [hl], a

    ;val4 += 6 if val0.5 else -6
    get_actor_value_de 4
    ld hl, 0
    add hl, de
    bit 5, [hl]
    jr z, .is_zero
    add 6
    jr .val4
    .is_zero:
    sub 6
    .val4:
    ld hl, 4
    add hl, bc
    ld [hl], a

    xor a
    call Interpret_AnimSet
    jr .jr_002_5f92

    .jr_002_5f8d:
    ld h, b
    ld l, c
    call FreeActor

    .jr_002_5f92:
    ret


Call_002_5f93:
    ld hl, $0000
    add hl, bc
    set 1, [hl]
    ld a, $01
    ld hl, $0013
    add hl, bc
    ld [hl], a
    call SetCheckpointOnTouch
    ret

; load last checkpoint position
; and it with itself to set flag z inverse
; if z == false (meaning result is not 0), return
; else set mask for new checkpoint, return

; if(chalvoPosCheckpointX != 0) return;
; chalvoPosCheckpointX = -1;

SetCheckpointOnTouch:
    ld a, [chalvoPosCheckpointX]
    and a
    jr nz, ReturnIfInvalidCheckpoint

    ld a, $ff
    ld [chalvoPosCheckpointX], a

ReturnIfInvalidCheckpoint:
    ret


Call_002_5fb0:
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
    ret


Call_002_5fce:
    push hl
    push bc
    call Call_000_2db9
    ld a, h
    ld [fade_speed], a
    ld a, l
    ld [unk_c821], a
    ld de, $3e66
    ld hl, $001c
    add hl, bc
    bit 6, [hl]
    jr nz, jr_002_5ffc

    ld de, $3e72
    bit 5, [hl]
    jr nz, jr_002_5ffc

    ld de, $3e7e
    ld hl, $000e
    add hl, bc
    ld a, [hl]
    bit 7, a
    jr z, jr_002_5ffc

    ld de, $3e8a

jr_002_5ffc:
    ld b, d
    ld c, e
    ld de, $c300
    ld a, [$c31e]
    inc a
    cp $03
    jr nz, jr_002_600a

    xor a

jr_002_600a:
    ld [$c31e], a
    jr z, jr_002_6019

    ld de, $c380
    cp $01
    jr z, jr_002_6019

    ld de, $c400

jr_002_6019:
    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $5a
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $1c
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, [fade_speed]
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, [unk_c821]
    add $08
    ld hl, $0005
    add hl, de
    ld [hl], a
    xor a
    ld hl, $001f
    add hl, de
    ld [hl], a
    ld a, $00
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $0006
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $000e
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $000f
    add hl, de
    ld [hl], a
    ld a, e
    add $20
    ld e, a
    ld a, d
    adc $00
    ld d, a
    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $5a
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $1c
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, [fade_speed]
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, [unk_c821]
    ld hl, $0005
    add hl, de
    ld [hl], a
    xor a
    ld hl, $001f
    add hl, de
    ld [hl], a
    ld a, $00
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $0006
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $000e
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $000f
    add hl, de
    ld [hl], a
    ld a, e
    add $20
    ld e, a
    ld a, d
    adc $00
    ld d, a
    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $5a
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $1c
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, [fade_speed]
    add $08
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, [unk_c821]
    ld hl, $0005
    add hl, de
    ld [hl], a
    xor a
    ld hl, $001f
    add hl, de
    ld [hl], a
    ld a, $00
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $0006
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $000e
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $000f
    add hl, de
    ld [hl], a
    ld a, e
    add $20
    ld e, a
    ld a, d
    adc $00
    ld d, a
    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $5a
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld a, $1c
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, [fade_speed]
    add $08
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld a, [unk_c821]
    add $08
    ld hl, $0005
    add hl, de
    ld [hl], a
    xor a
    ld hl, $001f
    add hl, de
    ld [hl], a
    ld hl, $0011
    add hl, de
    ld [hl], $a0
    inc hl
    ld [hl], $00
    ld a, $00
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $0006
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $000e
    add hl, de
    ld [hl], a
    ld a, [bc]
    inc bc
    ld hl, $000f
    add hl, de
    ld [hl], a
    pop bc
    pop hl
    ret

jr_002_6161:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    cp $1e
    jr z, jr_002_61c0

    ld [hl], a
    ld d, a
    cp $14
    jr c, jr_002_6179

    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld [hl], a

jr_002_6179:
    bit 0, d
    jr nz, jr_002_6184

    ld hl, $000e
    add hl, bc
    ld e, [hl]
    jr jr_002_6189

jr_002_6184:
    ld hl, $000f
    add hl, bc
    ld e, [hl]

jr_002_6189:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add e
    ld [hl], a
    bit 0, d
    jr nz, jr_002_61b6

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    and a
    jr nz, jr_002_61b1

    ld hl, $0006
    add hl, bc
    ld a, [hl]
    and a
    jr nz, jr_002_61ad

    ld a, $10
    ld hl, $0007
    add hl, bc
    ld [hl], a
    jr jr_002_61b6

jr_002_61ad:
    dec a
    ld [hl], a
    jr jr_002_61b6

jr_002_61b1:
    ld hl, $0006
    add hl, bc
    inc [hl]

jr_002_61b6:
    SWAP_AND_CALL MOVE_ACTOR
    jr jr_002_61c5

jr_002_61c0:
    ld h, b
    ld l, c
    call FreeActor

jr_002_61c5:
    ret

jr_002_61c6:
    call Call_002_7ef7
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, b2_jptable3_common
    push de
    rst $00
b2_jptable3:
    dw b2_jptable3_1
    dw b2_jptable3_2
    dw b2_jptable3_3
    dw b2_jptable3_4
    dw b2_jptable3_5
b2_jptable3_common:
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    ld hl, $0017
    add hl, bc
    ld [hl], a
    ret

b2_jptable3_1:
    ld hl, playerState
    bit 4, [hl]
    jr z, jr_002_61f6

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_61f6:
    ret

b2_jptable3_2:
    xor a
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $0b
    call Interpret_AnimSet
    jr z, jr_002_627d

    call Call_000_27e7
    ld hl, playerState
    res 4, [hl]
    ld a, $02
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ld hl, unk_c874
    ld d, $00

jr_002_622a:
    ld a, [hl+]
    cp $32
    jr nz, jr_002_6233

    dec hl
    ld [hl], $00
    inc hl

jr_002_6233:
    dec d
    jr nz, jr_002_622a

    push bc
    ld hl, unk_c874
    ld b, $00

jr_002_623c:
    ld a, [hl+]
    cp $30

jr_002_623f:
    jr z, jr_002_6243

    jr jr_002_626b

jr_002_6243:
    push hl
    push bc
    dec hl
    ld [hl], $03
    call Call_000_2ddb
    ld a, $a8
    ld d, h
    ld e, l
    call AddTileToQueue
    ld a, $a9
    inc de
    call AddTileToQueue
    ld a, $c8
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    ld a, $c9
    inc de
    call AddTileToQueue
    pop bc
    pop hl

jr_002_626b:
    dec b
    jr nz, jr_002_623c

    pop bc
    push hl
    push af
    ld hl, SFX_Unk17
    ld a, $04
    call Play_SFX
    pop af
    pop hl

    jr jr_002_62a0

jr_002_627d:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $000b
    add hl, bc
    ld a, [hl]
    cp d
    jr z, jr_002_62a0

    ld hl, $001f
    add hl, bc
    ld [hl], a
    bit 0, a
    jr z, jr_002_62a0

    push hl
    push af
    ld hl, SFX_Unk16
    ld a, $04
    call Play_SFX
    pop af
    pop hl

jr_002_62a0:
    ret

b2_jptable3_3:
    call Call_002_7f50
    ld a, $0b
    call Interpret_AnimSet
    jr z, jr_002_62b3

    ld hl, $0000
    add hl, bc
    res 1, [hl]
    set 2, [hl]

jr_002_62b3:
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    cp $47
    jr nz, jr_002_62c4

    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld [hl], a

jr_002_62c4:
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    ld hl, $0017
    add hl, bc
    ld [hl], a
    ld a, [$c81e]
    and $1f
    jr nz, jr_002_62df

    ld hl, $0006
    add hl, bc
    ld a, [hl]
    cp $04
    jr z, jr_002_62df

    inc [hl]

jr_002_62df:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld hl, $0019
    add hl, bc
    ld [hl], a

    SWAP_AND_CALL MOVE_ACTOR

    ld hl, $0019
    add hl, bc
    ld d, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp d
    jp z, Jump_002_6421

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_6317

    call Call_002_7e16
    jr z, jr_002_6326

    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    jp Jump_002_6421


jr_002_6317:
    call Call_002_7e66
    jr z, jr_002_6326

    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a
    jp Jump_002_6421


jr_002_6326:
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $18
    jr nz, jr_002_6396

    ld hl, $000e
    add hl, bc
    ld a, [hl]
    inc a
    and $3f
    ld [hl], a
    jr nz, jr_002_6396

    ld de, $c160
    ld a, $05
    call Call_000_26c7
    jr nz, jr_002_6396

    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $1b
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld a, $00
    ld hl, $000a
    add hl, de
    ld [hl], a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $10
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld hl, $000f
    add hl, de
    ld [hl], $ce
    inc hl
    ld [hl], $f4
    ld a, $06
    ld hl, $000e
    add hl, de
    ld [hl], a
    ld hl, $0011
    add hl, de
    ld [hl], $50
    inc hl
    ld [hl], $00
    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl

jr_002_6396:
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr z, jr_002_63c6

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_63b7

    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    inc [hl]
    call Call_002_4870
    pop bc
    jp Jump_002_6421


jr_002_63b7:
    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    dec [hl]
    call Call_002_494c
    pop bc
    jr Jump_002_6421

jr_002_63c6:
    ld de, $c120
    call Jump_000_3394
    jr z, Jump_002_6421

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_63f3

    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    inc [hl]
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_63ed

    call Call_002_4870
    jr jr_002_63f0

jr_002_63ed:
    call Call_002_4cd5

jr_002_63f0:
    pop bc
    jr jr_002_640f

jr_002_63f3:
    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    dec [hl]
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_6409

    call Call_002_494c
    jr jr_002_640c

jr_002_6409:
    call Call_002_4d8d

jr_002_640c:
    pop bc
    jr jr_002_640f

jr_002_640f:
    ld de, $c120
    call Jump_000_3394
    jr z, Jump_002_6421

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld hl, $0004
    add hl, bc
    ld [hl], a

Jump_002_6421:
    ld hl, $001c
    add hl, bc
    res 2, [hl]
    ret

b2_jptable3_4:
    call Call_002_7f50
    ld a, $0b
    call Interpret_AnimSet
    jr z, jr_002_6439

    ld a, $04
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_6439:
    ret

b2_jptable3_5:
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld hl, $0000
    add hl, bc
    ld [hl], a
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    inc a
    ld hl, $001d
    add hl, bc
    ld [hl], a
    and $0f
    jp nz, Jump_002_64dd

    ld de, $c2a0
    ld a, $02
    call Call_000_26c7
    jp nz, Jump_002_64dd

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [fade_speed], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c820], a
    push bc
    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $10
    ld hl, $0001
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $07
    ld h, a
    call Call_000_24cd
    bit 0, a
    jr z, jr_002_6492

    xor a
    sub h
    ld h, a

jr_002_6492:
    ld a, h
    add a
    add a
    ld h, a
    ld a, [fade_speed]
    add h
    ld hl, $0004
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $03
    ld h, a
    call Call_000_24cd
    bit 0, a
    jr z, jr_002_64af

    xor a
    sub h
    ld h, a

jr_002_64af:
    ld a, h
    add a
    add a
    ld h, a
    ld a, [unk_c820]
    add h
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $03
    ld hl, $000a
    add hl, de
    ld [hl], a
    pop bc
    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    and a
    jr nz, Jump_002_64dd

    ld hl, playerState
    set 6, [hl]

Jump_002_64dd:
    ret

Jump_002_64de:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, b2_jptable4_common
    push de
    rst $00
b2_jptable4:
    dw b2_jptable4_1
    dw b2_jptable4_5
b2_jptable4_common:
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    ld hl, $0017
    add hl, bc
    ld [hl], a
    ret

b2_jptable4_1:
    ld a, [$c15d]
    and a
    jr z, jr_002_6504

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_6504:
    ret

b2_jptable4_5:
    ld a, [playerState]
    bit 4, a
    jr z, jr_002_651b

    xor a
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $03
    ld hl, $0006
    add hl, bc
    ld [hl], a
    jr jr_002_6594

jr_002_651b:
    ld hl, $000e
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    cp d
    jr nz, jr_002_6588

    ld [hl], $00
    ld de, $c160
    ld a, $05
    call Call_000_26c7
    jp nz, jr_002_6594

    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $19
    ld hl, $0001
    add hl, de
    ld [hl], a
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    ld hl, $0002
    add hl, de
    ld [hl], a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld hl, $0004
    add hl, de
    ld [hl], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld hl, $0006
    add hl, bc
    ld a, [hl]
    ld hl, $0006
    add hl, de
    ld [hl], a
    ld a, $18
    ld hl, $0007
    add hl, de
    ld [hl], a
    ld a, $00
    ld hl, $000a
    add hl, de
    ld [hl], a
    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl

jr_002_6588:
    ld a, [$c15d]
    and a
    jr nz, jr_002_6594

    xor a
    ld hl, $001f
    add hl, bc
    ld [hl], a

jr_002_6594:
    ret

jr_002_6595:
    call Call_002_7ef7
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, b2_jptable5_common
    push de
    rst $00
b2_jptable5:
    dw b2_jptable5_1
    dw b2_jptable5_2
    dw b2_jptable5_3
    dw b2_jptable5_4
    dw b2_jptable5_5
b2_jptable5_common:
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    ld hl, $0017
    add hl, bc
    ld [hl], a
    ret

b2_jptable5_1:
    ld hl, playerState
    bit 4, [hl]
    jr z, jr_002_65c5

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_65c5:
    ret

b2_jptable5_2:
    xor a
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $09
    call Interpret_AnimSet
    jr z, jr_002_660e

    call Call_000_27e7
    ld hl, playerState
    res 4, [hl]
    ld a, $02
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ld a, $03
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld hl, unk_c874
    ld d, $00

jr_002_6600:
    ld a, [hl+]
    cp $32
    jr nz, jr_002_6609

    dec hl
    ld [hl], $00
    inc hl

jr_002_6609:
    dec d
    jr nz, jr_002_6600

    jr jr_002_6631

jr_002_660e:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $000b
    add hl, bc
    ld a, [hl]
    cp d
    jr z, jr_002_6631

    ld hl, $001f
    add hl, bc
    ld [hl], a
    bit 0, a
    jr z, jr_002_6631

    push hl
    push af
    ld hl, $2120
    ld a, $04
    call Play_SFX
    pop af
    pop hl

jr_002_6631:
    ret

b2_jptable5_3:
    call Call_002_7f50
    ld a, $09
    call Interpret_AnimSet
    jr z, jr_002_664b

    ld a, $03
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld hl, $0000
    add hl, bc
    res 1, [hl]
    set 2, [hl]

jr_002_664b:
    ld hl, $000a
    add hl, bc
    ld a, [hl]
    cp $01
    jr nz, jr_002_665c

    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld [hl], a

jr_002_665c:
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    ld hl, $0017
    add hl, bc
    ld [hl], a
    ld a, [$c81e]
    and $1f
    jr nz, jr_002_6677

    ld hl, $0006
    add hl, bc
    ld a, [hl]
    cp $04
    jr z, jr_002_6677

    inc [hl]

jr_002_6677:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld hl, $0019
    add hl, bc
    ld [hl], a

    SWAP_AND_CALL MOVE_ACTOR

    ld hl, $0019
    add hl, bc
    ld d, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp d
    jp z, Jump_002_676d

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_66af

    call Call_002_7e16
    jr z, jr_002_66be

    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    jp Jump_002_676d


jr_002_66af:
    call Call_002_7e66
    jr z, jr_002_66be

    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a
    jp Jump_002_676d


jr_002_66be:
    ld hl, $0018
    add hl, bc
    ld a, [hl]
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld de, $c120
    call Jump_000_3394
    ld hl, $0017
    add hl, bc
    ld a, [hl]
    ld hl, $0002
    add hl, bc
    ld [hl], a
    jr z, jr_002_66e2

    ld a, $01
    ld [$c133], a
    jp Jump_002_676d


jr_002_66e2:
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr z, jr_002_6712

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_6703

    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    inc [hl]
    call Call_002_4870
    pop bc
    jp Jump_002_676d


jr_002_6703:
    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    dec [hl]
    call Call_002_494c
    pop bc
    jr Jump_002_676d

jr_002_6712:
    ld de, $c120
    call Jump_000_3394
    jr z, Jump_002_676d

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_673f

    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    inc [hl]
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_6739

    call Call_002_4870
    jr jr_002_673c

jr_002_6739:
    call Call_002_4cd5

jr_002_673c:
    pop bc
    jr jr_002_675b

jr_002_673f:
    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    dec [hl]
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_6755

    call Call_002_494c
    jr jr_002_6758

jr_002_6755:
    call Call_002_4d8d

jr_002_6758:
    pop bc
    jr jr_002_675b

jr_002_675b:
    ld de, $c120
    call Jump_000_3394
    jr z, Jump_002_676d

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld hl, $0004
    add hl, bc
    ld [hl], a

Jump_002_676d:
    ld hl, $001c
    add hl, bc
    res 2, [hl]
    ret

b2_jptable5_4:
    call Call_002_7f50
    ld a, $09
    call Interpret_AnimSet
    jr z, jr_002_6785

    ld a, $04
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_6785:
    ret

b2_jptable5_5:
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld hl, $0000
    add hl, bc
    ld [hl], a
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    inc a
    ld hl, $001d
    add hl, bc
    ld [hl], a
    and $0f
    jp nz, Jump_002_6829

    ld de, $c2a0
    ld a, $02
    call Call_000_26c7
    jp nz, Jump_002_6829

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [fade_speed], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c820], a
    push bc
    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $10
    ld hl, $0001
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $07
    ld h, a
    call Call_000_24cd
    bit 0, a
    jr z, jr_002_67de

    xor a
    sub h
    ld h, a

jr_002_67de:
    ld a, h
    add a
    add a
    ld h, a
    ld a, [fade_speed]
    add h
    ld hl, $0004
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $03
    ld h, a
    call Call_000_24cd
    bit 0, a
    jr z, jr_002_67fb

    xor a
    sub h
    ld h, a

jr_002_67fb:
    ld a, h
    add a
    add a
    ld h, a
    ld a, [unk_c820]
    add h
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $03
    ld hl, $000a
    add hl, de
    ld [hl], a
    pop bc
    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    and a
    jr nz, Jump_002_6829

    ld hl, playerState
    set 6, [hl]

Jump_002_6829:
    ret

Jump_002_682a:
    ld a, [playerState]
    bit 4, a
    jr nz, jr_002_683f

    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, jr_002_683f
    push de
    rst $00
b2_jptable6:
    dw b2_jptable6_1
    dw b2_jptable6_2
jr_002_683f:
    ret

b2_jptable6_1:
    xor a
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $08
    call Interpret_AnimSet
    ret

b2_jptable6_2:
    ld hl, $000a
    add hl, bc
    ld [hl], $01
    ld a, $08
    call Interpret_AnimSet
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    ld hl, $0017
    add hl, bc
    ld [hl], a
    ld hl, $000e
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $0006
    add hl, bc
    ld a, [hl]
    cp d
    jp nc, Jump_002_6878

    ld a, [$c81e]
    and $1f
    jr nz, Jump_002_6878

    inc [hl]

Jump_002_6878:
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_68a7

    ld a, [unk_c803]
    ld e, a
    ld a, [$c124]
    add e
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add e
    cp d
    jr z, jr_002_68b8

    jr c, jr_002_68a7

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $18
    jr z, jr_002_68be

    ld [hl], $18
    ld hl, $0000
    add hl, bc
    set 5, [hl]
    jr jr_002_68b8

jr_002_68a7:
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr z, jr_002_68be

    ld [hl], $08
    ld hl, $0000
    add hl, bc
    res 5, [hl]

jr_002_68b8:
    xor a
    ld hl, $0006
    add hl, bc
    ld [hl], a

jr_002_68be:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld hl, $0019
    add hl, bc
    ld [hl], a

    SWAP_AND_CALL MOVE_ACTOR

    ld hl, $0019
    add hl, bc
    ld d, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp d
    jp z, Jump_002_6996

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_68ef

    call Call_002_7e16
    jr z, jr_002_68f7

    jp Jump_002_6996


jr_002_68ef:
    call Call_002_7e66
    jr z, jr_002_68f7

    jp Jump_002_6996


jr_002_68f7:
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr z, jr_002_6931

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld d, a
    ld a, [$c124]
    add d
    ld [$c124], a
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_6927

    push bc
    ld bc, $c120
    call Call_002_4870
    pop bc
    jp Jump_002_6996


jr_002_6927:
    push bc
    ld bc, $c120
    call Call_002_494c
    pop bc
    jr Jump_002_6996

jr_002_6931:
    ld de, $c120
    call Jump_000_3394
    jr z, Jump_002_6996

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld d, a
    ld a, [$c124]
    add d
    ld [$c124], a
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_696d

    push bc
    ld bc, $c120
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_6967

    call Call_002_4870
    jr jr_002_696a

jr_002_6967:
    call Call_002_4cd5

jr_002_696a:
    pop bc
    jr jr_002_6984

jr_002_696d:
    push bc
    ld bc, $c120
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_697e

    call Call_002_494c
    jr jr_002_6981

jr_002_697e:
    call Call_002_4d8d

jr_002_6981:
    pop bc
    jr jr_002_6984

jr_002_6984:
    ld de, $c120
    call Jump_000_3394
    jr z, Jump_002_6996

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld hl, $0004
    add hl, bc
    ld [hl], a

Jump_002_6996:
    ld hl, $001c
    add hl, bc
    res 2, [hl]
    ret

Jump_002_699d:
    call Call_002_7ef7
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, b2_jptable7_common
    push de
    rst $00
b2_jptable7:
    dw b2_jptable7_1
    dw b2_jptable7_2
    dw b2_jptable7_3
    dw b2_jptable7_4
    dw b2_jptable7_5
    dw b2_jptable7_6
b2_jptable7_common:
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    ld hl, $0017
    add hl, bc
    ld [hl], a
    ret


b2_jptable7_1:
    ld hl, playerState
    bit 4, [hl]
    jr z, jr_002_69cf

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_69cf:
    ret

b2_jptable7_2:
    xor a
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $07
    call Interpret_AnimSet
    jr z, jr_002_6a18

    ld a, $04
    ld hl, $001d
    add hl, bc
    ld [hl], a
    call Call_000_27e7
    ld hl, playerState
    res 4, [hl]
    ld a, $02
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ld hl, unk_c874
    ld d, $00

jr_002_6a0a:
    ld a, [hl+]
    cp $32
    jr nz, jr_002_6a13

    dec hl
    ld [hl], $00
    inc hl

jr_002_6a13:
    dec d
    jr nz, jr_002_6a0a

    jr jr_002_6a2f

jr_002_6a18:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $000b
    add hl, bc
    ld a, [hl]
    cp d
    jr z, jr_002_6a2f

    ld hl, $001f
    add hl, bc
    ld [hl], a
    bit 0, a
    jr z, jr_002_6a2f

jr_002_6a2f:
    ret

b2_jptable7_3:
    call Call_002_7f50
    ld a, $07
    call Interpret_AnimSet
    jr z, jr_002_6a53

    ld hl, $0000
    add hl, bc
    res 1, [hl]
    set 2, [hl]
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    cp $35
    jr nz, jr_002_6a53

    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld [hl], a

jr_002_6a53:
    ret

b2_jptable7_4:
    call Call_002_7f50
    ld a, $07
    call Interpret_AnimSet
    jr z, jr_002_6a6b

    ld a, $04
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld hl, $0019
    add hl, bc
    ld [hl], $00

jr_002_6a6b:
    ret

b2_jptable7_5:
    ld hl, $0019
    add hl, bc
    ld a, [hl]
    inc a
    ld hl, $0019
    add hl, bc
    ld [hl], a
    and $07
    jp nz, Jump_002_6b05

    ld de, $c160
    ld a, $05
    call Call_000_26c7
    jp nz, Jump_002_6b05

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $18
    ld [fade_speed], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    add $10
    ld [unk_c820], a
    push bc
    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $10
    ld hl, $0001
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $07
    ld h, a
    call Call_000_24cd
    bit 0, a
    jr z, jr_002_6aba

    xor a
    sub h
    ld h, a

jr_002_6aba:
    ld a, h
    add a
    add a
    ld h, a
    ld a, [fade_speed]
    add h
    ld hl, $0004
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $03
    ld h, a
    call Call_000_24cd
    bit 0, a
    jr z, jr_002_6ad7

    xor a
    sub h
    ld h, a

jr_002_6ad7:
    ld a, h
    add a
    add a
    ld h, a
    ld a, [unk_c820]
    add h
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $03
    ld hl, $000a
    add hl, de
    ld [hl], a
    pop bc
    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    ld hl, $0019
    add hl, bc
    ld a, [hl]
    and a
    jr nz, Jump_002_6b05

    ld hl, playerState
    set 6, [hl]

Jump_002_6b05:
    ret

b2_jptable7_6:
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld hl, $0000
    add hl, bc
    ld [hl], a
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    and $7f
    ld hl, $001f
    add hl, bc
    ld [hl], a
    jr nz, jr_002_6b26

    ld h, b
    ld l, c
    call FreeActor

jr_002_6b26:
    ret

jr_002_6b27:
    call Call_002_7ef7
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, b2_jptable8_common
    push de
    rst $00
b2_jptable8:
    dw b2_jptable8_1
    dw b2_jptable8_2
    dw b2_jptable8_3
    dw b2_jptable8_4
    dw b2_jptable8_5
    dw b2_jptable8_6
b2_jptable8_common:
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    ld hl, $0017
    add hl, bc
    ld [hl], a
    ret

b2_jptable8_1:
    ld hl, playerState
    bit 4, [hl]
    jr z, jr_002_6b59

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_6b59:
    ret

b2_jptable8_2:
    xor a
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $06
    call Interpret_AnimSet
    jr z, jr_002_6b9b

    call Call_000_27e7
    ld hl, playerState
    res 4, [hl]
    ld a, $02
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ld hl, unk_c874
    ld d, $00

jr_002_6b8d:
    ld a, [hl+]
    cp $32
    jr nz, jr_002_6b96

    dec hl
    ld [hl], $00
    inc hl

jr_002_6b96:
    dec d
    jr nz, jr_002_6b8d

    jr jr_002_6bbe

jr_002_6b9b:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $000b
    add hl, bc
    ld a, [hl]
    cp d
    jr z, jr_002_6bbe

    ld hl, $001f
    add hl, bc
    ld [hl], a
    bit 0, a
    jr z, jr_002_6bbe

    push hl
    push af
    ld hl, $2120
    ld a, $04
    call Play_SFX
    pop af
    pop hl

jr_002_6bbe:
    ret

b2_jptable8_3:
    call Call_002_7f50
    ld a, $06
    call Interpret_AnimSet
    jr z, jr_002_6bd1

    ld hl, $0000
    add hl, bc
    res 1, [hl]
    set 2, [hl]

jr_002_6bd1:
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    cp $2d
    jr nz, jr_002_6be2

    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld [hl], a

jr_002_6be2:
    ld a, [$c81e]
    and $1f
    jr nz, jr_002_6bf3

    ld hl, $0006
    add hl, bc
    ld a, [hl]
    cp $04
    jr z, jr_002_6bf3

    inc [hl]

jr_002_6bf3:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld hl, $0019
    add hl, bc
    ld [hl], a

    SWAP_AND_CALL MOVE_ACTOR

    ld hl, $0019
    add hl, bc
    ld d, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp d
    jp z, Jump_002_6cc4

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_6c2b

    call Call_002_7e16
    jr z, jr_002_6c3a

    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    jp Jump_002_6cc4


jr_002_6c2b:
    call Call_002_7e66
    jr z, jr_002_6c3a

    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a
    jp Jump_002_6cc4


jr_002_6c3a:
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr z, jr_002_6c69

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_6c5a

    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    inc [hl]
    call Call_002_4870
    pop bc
    jr jr_002_6cc4

jr_002_6c5a:
    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    dec [hl]
    call Call_002_494c
    pop bc
    jr jr_002_6cc4

jr_002_6c69:
    ld de, $c120
    call Jump_000_3394
    jr z, jr_002_6cc4

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_6c96

    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    inc [hl]
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_6c90

    call Call_002_4870
    jr jr_002_6c93

jr_002_6c90:
    call Call_002_4cd5

jr_002_6c93:
    pop bc
    jr jr_002_6cb2

jr_002_6c96:
    push bc
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    dec [hl]
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_6cac

    call Call_002_494c
    jr jr_002_6caf

jr_002_6cac:
    call Call_002_4d8d

jr_002_6caf:
    pop bc
    jr jr_002_6cb2

jr_002_6cb2:
    ld de, $c120
    call Jump_000_3394
    jr z, jr_002_6cc4

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld hl, $0004
    add hl, bc
    ld [hl], a

Jump_002_6cc4:
jr_002_6cc4:
    ld hl, $001c
    add hl, bc
    res 2, [hl]
    ret

b2_jptable8_4:
    call Call_002_7f50
    ld a, $06
    call Interpret_AnimSet
    jr z, jr_002_6cdc

    ld a, $04
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_6cdc:
    ret

b2_jptable8_5:
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld hl, $0000
    add hl, bc
    ld [hl], a
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    inc a
    ld hl, $001d
    add hl, bc
    ld [hl], a
    and $0f
    jp nz, Jump_002_6d80

    ld de, $c2a0
    ld a, $02
    call Call_000_26c7
    jp nz, Jump_002_6d80

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [fade_speed], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c820], a
    push bc
    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $10
    ld hl, $0001
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $07
    ld h, a
    call Call_000_24cd
    bit 0, a
    jr z, jr_002_6d35

    xor a
    sub h
    ld h, a

jr_002_6d35:
    ld a, h
    add a
    add a
    ld h, a
    ld a, [fade_speed]
    add h
    ld hl, $0004
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $03
    ld h, a
    call Call_000_24cd
    bit 0, a
    jr z, jr_002_6d52

    xor a
    sub h
    ld h, a

jr_002_6d52:
    ld a, h
    add a
    add a
    ld h, a
    ld a, [unk_c820]
    add h
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $03
    ld hl, $000a
    add hl, de
    ld [hl], a
    pop bc
    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    and a
    jr nz, Jump_002_6d80

    ld hl, playerState
    set 6, [hl]

Jump_002_6d80:
    ret

b2_jptable8_6:
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld hl, $0000
    add hl, bc
    ld [hl], a
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    and $7f
    ld hl, $001f
    add hl, bc
    ld [hl], a
    jr nz, jr_002_6da1

    ld h, b
    ld l, c
    call FreeActor

jr_002_6da1:
    ret

jr_002_6da2:
    ld a, [playerState]
    bit 4, a
    jr nz, jr_002_6db7

    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de,jr_002_6db7
    push de
    rst $00
b2_jptable9:
    dw b2_jptable9_1
    dw b2_jptable9_2
jr_002_6db7:
    ret

b2_jptable9_1:
    ret

b2_jptable9_2:
    ld hl, $0006
    add hl, bc
    ld a, [hl]
    cp $04
    jp nc, Jump_002_6dcb

    ld a, [$c81e]
    and $1f
    jr nz, Jump_002_6dcb

    inc [hl]

Jump_002_6dcb:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld hl, $0019
    add hl, bc
    ld [hl], a

    SWAP_AND_CALL MOVE_ACTOR

    ld hl, $0019
    add hl, bc
    ld d, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp d
    jp z, Jump_002_6ebf

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_6e0a

    call Call_002_7e16
    jr z, jr_002_6e20

    ld a, $18
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, $25
    ld hl, $0002
    add hl, bc
    ld [hl], a
    jp Jump_002_6ebf


jr_002_6e0a:
    call Call_002_7e66
    jr z, jr_002_6e20

    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, $26
    ld hl, $0002
    add hl, bc
    ld [hl], a
    jp Jump_002_6ebf


jr_002_6e20:
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr z, jr_002_6e5a

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld d, a
    ld a, [$c124]
    add d
    ld [$c124], a
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_6e50

    push bc
    ld bc, $c120
    call Call_002_4870
    pop bc
    jp Jump_002_6ebf


jr_002_6e50:
    push bc
    ld bc, $c120
    call Call_002_494c
    pop bc
    jr Jump_002_6ebf

jr_002_6e5a:
    ld de, $c120
    call Jump_000_3394
    jr z, Jump_002_6ebf

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld d, a
    ld a, [$c124]
    add d
    ld [$c124], a
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_6e96

    push bc
    ld bc, $c120
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_6e90

    call Call_002_4870
    jr jr_002_6e93

jr_002_6e90:
    call Call_002_4cd5

jr_002_6e93:
    pop bc
    jr jr_002_6ead

jr_002_6e96:
    push bc
    ld bc, $c120
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_6ea7

    call Call_002_494c
    jr jr_002_6eaa

jr_002_6ea7:
    call Call_002_4d8d

jr_002_6eaa:
    pop bc
    jr jr_002_6ead

jr_002_6ead:
    ld de, $c120
    call Jump_000_3394
    jr z, Jump_002_6ebf

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld hl, $0004
    add hl, bc
    ld [hl], a

Jump_002_6ebf:
    ld hl, $001c
    add hl, bc
    res 2, [hl]
    ret

Jump_002_6ec6:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, b2_jptable10_common
    push de
    rst $00
b2_jptable10:
    dw b2_jptable10_1
    dw b2_jptable10_2
    dw b2_jptable10_3
    dw b2_jptable10_4
    dw b2_jptable10_5
    dw b2_jptable10_6
    dw b2_jptable10_7
    dw b2_jptable10_8
    dw b2_jptable10_9
b2_jptable10_common:
    ret

b2_jptable10_1:
    ld a, $05
    call Interpret_AnimSet
    jr z, jr_002_6f48

    ld hl, $000a
    add hl, bc
    ld a, [hl]
    and a
    jp z, Jump_002_6f8f

    xor a
    ld [hl], a
    call Call_000_27e7
    ld hl, playerState
    res 4, [hl]
    ld a, $04
    ld [$c15d], a
    push hl
    push af
    ld hl, $2132
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    push bc
    ld hl, unk_c874
    ld b, $00

jr_002_6f14:
    ld a, [hl+]
    cp $2d
    jr z, jr_002_6f1b

    jr jr_002_6f3d

jr_002_6f1b:
    push hl
    push bc
    dec hl
    ld [hl], $00
    call Call_000_2ddb
    ld a, $ff
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    ld hl, $001f
    add hl, de
    ld d, h
    ld e, l
    call AddTileToQueue
    inc de
    call AddTileToQueue
    pop bc
    pop hl

jr_002_6f3d:
    dec b
    jr nz, jr_002_6f14

    pop bc
    ld a, $01
    ld [$c15e], a
    jr jr_002_6f8f

jr_002_6f48:
    ld hl, $000a
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_002_6f8f

    ld hl, $001f
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $000b
    add hl, bc
    ld a, [hl]
    cp d
    jr z, jr_002_6f8f

    ld hl, $001f
    add hl, bc
    ld [hl], a
    bit 0, a
    jr z, jr_002_6f8f

    push hl
    push af
    ld hl, $2120
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    ld a, [currentStage]
    cp $02
    jr nz, jr_002_6f8f

    ld hl, $000b
    add hl, bc
    ld a, [hl]
    cp $0b
    jr nz, jr_002_6f8f

    ld hl, $c88f
    call Call_000_2ddb
    ld de, not_code
    call Draw_Tiles_At

Jump_002_6f8f:
jr_002_6f8f:
    ret

not_code:
    inc b
    inc b
    ld b, b
    ld b, c
    ld b, d
    ld b, e
    ld h, b
    ld b, h
    ld b, l
    ld h, e
    add b
    ld h, h
    ld h, l
    add e
    and b
    and c
    and d
    and e
b2_jptable10_2:
    call Call_002_7eb8
    jr z, jr_002_6fae

    ld a, $00
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_6fae:
    ret

b2_jptable10_3:
    call Call_002_7eb8
    ld a, [unk_c803]
    ld hl, $001a
    add hl, bc
    ld [hl], a
    ld a, $03
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld hl, playerState
    set 5, [hl]
    ret

b2_jptable10_4:
    call Call_002_7eb8
    ld a, [unk_c803]
    cp $60
    jr z, jr_002_7003

    inc a
    ld [unk_c803], a
    push bc
    ld a, $1c
    ld [unk_c82d], a
    ld bc, actors

jr_002_6fde:
    ld hl, $0001
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_002_6ff4

    ld hl, $0000
    add hl, bc
    ld a, [hl]
    bit 3, a
    jr z, jr_002_6ff4

    ld hl, $0004
    add hl, bc
    dec [hl]

jr_002_6ff4:
    ld hl, $0020
    add hl, bc
    ld b, h
    ld c, l
    ld hl, unk_c82d
    dec [hl]
    jr nz, jr_002_6fde

    pop bc
    jr jr_002_7011

jr_002_7003:
    ld a, $04
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $02
    ld hl, $000a
    add hl, bc
    ld [hl], a

jr_002_7011:
    ret

b2_jptable10_5:
    call Call_002_7eb8
    ld a, $05
    call Interpret_AnimSet
    jr z, jr_002_7038

    ld a, $05
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $03
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, $04
    ld hl, $0006
    add hl, bc
    ld [hl], a

jr_002_7038:
    ret

b2_jptable10_6:
    call Call_002_7eb8
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $b4
    jp nc, Jump_002_705b

    SWAP_AND_CALL MOVE_ACTOR

    ld hl, $0000
    add hl, bc
    res 5, [hl]
    ld a, $05
    call Interpret_AnimSet
    jr jr_002_7088

Jump_002_705b:
    xor a
    ld hl, $0000
    add hl, bc
    ld [hl], a
    ld hl, unk_c874

jr_002_7064:
    ld a, [hl+]
    cp $28
    jr nz, jr_002_7064

    call Call_000_2db9
    ld a, h
    ld d, l
    ld hl, $0004
    add hl, bc
    ld [hl], a
    ld a, d
    add $08
    ld hl, $0005
    add hl, bc
    ld [hl], a
    ld a, $06
    ld hl, $001e
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $001d
    add hl, bc
    ld [hl], a

jr_002_7088:
    ret

b2_jptable10_7:
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    inc a
    ld hl, $001d
    add hl, bc
    ld [hl], a
    and $07
    jp nz, Jump_002_717e

    ld de, $c160
    ld a, $05
    call Call_000_26c7
    jp nz, Jump_002_717e

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [fade_speed], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c820], a
    push bc
    ld a, $0c
    ld hl, $0000
    add hl, de
    ld [hl], a
    ld a, $10
    ld hl, $0001
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $03
    ld h, a
    call Call_000_24cd
    bit 0, a
    jr z, jr_002_70d3

    xor a
    sub h
    ld h, a

jr_002_70d3:
    ld a, h
    add a
    add a
    ld h, a
    ld a, [fade_speed]
    add h
    ld hl, $0004
    add hl, de
    ld [hl], a
    call Call_000_24cd
    and $07
    sub $04
    ld h, a
    ld a, [unk_c820]
    add h
    ld hl, $0005
    add hl, de
    ld [hl], a
    ld a, $03
    ld hl, $000a
    add hl, de
    ld [hl], a
    pop bc
    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    and a
    jr nz, jr_002_717e

    ld hl, unk_c874

jr_002_7110:
    ld a, [hl+]
    cp $28
    jr nz, jr_002_7110

    dec hl
    xor a
    ld [hl+], a
    ld [hl], a
    dec hl
    call Call_000_2ddb
    ld de, $3e3e
    call Draw_Tiles_At
    ld a, [currentStage]
    cp $02
    jr z, jr_002_7130

    cp $06
    jr z, jr_002_7153

    jr jr_002_7177

jr_002_7130:
    ld hl, unk_c874

jr_002_7133:
    ld a, [hl+]
    cp $38
    jr nz, jr_002_7133

    dec hl
    push hl
    xor a
    ld [hl+], a
    ld [hl+], a
    ld [hl+], a
    ld [hl], a
    ld d, a
    ld e, $0d
    add hl, de
    ld [hl+], a
    ld [hl+], a
    ld [hl+], a
    ld [hl], a
    pop hl
    call Call_000_2ddb
    ld de, $717f
    call Draw_Tiles_At
    jr jr_002_7177

jr_002_7153:
    ld hl, $c890
    xor a
    ld [hl+], a
    ld [hl+], a
    ld [hl], a
    ld hl, $c8a1
    ld [hl+], a
    ld [hl], a
    ld hl, $c890
    call Call_000_2ddb
    ld de, $71a1
    call Draw_Tiles_At
    ld hl, $c8a1
    call Call_000_2ddb
    ld de, $71af
    call Draw_Tiles_At

jr_002_7177:
    ld a, $07
    ld hl, $001e
    add hl, bc
    ld [hl], a

Jump_002_717e:
jr_002_717e:
    ret

not_code2:
    ld [$ff04], sp
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    ld b, $02
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    inc b
    ld [bc], a
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
    rst $38
b2_jptable10_8:
    ld hl, $001a
    add hl, bc
    ld a, [hl]
    ld d, a
    ld a, [unk_c803]
    cp d
    jr z, jr_002_71f7

    dec a
    ld [unk_c803], a
    push bc
    ld a, $1c
    ld [unk_c82d], a
    ld bc, actors

jr_002_71d2:
    ld hl, $0001
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_002_71e8

    ld hl, $0000
    add hl, bc
    ld a, [hl]
    bit 3, a
    jr z, jr_002_71e8

    ld hl, $0004
    add hl, bc
    inc [hl]

jr_002_71e8:
    ld hl, $0020
    add hl, bc
    ld b, h
    ld c, l
    ld hl, unk_c82d
    dec [hl]
    jr nz, jr_002_71d2

    pop bc
    jr jr_002_7209

jr_002_71f7:
    ld a, $08
    ld hl, $001e
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ld hl, playerState
    res 5, [hl]

jr_002_7209:
    ret

b2_jptable10_9:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    and a
    jr nz, jr_002_7245

    push bc
    ld hl, unk_c874
    ld b, $00
    ld c, b

jr_002_7219:
    ld a, [hl+]
    cp $2e
    jr nz, jr_002_722e

    ld c, $01
    push hl
    dec hl
    ld [hl], $03
    call Call_000_2ddb
    ld de, $7269
    call Draw_Tiles_At
    pop hl

jr_002_722e:
    dec b
    jr nz, jr_002_7219

    ld a, c
    and a
    jr z, jr_002_7241

    push hl
    push af
    ld hl, $2132
    ld a, $04
    call Play_SFX
    pop af
    pop hl

jr_002_7241:
    pop bc
    and a
    jr z, jr_002_7250

jr_002_7245:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    and $3f
    ld [hl], a
    jr nz, jr_002_7268

jr_002_7250:
    ld hl, unk_c983
    set 1, [hl]
    ld hl, playerState
    res 4, [hl]
    xor a
    ld [$c15e], a
    ld a, $03
    ld [$c146], a
    ld h, b
    ld l, c
    call FreeActor

jr_002_7268:
    ret


    ld [bc], a
    ld [bc], a
    xor b
    xor c
    ret z

    ret

;moving enemy proc
Jump_002_726f:
    call Call_002_7a73

    get_actor_value $1e
    ld de, b2_jptable_11_common
    push de
    rst $00
b2_jptable_11:
    dw moving_enemy_init ;0
    dw moving_enemy_normal ;1 normal
    dw b2_jptable_11_3 ;2
    dw moving_enemy_die ;3 dead
b2_jptable_11_common:
    call Call_002_7c25
    jr z, .end

    get_actor_value_de $19
    and a
    jr nz, .jr_002_72a0

    ld hl, $1c
    add hl, de
    bit 2, [hl]
    jr z, .jr_002_72c2

    set_actor_value_de $13, 2

    .jr_002_72a0:
    ;dead
    push hl
    push af

    ;play sfx die
    ld hl, SFX_Unk3
    ld a, 1
    call Play_SFX

    pop af
    pop hl

    set_actor_value 2, $13
    ;state = 3
    set_actor_value $1e, 3

    ;$1f, 0
    xor a
    ld hl, $1f
    add hl, bc
    ld [hl], a

    jr .end

    .jr_002_72c2:
    set_actor_value_de $13, 1
    call SetCheckpointOnTouch
    jr .end

    .end:
    ret

moving_enemy_init:
    ld a, [playerState]
    bit 0, a
    jr z, .end

    ;state++
    set_actor_value $1e, 1

    ;$11, $50
    ld hl, $0011
    add hl, bc
    ld [hl], $50

    ;$12, 0
    inc hl
    ld [hl], $00

    ;$e, 0
    xor a
    ld hl, $000e
    add hl, bc
    ld [hl], a

    set_actor_value 6, 1

    set_actor_value 7, 8

    .end:
    ret

moving_enemy_normal:
    ;move???
    SWAP_AND_CALL MOVE_ACTOR

    get_actor_value 7
    cp 8
    jr nz, .jr_002_7313

    call Call_002_7a9d
    jr z, .jr_002_732e

    jr .jr_002_7318

    .jr_002_7313:
    call Call_002_7b21
    jr z, .jr_002_732e

    .jr_002_7318:
    ;val7 = (val7 + $10) & %00011111
    ;this is effectively val7 ^= %00010000
    get_actor_value 7
    add $10
    and %00011111
    ld hl, 7
    add hl, bc
    ld [hl], a

    ;val0 ^= %00100000
    get_actor_value 0
    xor %00100000
    ld [hl], a

    .jr_002_732e:
    ;valA = 0
    xor a
    ld hl, $a
    add hl, bc
    ld [hl], a

    ld a, 2
    call Interpret_AnimSet

    ret

;this is a jump?????????
b2_jptable_11_3:
    ;put ACTOR_direction:ACTOR_speed into de
    ld hl, ACTOR_direction
    add hl, bc
    ld a, [hl]
    ld d, a

    ld hl, ACTOR_speed
    add hl, bc
    ld a, [hl]
    ld e, a

    push de
    call Call_000_22e6
    pop de

    ld a, d
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, e
    ld hl, $0006
    add hl, bc
    ld [hl], a
    call Call_002_7ba7
    jr z, jr_002_7363

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_7363:
    ret

moving_enemy_die:
    ;this+ACTOR_unk1f++
    ld hl, ACTOR_unk1f
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a

    ;if ACTOR_unk1f < 60, end immediately
    ;would this be better as a ret c?
    cp 60
    jp c, Jump_002_7386
    ;else, toggle flash

    ;this+ACTOR_unk0 ^= %00000100
    ld hl, ACTOR_unk0
    add hl, bc
    ld a, [hl]
    xor %00000100
    ld [hl], a

    ;check timer again
    ;if ACTOR_unk1f < 120, end immediately
    ld hl, ACTOR_unk1f
    add hl, bc
    ld a, [hl]
    cp 120
    jr nz, Jump_002_7386
    ;else, delete

    ld h, b
    ld l, c
    call FreeActor

Jump_002_7386:
    ret

Jump_002_7387:
    call Call_002_7a73
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, b2_jptable12_common
    push de
    rst $00
b2_jptable12:
    dw b2_jptable12_1
    dw b2_jptable12_2
    dw b2_jptable12_3
    dw b2_jptable12_4
b2_jptable12_common:
    call Call_002_7c25
    jr z, jr_002_73f5

    ld hl, $0019
    add hl, de
    ld a, [hl]
    and a
    jr nz, jr_002_73c1

    ld hl, $001c
    add hl, de
    bit 2, [hl]
    jr z, jr_002_73e9

    ld a, $02
    ld hl, $0013
    add hl, de
    ld [hl], a
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    jr jr_002_73c7

jr_002_73c1:
    xor a
    ld hl, $001d
    add hl, bc
    ld [hl], a

jr_002_73c7:
    push hl
    push af
    ld hl, $1d7b
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, $16
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld a, $03
    ld hl, $001e
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    jr jr_002_73f5

jr_002_73e9:
    ld a, $01
    ld hl, $0013
    add hl, de
    ld [hl], a
    call SetCheckpointOnTouch
    jr jr_002_73f5

jr_002_73f5:
    ret

b2_jptable12_1:
    ld a, [playerState]
    bit 0, a
    jr z, jr_002_7421

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld hl, $0011
    add hl, bc
    ld [hl], $50
    inc hl
    ld [hl], $00
    xor a
    ld hl, $000e
    add hl, bc
    ld [hl], a
    ld a, $01
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a

jr_002_7421:
    ret

b2_jptable12_2:
    SWAP_AND_CALL MOVE_ACTOR

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_743a

    call Call_002_7a9d
    jr z, jr_002_7455

    jr jr_002_743f

jr_002_743a:
    call Call_002_7b21
    jr z, jr_002_7455

jr_002_743f:
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    add $10
    and $1f
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $20
    ld [hl], a

jr_002_7455:
    xor a
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $03
    call Interpret_AnimSet
    ret

b2_jptable12_3:
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $0006
    add hl, bc
    ld a, [hl]
    ld e, a
    push de
    call Call_000_22e6
    pop de
    ld a, d
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, e
    ld hl, $0006
    add hl, bc
    ld [hl], a
    call Call_002_7ba7
    jr z, jr_002_748a

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_748a:
    ret

b2_jptable12_4:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    cp $3c
    jp c, jr_002_74bf

    ld hl, $001d
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_002_74a9

    ld [hl], a
    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a
    jr jr_002_74bf

jr_002_74a9:
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld [hl], a
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    cp $78
    jr nz, jr_002_74bf

    ld h, b
    ld l, c
    call FreeActor

jr_002_74bf:
    ret

jr_002_74c0:
    call Call_002_7a73
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, b2_jptable13_common
    push de
    rst $00
b2_jptable13:
    dw b2_jptable13_1
    dw b2_jptable13_2
    dw b2_jptable13_3
    dw b2_jptable13_4
b2_jptable13_common:
    call Call_002_7c25
    jr z, jr_002_7510

    ld hl, $0019
    add hl, de
    ld a, [hl]
    and a
    jr z, jr_002_7504

    push hl
    push af
    ld hl, $1d7b
    ld a, $01
    call Play_SFX
    pop af
    pop hl
    ld a, $19
    ld hl, $0002
    add hl, bc
    ld [hl], a
    ld a, $03
    ld hl, $001e
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    jr jr_002_7510

jr_002_7504:
    ld a, $01
    ld hl, $0013
    add hl, de
    ld [hl], a
    call SetCheckpointOnTouch
    jr jr_002_7510

jr_002_7510:
    ret

b2_jptable13_1:
    ld a, [playerState]
    bit 0, a
    jr z, jr_002_753c

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld hl, $0011
    add hl, bc
    ld [hl], $50
    inc hl
    ld [hl], $00
    xor a
    ld hl, $000e
    add hl, bc
    ld [hl], a
    ld a, $01
    ld hl, $0006
    add hl, bc
    ld [hl], a
    ld a, $08
    ld hl, $0007
    add hl, bc
    ld [hl], a

jr_002_753c:
    ret

b2_jptable13_2:
    SWAP_AND_CALL MOVE_ACTOR

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_7555

    call Call_002_7a9d
    jr z, jr_002_7570

    jr jr_002_755a

jr_002_7555:
    call Call_002_7b21
    jr z, jr_002_7570

jr_002_755a:
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    add $10
    and $1f
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $20
    ld [hl], a

jr_002_7570:
    xor a
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $04
    call Interpret_AnimSet
    ret

b2_jptable13_3:
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $0006
    add hl, bc
    ld a, [hl]
    ld e, a
    push de
    call Call_000_22e6
    pop de
    ld a, d
    ld hl, $0007
    add hl, bc
    ld [hl], a
    ld a, e
    ld hl, $0006
    add hl, bc
    ld [hl], a
    call Call_002_7ba7
    jr z, jr_002_75a5

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_75a5:
    ret

b2_jptable13_4:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    cp $3c
    jp c, Jump_002_75c8

    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld [hl], a
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    cp $78
    jr nz, Jump_002_75c8

    ld h, b
    ld l, c
    call FreeActor

Jump_002_75c8:
    ret

jr_002_75c9:
    ld hl, $001c
    add hl, bc
    res 1, [hl]
    call Call_002_78c8
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, b2_jptable14_common
    push de
    rst $00
b2_jptable14:
    dw b2_jptable14_1
    dw b2_jptable14_2
    dw b2_jptable14_3
    dw b2_jptable14_4
b2_jptable14_common:
    ret

b2_jptable14_1:
    ld a, [playerState]
    bit 0, a
    jr z, jr_002_7602

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld hl, $0011
    add hl, bc
    ld [hl], $50
    inc hl
    ld [hl], $00
    xor a
    ld hl, $000e
    add hl, bc
    ld [hl], a

jr_002_7602:
    ret

b2_jptable14_2:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_002_7616

    dec a
    ld [hl], a
    jr nz, jr_002_7616

    ld a, $0b
    ld hl, $0002
    add hl, bc
    ld [hl], a

jr_002_7616:
    ld hl, $001c
    add hl, bc
    res 0, [hl]
    ld hl, $0013
    add hl, bc
    ld a, [hl]
    and a
    jp z, Jump_002_76a7

    cp $01
    jr nz, jr_002_762f

    ld hl, $001c
    add hl, bc
    set 1, [hl]

jr_002_762f:
    ld hl, $0014
    add hl, bc
    ld a, [hl]
    ld hl, $0007
    add hl, bc
    ld [hl], a
    cp $08
    jr nz, jr_002_7667

    ld hl, $0004
    add hl, bc
    inc [hl]
    call Call_002_7d08
    jp nz, Jump_002_76a7

    call Call_002_78f2
    jr z, jr_002_7690

    ld hl, $0013
    add hl, bc
    ld a, [hl]
    cp $01
    jr nz, jr_002_76a7

    ld de, $c120
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $0f
    ld hl, $0004
    add hl, de
    ld [hl], a
    jr jr_002_76a7

jr_002_7667:
    ld hl, $0004
    add hl, bc
    dec [hl]
    call Call_002_7d4d
    jr nz, jr_002_76a7

    call Call_002_7957
    jr z, jr_002_7690

    ld hl, $0013
    add hl, bc
    ld a, [hl]
    cp $01
    jr nz, jr_002_76a7

    ld de, $c120
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $0f
    ld hl, $0004
    add hl, de
    ld [hl], a
    jr jr_002_76a7

jr_002_7690:
    call Call_002_7cb2
    ld hl, $001c
    add hl, bc
    bit 1, [hl]
    jr z, jr_002_76a7

    push hl
    push af
    ld hl, $1fad
    ld a, $04
    call Play_SFX
    pop af
    pop hl

Jump_002_76a7:
jr_002_76a7:
    xor a
    ld hl, $0013
    add hl, bc
    ld [hl], a
    ret

b2_jptable14_3:
    ld hl, $001c
    add hl, bc
    set 0, [hl]
    call Call_000_22e6
    call Call_002_7d92
    jr nz, jr_002_76c8

    call Call_002_79be
    jr z, jr_002_76c8

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a

jr_002_76c8:
    ret

b2_jptable14_4:
    ld hl, $0000
    add hl, bc
    ld a, [hl]
    xor $04
    ld [hl], a
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    cp $40
    jr nz, jr_002_76e1

    ld h, b
    ld l, c
    call FreeActor

jr_002_76e1:
    ret

Jump_002_75e2:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    ld de, b2_jptable15_common
    push de
    rst $00
b2_jptable15:
    dw b2_jptable15_1
    dw b2_jptable15_2
    dw b2_jptable15_3
b2_jptable15_common:
    ret

b2_jptable15_1:
    ld a, [playerState]
    bit 0, a
    jr z, jr_002_7708

    ld a, $01
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $02
    ld hl, $0006
    add hl, bc
    ld [hl], a

jr_002_7708:
    ret

b2_jptable15_2:
    ld hl, $0004
    add hl, bc
    ld d, [hl]
    ld hl, $0005
    add hl, bc
    ld e, [hl]
    push de

    SWAP_AND_CALL MOVE_ACTOR

    pop de
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp d
    jr nz, jr_002_7730

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    cp e
    jr nz, jr_002_7730

    jp Jump_002_77d6


jr_002_7730:
    push de
    call Call_002_7c4a
    jr nz, jr_002_7762

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    and a
    jr nz, jr_002_775a

    ld de, $c120
    call Call_002_7dc2
    jr z, jr_002_7771

    push bc
    ld hl, $c125
    dec [hl]
    ld bc, $c120
    call Call_002_4b1f
    pop bc
    jr z, jr_002_77b9

    ld hl, $c125
    inc [hl]
    jr jr_002_7762

jr_002_775a:
    ld de, $c120
    call Call_002_7dc2
    jr z, jr_002_7771

jr_002_7762:
    pop de
    ld hl, $0004
    add hl, bc
    ld a, d
    ld [hl], a
    ld hl, $0005
    add hl, bc
    ld a, e
    ld [hl], a
    jr jr_002_77d6

jr_002_7771:
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr z, jr_002_77b9

    ld de, $c120
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_7794

    ld hl, $0004
    add hl, de
    inc [hl]
    push bc
    ld bc, $c120
    call Call_002_4870
    pop bc
    jr jr_002_77b9

jr_002_7794:
    cp $18
    jr nz, jr_002_77a7

    ld hl, $0004
    add hl, de
    dec [hl]
    push bc
    ld bc, $c120
    call Call_002_494c
    pop bc
    jr jr_002_77b9

jr_002_77a7:
    cp $10
    jr nz, jr_002_77b2

    ld hl, $0005
    add hl, de
    inc [hl]
    jr jr_002_77b9

jr_002_77b2:
    ld hl, $0005
    add hl, de
    dec [hl]
    jr jr_002_77b9

jr_002_77b9:
    pop de
    ld hl, $000e
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    cp d
    jr nz, jr_002_77d6

    ld [hl], $00
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    add $10
    and $1f
    ld [hl], a

Jump_002_77d6:
jr_002_77d6:
    ld hl, $001c
    add hl, bc
    res 2, [hl]
    ret

b2_jptable15_3:
    ld a, [$c15d]
    and a
    jp z, Jump_002_78c7

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld hl, $0019
    add hl, bc
    ld [hl], a

    SWAP_AND_CALL MOVE_ACTOR

    ld hl, $0019
    add hl, bc
    ld d, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp d
    jp z, Jump_002_78a5

    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr z, jr_002_783e

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld d, a
    ld a, [$c124]
    add d
    ld [$c124], a
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_7834

    push bc
    ld bc, $c120
    call Call_002_4870
    pop bc
    jp Jump_002_78a5


jr_002_7834:
    push bc
    ld bc, $c120
    call Call_002_494c
    pop bc
    jr jr_002_78a5

jr_002_783e:
    ld de, $c120
    call Call_002_7dc2
    jr z, jr_002_78a5

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld d, a
    ld a, [$c124]
    add d
    ld [$c124], a
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    cp $08
    jr nz, jr_002_787a

    push bc
    ld bc, $c120
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_7874

    call Call_002_4870
    jr jr_002_7877

jr_002_7874:
    call Call_002_4cd5

jr_002_7877:
    pop bc
    jr jr_002_7891

jr_002_787a:
    push bc
    ld bc, $c120
    ld hl, $001c
    add hl, bc
    bit 2, [hl]
    jr nz, jr_002_788b

    call Call_002_494c
    jr jr_002_788e

jr_002_788b:
    call Call_002_4d8d

jr_002_788e:
    pop bc
    jr jr_002_7891

jr_002_7891:
    ld de, $c120
    call Call_002_7dc2
    jr z, jr_002_78a5

    ld hl, $0019
    add hl, bc
    ld a, [hl]
    ld hl, $0004
    add hl, bc
    ld [hl], a
    jr jr_002_78c1

Jump_002_78a5:
jr_002_78a5:
    ld hl, $000e
    add hl, bc
    ld a, [hl]
    ld d, a
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    cp d
    jr nz, jr_002_78c1

    ld [hl], $00
    ld hl, $0007
    add hl, bc
    ld a, [hl]
    add $10
    and $1f
    ld [hl], a

jr_002_78c1:
    ld hl, $001c
    add hl, bc
    res 2, [hl]

Jump_002_78c7:
    ret


Call_002_78c8:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    cp $01
    jr nz, jr_002_78f1

    call Call_002_79be
    jr nz, jr_002_78f1

    ld a, $02
    ld hl, $001e
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $000f
    add hl, bc
    ld [hl+], a
    ld [hl], $01
    ld hl, $000e
    add hl, bc
    ld [hl], a
    ld a, $ff
    ld hl, $0009
    add hl, bc
    ld [hl], a

jr_002_78f1:
    ret


Call_002_78f2:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $a0
    jp nc, Jump_002_7936

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $08
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7939

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $08
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7939

    call Call_002_7c4a
    jr nz, jr_002_7948

Jump_002_7936:
    xor a
    jr jr_002_7956

jr_002_7939:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld [hl], a
    or $01
    jr jr_002_7956

jr_002_7948:
    ld hl, $0004
    add hl, de
    ld a, [hl]
    sub $10
    ld hl, $0004
    add hl, bc
    ld [hl], a
    or $01

jr_002_7956:
    ret


Call_002_7957:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    cp $10
    jp c, Jump_002_799b

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_799e

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_799e

    call Call_002_7c4a
    jr nz, jr_002_79af

Jump_002_799b:
    xor a
    jr jr_002_79bd

jr_002_799e:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    add $10
    ld [hl], a
    or $01
    jr jr_002_79bd

jr_002_79af:
    ld hl, $0004
    add hl, de
    ld a, [hl]
    add $10
    ld hl, $0004
    add hl, bc
    ld [hl], a
    or $01

jr_002_79bd:
    ret


Call_002_79be:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7a18

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7a18

    ld hl, $0005
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ld hl, $0013
    add hl, bc
    ld a, [hl]
    and a
    jr nz, jr_002_7a07

    ld de, $c120
    call Call_002_7dc2
    jr nz, jr_002_7a4a

jr_002_7a07:
    call Call_002_7c4a
    push af
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [hl], a
    pop af
    jr nz, jr_002_7a3a

    xor a
    jr jr_002_7a72

jr_002_7a18:
    cp $0c
    jr nz, jr_002_7a2b

    ld a, $03
    ld hl, $001e
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    jr jr_002_7a72

jr_002_7a2b:
    ld a, [unk_c827]
    ld d, a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub d
    ld [hl], a
    or $01
    jr jr_002_7a72

jr_002_7a3a:
    ld hl, $0005
    add hl, de
    ld a, [hl]
    sub $10
    ld hl, $0005
    add hl, bc
    ld [hl], a
    or $01
    jr jr_002_7a72

jr_002_7a4a:
    ld hl, $001c
    add hl, de
    bit 2, [hl]
    jr nz, jr_002_7a62

    ld hl, $0005
    add hl, de
    ld a, [hl]
    sub $18
    ld hl, $0005
    add hl, bc
    ld [hl], a
    or $01
    jr jr_002_7a72

jr_002_7a62:
    ld hl, $0005
    add hl, de
    ld a, [hl]
    sub $10
    ld hl, $0005
    add hl, bc
    ld [hl], a
    or $01
    jr jr_002_7a72

jr_002_7a72:
    ret


Call_002_7a73:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    cp $01
    jr nz, jr_002_7a9c

    call Call_002_7ba7
    jr nz, jr_002_7a9c

    ld a, $02
    ld hl, $001e
    add hl, bc
    ld [hl], a
    xor a
    ld hl, $000f
    add hl, bc
    ld [hl+], a
    ld [hl], $01
    ld hl, $000e
    add hl, bc
    ld [hl], a
    ld a, $ff
    ld hl, $0009
    add hl, bc
    ld [hl], a

jr_002_7a9c:
    ret


Call_002_7a9d:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld d, a
    ld a, [unk_c803]
    add d
    sub $10
    and $0f
    jr nz, jr_002_7ac6

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $08
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr z, jr_002_7b03

jr_002_7ac6:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $08
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7b03

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $08
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7b03

    call Call_002_7c7b
    jr nz, jr_002_7b12

    xor a
    jr jr_002_7b20

jr_002_7b03:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld [hl], a
    or $01
    jr jr_002_7b20

jr_002_7b12:
    ld hl, $0004
    add hl, de
    ld a, [hl]
    sub $10
    ld hl, $0004
    add hl, bc
    ld [hl], a
    or $01

jr_002_7b20:
    ret


Call_002_7b21:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld d, a
    ld a, [unk_c803]
    add d
    sub $10
    and $0f
    jr nz, jr_002_7b4a

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $09
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr z, jr_002_7b87

jr_002_7b4a:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7b87

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7b87

    call Call_002_7c7b
    jr nz, jr_002_7b98

    xor a
    jr jr_002_7ba6

jr_002_7b87:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    add $10
    ld [hl], a
    or $01
    jr jr_002_7ba6

jr_002_7b98:
    ld hl, $0004
    add hl, de
    ld a, [hl]
    add $10
    ld hl, $0004
    add hl, bc
    ld [hl], a
    or $01

jr_002_7ba6:
    ret


Call_002_7ba7:
    xor a
    ld [unk_c820], a
    ld hl, $0005
    add hl, bc
    ld a, [unk_c804]
    add [hl]
    sub $10
    ld [fade_speed], a
    ld a, [fade_speed]
    sub $ff
    ld [fade_speed], a
    ld a, [unk_c820]
    sbc $00
    ld [unk_c820], a
    bit 7, a
    jp z, Jump_002_7c04

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add $07
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7c07

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7c07

    call Call_002_7c7b
    jr nz, jr_002_7c16

Jump_002_7c04:
    xor a
    jr jr_002_7c24

jr_002_7c07:
    ld a, [unk_c827]
    ld d, a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub d
    ld [hl], a
    or $01
    jr jr_002_7c24

jr_002_7c16:
    ld hl, $0005
    add hl, de
    ld a, [hl]
    sub $10
    ld hl, $0005
    add hl, bc
    ld [hl], a
    or $01

jr_002_7c24:
    ret


Call_002_7c25:
    ld hl, $001e
    add hl, bc
    ld a, [hl]
    cp $03
    jp nc, Jump_002_7c48

    ld de, $c120
    ld hl, $0000
    add hl, de
    ld a, [hl]
    bit 1, a
    jr nz, jr_002_7c48

    bit 0, a
    jr nz, jr_002_7c48

    call Call_002_7dc2
    jr z, jr_002_7c49

    or $01
    jr jr_002_7c49

Jump_002_7c48:
jr_002_7c48:
    xor a

jr_002_7c49:
    ret


Call_002_7c4a:
    ld a, [unk_c980]
    and a
    jr z, jr_002_7c7b

    ld de, $c160
    ld [fade_speed], a

jr_002_7c56:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    and a
    jr z, jr_002_7c6d

    ld a, d
    cp b
    jr nz, jr_002_7c68

    ld a, e
    cp c
    jr nz, jr_002_7c68

    jr jr_002_7c6d

jr_002_7c68:
    call Call_002_5120
    jr nz, jr_002_7caf

jr_002_7c6d:
    ld hl, fade_speed
    dec [hl]
    jr z, jr_002_7c7b

    ld hl, $0020
    add hl, de
    ld d, h
    ld e, l
    jr jr_002_7c56

Call_002_7c7b:
jr_002_7c7b:
    ld a, [unk_c981]
    and a
    jr z, jr_002_7cac

    ld de, actors+(8*ACTOR_sizeof)
    ld [fade_speed], a

jr_002_7c87:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    and a
    jr z, jr_002_7c9e

    ld a, d
    cp b
    jr nz, jr_002_7c99

    ld a, e
    cp c
    jr nz, jr_002_7c99

    jr jr_002_7c9e

jr_002_7c99:
    call Call_002_5120
    jr nz, jr_002_7caf

jr_002_7c9e:
    ld hl, fade_speed
    dec [hl]
    jr z, jr_002_7cac

    ld hl, $0020
    add hl, de
    ld d, h
    ld e, l
    jr jr_002_7c87

jr_002_7cac:
    xor a
    jr jr_002_7cb1

jr_002_7caf:
    or $01

jr_002_7cb1:
    ret


Call_002_7cb2:
    ld a, [unk_c981]
    and a
    jr z, jr_002_7d07

    ld hl, $0005
    add hl, bc
    dec [hl]
    ld de, actors+(8*ACTOR_sizeof)
    ld [fade_speed], a

jr_002_7cc3:
    ld hl, $0001
    add hl, de
    ld a, [hl]
    and a
    jr z, jr_002_7cf4

    ld a, d
    cp b
    jr nz, jr_002_7cd5

    ld a, e
    cp c
    jr nz, jr_002_7cd5

    jr jr_002_7cf4

jr_002_7cd5:
    call Call_002_5120
    jr z, jr_002_7cf4

    ld hl, $001c
    add hl, de
    ld a, [hl]
    bit 1, [hl]
    jr nz, jr_002_7cf4

    ld hl, $0007
    add hl, bc
    ld a, [hl]
    ld hl, $0014
    add hl, de
    ld [hl], a
    ld a, $02
    ld hl, $0013
    add hl, de
    ld [hl], a

jr_002_7cf4:
    ld hl, fade_speed
    dec [hl]
    jr z, jr_002_7d02

    ld hl, $0020
    add hl, de
    ld d, h
    ld e, l
    jr jr_002_7cc3

jr_002_7d02:
    ld hl, $0005
    add hl, bc
    inc [hl]

jr_002_7d07:
    ret


Call_002_7d08:
    xor a
    ld [unk_c820], a
    ld hl, $0004
    add hl, bc
    ld a, [unk_c803]
    add [hl]
    sub $08
    ld [fade_speed], a
    ld a, [fade_speed]
    sub $f8
    ld [fade_speed], a
    ld a, [unk_c820]
    sbc $00
    ld [unk_c820], a
    bit 7, a
    jp z, Jump_002_7d30

    xor a
    ret


Jump_002_7d30:
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    cp $1c
    jr nz, jr_002_7d45

    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl

jr_002_7d45:
    ld h, b
    ld l, c
    call FreeActor
    or $01
    ret


Call_002_7d4d:
    xor a
    ld [unk_c820], a
    ld hl, $0004
    add hl, bc
    ld a, [unk_c803]
    add [hl]
    sub $08
    ld [fade_speed], a
    ld a, [fade_speed]
    sub $08
    ld [fade_speed], a
    ld a, [unk_c820]
    sbc $00
    ld [unk_c820], a
    bit 7, a
    jp nz, Jump_002_7d75

    xor a
    ret


Jump_002_7d75:
    ld hl, $0002
    add hl, bc
    ld a, [hl]
    cp $1c
    jr nz, jr_002_7d8a

    push hl
    push af
    ld hl, $1fd3
    ld a, $04
    call Play_SFX
    pop af
    pop hl

jr_002_7d8a:
    ld h, b
    ld l, c
    call FreeActor
    or $01
    ret


Call_002_7d92:
    xor a
    ld [unk_c820], a
    ld hl, $0005
    add hl, bc
    ld a, [unk_c804]
    add [hl]
    sub $10
    ld [fade_speed], a
    ld a, [fade_speed]
    sub $ff
    ld [fade_speed], a
    ld a, [unk_c820]
    sbc $00
    ld [unk_c820], a
    bit 7, a
    jp z, Jump_002_7dba

    xor a
    ret


Jump_002_7dba:
    ld h, b
    ld l, c
    call FreeActor
    or $01
    ret


Call_002_7dc2:
    ld hl, $0000
    add hl, de
    ld a, [hl]
    bit 0, a
    jp nz, jr_002_7e14

    ld hl, $001c
    add hl, de
    bit 2, [hl]
    jr z, jr_002_7dd8

    call Call_002_5156
    ret


jr_002_7dd8:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    push af
    ld hl, $0004
    add hl, de
    ld a, [hl]
    ld h, a
    pop af
    sub h
    bit 7, a
    jr z, jr_002_7dec

    cpl
    inc a

jr_002_7dec:
    cp $0f
    jr nc, jr_002_7e14

    ld hl, $0005
    add hl, de
    ld a, [hl]
    push af
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld h, a
    pop af
    sub h
    bit 7, a
    jr z, jr_002_7e0c

    cpl
    inc a
    cp $10
    jr nc, jr_002_7e14

    or $01
    jr jr_002_7e15

jr_002_7e0c:
    cp $18
    jr nc, jr_002_7e14

    or $01
    jr jr_002_7e15

jr_002_7e14:
    xor a

jr_002_7e15:
    ret


Call_002_7e16:
    ld hl, $001a
    add hl, bc
    ld d, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add d
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7e56

    ld hl, $001a
    add hl, bc
    ld d, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    add d
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7e56

    xor a
    jr jr_002_7e65

jr_002_7e56:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld [hl], a
    or $01
    jr jr_002_7e65

jr_002_7e65:
    ret


Call_002_7e66:
    ld hl, $001a
    add hl, bc
    ld d, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    dec a
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7ea6

    ld hl, $001a
    add hl, bc
    ld d, [hl]
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $10
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr nz, jr_002_7ea6

    xor a
    jr jr_002_7eb7

jr_002_7ea6:
    ld a, [unk_c825]
    ld d, a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    add $10
    ld [hl], a
    or $01
    jr jr_002_7eb7

jr_002_7eb7:
    ret


Call_002_7eb8:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_002_7eec

    dec [hl]
    jr nz, jr_002_7ed9

    ld hl, unk_c874

jr_002_7ec6:
    ld a, [hl+]
    cp $2a
    jr nz, jr_002_7ec6

    dec hl
    call Call_000_2ddb

    ld de, l002_7eed
    call Draw_Tiles_At

    or $01
    jr jr_002_7eec

jr_002_7ed9:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    cp $74
    jr nz, jr_002_7eeb

    ld a, [rBGP_store]
    ld de, rBGP
    call AddTileToQueue

jr_002_7eeb:
    xor a

jr_002_7eec:
    ret


l002_7eed:
db 4, 2
db $6E,$6F,$AE,$AF
db $8E,$8F,$CE,$CF

Call_002_7ef7:
    ld hl, $0013
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_002_7f4f

    ld [hl], $00
    ld hl, $0000
    add hl, bc
    bit 1, [hl]
    jr nz, jr_002_7f4f

    set 1, [hl]
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    dec a
    ld hl, $001d
    add hl, bc
    ld [hl], a
    ld a, $01
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld a, $ff
    ld hl, $000d
    add hl, bc
    ld [hl], a
    ld hl, $0000
    add hl, bc
    set 4, [hl]
    ld a, $04
    ld hl, $001f
    add hl, bc
    ld [hl], a
    ld hl, $001d
    add hl, bc
    ld a, [hl]
    and a
    jr nz, jr_002_7f4f

    ld a, $03
    ld hl, $001e
    add hl, bc
    ld [hl], a
    ld a, $02
    ld hl, $000a
    add hl, bc
    ld [hl], a
    ld hl, playerState
    set 4, [hl]
    call Call_000_0a65

jr_002_7f4f:
    ret


Call_002_7f50:
    ld hl, $001f
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_002_7f66

    dec a
    ld hl, $001f
    add hl, bc
    ld [hl], a
    jr nz, jr_002_7f66

    ld hl, $0000
    add hl, bc
    res 4, [hl]

jr_002_7f66:
    ret

jr_002_7f67:
    xor a
    call Interpret_AnimSet
    jr z, jr_002_7f72

    ld h, b
    ld l, c
    call FreeActor

jr_002_7f72:
    ret

jr_002_7f73:
    ld a, [playerState]
    bit 4, a
    jr nz, jr_002_7f87

    SWAP_AND_CALL MOVE_ACTOR

    call Call_002_7fc3
    jr z, jr_002_7f8e

jr_002_7f87:
    ld h, b
    ld l, c
    call FreeActor
    jr jr_002_7fa0

jr_002_7f8e:
    ld de, $c120
    call Jump_000_3394
    jr z, jr_002_7f9b

    ld a, $01
    ld [$c133], a

jr_002_7f9b:
    ld a, $0a
    call Interpret_AnimSet

jr_002_7fa0:
    ret

jr_002_7fa1:
    call Call_000_22e6
    call Call_002_7fc3
    jr z, jr_002_7fb0

    ld h, b
    ld l, c
    call FreeActor
    jr jr_002_7fc2

jr_002_7fb0:
    ld de, $c120
    call Jump_000_3394
    jr z, jr_002_7fbd

    ld a, $01
    ld [$c133], a

jr_002_7fbd:
    ld a, $0a
    call Interpret_AnimSet

jr_002_7fc2:
    ret


Call_002_7fc3:
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [unk_c821], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub $08
    ld [unk_c823], a
    call Call_000_2692
    cp $00
    jr z, jr_002_7fe4

    cp $0c
    jr z, jr_002_7fe4

    or $01
    jr jr_002_7fe5

jr_002_7fe4:
    xor a

jr_002_7fe5:
    ret
