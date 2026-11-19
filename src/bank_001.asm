SECTION "ROM Bank $001", ROMX[$4000], BANK[$1]

def store_screenXlo equ $c839
def store_screenX equ $c83a
def store_screenYlo equ $c83b
def store_screenY equ $c83c
MOVE_ACTOR:
    ;this is effectively a 'move actor' routine.
    ;assumes ACTOR_screenX is the x position
    ;assumes ACTOR_screenXlo is the x position (lo)
    ;assumes ACTOR_screenY is the y position
    ;assumes ACTOR_screenYlo is the y position (lo)
    ;assumes ACTOR_speed is the actor 'speed'
    ;assumes ACTOR_direction is the actor 'direction' (child of ^)
    ;the actor's direction of it's speed is used to index
    ;actor_velocities_tbl, and each entry is {xposlo, xpos, yposlo, ypos} or 16 bit {xpos, ypos}
    ;actors' speeds are 1 indexed. 0 is for null

    ;store screenX
    get_actor_value ACTOR_screenX
    ld [store_screenX], a
    get_actor_value ACTOR_screenXlo
    ld [store_screenXlo], a

    ;store screenY
    get_actor_value ACTOR_screenY
    ld [store_screenY], a
    get_actor_value ACTOR_screenYlo
    ld [store_screenYlo], a

    ;jump if actor.ACTOR_speed == 0
    get_actor_value ACTOR_speed
    and a
    jr z, .end
    ;else,

    ;actor_velocities_tbl is an array of structs sized $80
    ;get actor_velocities_tbl[ACTOR_speed] to de

    dec a ;-- (make 0 offset)
    ;this is effectively a * $80?
    ld h, a
    ld l, 0
    srl h ; h >> 1
    rr l ; l >> 1 (| h0 as l7)
    ld de, actor_velocities_tbl
    add hl, de
    ld d, h
    ld e, l

    ;actor_velocities_tbl[ACTOR_speed][ACTOR_direction] to de
    get_actor_value ACTOR_direction
    add a
    add a
    add e
    ld e, a
    ld a, d
    adc 0
    ld d, a

    ;ACTOR_screenXlo += actor_velocities_tbl[ACTOR_speed][ACTOR_direction][0]
    ld a, [store_screenXlo]
    ld h, a
    ld a, [de]
    inc de
    add h
    push af
    ld hl, ACTOR_screenXlo
    add hl, bc
    ld [hl], a
    pop af

    ;ACTOR_screenX += actor_velocities_tbl[ACTOR_speed][ACTOR_direction][1]
    ld a, [store_screenX]
    ld h, a
    ld a, [de]
    inc de
    adc h
    ld hl, ACTOR_screenX
    add hl, bc
    ld [hl], a

    ;ACTOR_screenYlo += actor_velocities_tbl[ACTOR_speed][ACTOR_direction][2]
    ld a, [store_screenYlo]
    ld h, a
    ld a, [de]
    inc de
    add h
    push af
    ld hl, ACTOR_screenYlo
    add hl, bc
    ld [hl], a
    pop af

    ;ACTOR_screenY += actor_velocities_tbl[ACTOR_speed][ACTOR_direction][3]
    ld a, [store_screenY]
    ld h, a
    ld a, [de]
    adc h
    ld hl, ACTOR_screenY
    add hl, bc
    ld [hl], a

    .end:
    ret

actor_velocities_tbl:
;directional velocities. up-right-down-left
;entry 0
dw 0,-$40
dw $0C,-$3E
dw $18,-$3B
dw $23,-$35
dw $2D,-$2D
dw $35,-$23
dw $3B,-$18
dw $3E,-$c
dw $40,0
dw $3E,$C
dw $3B,$18
dw $35,$23
dw $2D,$2D
dw $23,$35
dw $18,$3B
dw $0C,$3E
dw 0,$40
dw -$C,$3e
dw -$18,$3b
dw -$23,$35
dw -$2D,$2d
dw -$35,$23
dw -$3B,$18 ;ship in the intro
dw -$3E,$c
dw -$40,0
dw -$3E,-$C
dw -$3B,-$18
dw -$35,-$23
dw -$2D,-$2D
dw -$23,-$35
dw -$18,-$3B
dw -$0C,-$3E
;entry 1
dw 0,-$80
dw $18,-$7D
dw $30,-$76
dw $47,-$6A
dw $5A,-$5A
dw $6A,-$47
dw $76,-$30
dw $7D,-$18
dw $80,0
dw $7D,$18
dw $76,$30
dw $6A,$47
dw $5A,$5A
dw $47,$6A
dw $30,$76
dw $18,$7D
dw 0,$80
dw -$18,$7D
dw -$30,$76
dw -$47,$6A
dw -$5A,$5A
dw -$6A,$47
dw -$76,$30
dw -$7D,$18
dw -$80,0
dw -$7D,-$18
dw -$76,-$30
dw -$6A,-$47
dw -$5A,-$5A
dw -$47,-$6A
dw -$30,-$76
dw -$18,-$7D
;entry 2
dw 0,-$C0
dw $25,-$BC
dw $49,-$B1
dw $6A,-$9F
dw $87,-$87
dw $9F,-$6A
dw $B1,-$49
dw $BC,-$25
dw $C0,0
dw $BC,$25
dw $B1,$49
dw $9F,$6A
dw $87,$87
dw $6A,$9F
dw $49,$B1
dw $25,$BC
dw 0,$C0
dw -$25,$BC
dw -$49,$B1
dw -$6A,$9F
dw -$87,$87
dw -$9F,$6A
dw -$B1,$49
dw -$BC,$25
dw -$C0,0
dw -$BC,-$25
dw -$B1,-$49
dw -$9F,-$6A
dw -$87,-$87
dw -$6A,-$9F
dw -$49,-$B1
dw -$25,-$BC
;entry 3
dw 0,-$100
dw $31,-$FB
dw $61,-$EC
dw $8E,-$D4
dw $B5,-$B5
dw $D4,-$8E
dw $EC,-$61
dw $FB,-$31
dw $100,0
dw $FB,$31
dw $EC,$61
dw $D4,$8E
dw $B5,$B5
dw $8E,$D4
dw $61,$EC
dw $31,$FB
dw 0,$100
dw -$31,$FB
dw -$61,$EC
dw -$8E,$D4
dw -$B5,$B5
dw -$D4,$8E
dw -$EC,$61
dw -$FB,$31
dw -$100,0
dw -$FB,-$31
dw -$EC,-$61
dw -$D4,-$8E
dw -$B5,-$B5
dw -$8E,-$D4
dw -$61,-$EC
dw -$31,-$FB
;entry 4
dw 0,-$140
dw $3E,-$139
dw $7A,-$127
dw $B1,-$10A
dw $E2,-$E2
dw $10A,-$B1
dw $127,-$7A
dw $139,-$3E
dw $140,0
dw $139,$3E
dw $127,$7A
dw $10A,$B1
dw $E2,$E2
dw $B1,$10A
dw $7A,$127
dw $3E,$139
dw 0,$140
dw -$3E,$139
dw -$7A,$127
dw -$B1,$10A
dw -$E2,$E2
dw -$10A,$B1
dw -$127,$7A
dw -$139,$3E
dw -$140,0
dw -$139,-$3E
dw -$127,-$7A
dw -$10A,-$B1
dw -$E2,-$E2
dw -$B1,-$10A
dw -$7A,-$127
dw -$3E,-$139
;entry 5
dw 0,-$180
dw $4A,-$178
dw $92,-$162
dw $D5,-$13F
dw $10F,-$10F
dw $13F,-$D5
dw $162,-$92
dw $178,-$4A
dw $180,0
dw $178,$4A
dw $162,$92
dw $13F,$D5
dw $10F,$10F
dw $D5,$13F
dw $92,$162
dw $4A,$178
dw 0,$180
dw -$4A,$178
dw -$92,$162
dw -$D5,$13F
dw -$10F,$10F
dw -$13F,$D5
dw -$162,$92
dw -$178,$4A
dw -$180,0
dw -$178,-$4A
dw -$162,-$92
dw -$13F,-$D5
dw -$10F,-$10F
dw -$D5,-$13F
dw -$92,-$162
dw -$4A,-$178
;entry 6
dw 0,-$1C0
dw $57,-$1B7
dw $AB,-$19D
dw $F8,-$174
dw $13C,-$13C
dw $174,-$F8
dw $19D,-$AB
dw $1B7,-$57
dw $1C0,0
dw $1B7,$57
dw $19D,$AB
dw $174,$F8
dw $13C,$13C
dw $F8,$174
dw $AB,$19D
dw $57,$1B7
dw 0,$1C0
dw -$57,$1B7
dw -$AB,$19D
dw -$F8,$174
dw -$13C,$13C
dw -$174,$F8
dw -$19D,$AB
dw -$1B7,$57
dw -$1C0,0
dw -$1B7,-$57
dw -$19D,-$AB
dw -$174,-$F8
dw -$13C,-$13C
dw -$F8,-$174
dw -$AB,-$19D
dw -$57,-$1B7
;entry 7
dw 0,-$200
dw $63,-$1F6
dw $C3,-$1D9
dw $11C,-$1A9
dw $16A,-$16A
dw $1A9,-$11C
dw $1D9,-$C3
dw $1F6,-$63
dw $200,0
dw $1F6,$63
dw $1D9,$C3
dw $1A9,$11C
dw $16A,$16A
dw $11C,$1A9
dw $C3,$1D9
dw $63,$1F6
dw 0,$200
dw -$63,$1F6
dw -$C3,$1D9
dw -$11C,$1A9
dw -$16A,$16A
dw -$1A9,$11C
dw -$1D9,$C3
dw -$1F6,$63
dw -$200,0
dw -$1F6,-$63
dw -$1D9,-$C3
dw -$1A9,-$11C
dw -$16A,-$16A
dw -$11C,-$1A9
dw -$C3,-$1D9
dw -$63,-$1F6
;entry 8
dw 0,-$240
dw $70,-$234
dw $DC,-$214
dw $140,-$1DE
dw $197,-$197
dw $1DE,-$140
dw $214,-$DC
dw $234,-$70
dw $240,0
dw $234,$70
dw $214,$DC
dw $1DE,$140
dw $197,$197
dw $140,$1DE
dw $DC,$214
dw $70,$234
dw 0,$240
dw -$70,$234
dw -$DC,$214
dw -$140,$1DE
dw -$197,$197
dw -$1DE,$140
dw -$214,$DC
dw -$234,$70
dw -$240,0
dw -$234,-$70
dw -$214,-$DC
dw -$1DE,-$140
dw -$197,-$197
dw -$140,-$1DE
dw -$DC,-$214
dw -$70,-$234
;entry 9
dw 0,-$280
dw $7C,-$273
dw $F4,-$24F
dw $163,-$214
dw $1C4,-$1C4
dw $214,-$163
dw $24F,-$F4
dw $273,-$7C
dw $280,0
dw $273,$7C
dw $24F,$F4
dw $214,$163
dw $1C4,$1C4
dw $163,$214
dw $F4,$24F
dw $7C,$273
dw 0,$280
dw -$7C,$273
dw -$F4,$24F
dw -$163,$214
dw -$1C4,$1C4
dw -$214,$163
dw -$24F,$F4
dw -$273,$7C
dw -$280,0
dw -$273,-$7C
dw -$24F,-$F4
dw -$214,-$163
dw -$1C4,-$1C4
dw -$163,-$214
dw -$F4,-$24F
dw -$7C,-$273
;entry 10
dw 0,-$2C0
dw $89,-$2B2
dw $10D,-$28A
dw $187,-$249
dw $1F1,-$1F1
dw $249,-$187
dw $28A,-$10D
dw $2B2,-$89
dw $2C0,0
dw $2B2,$89
dw $28A,$10D
dw $249,$187
dw $1F1,$1F1
dw $187,$249
dw $10D,$28A
dw $89,$2B2
dw 0,$2C0
dw -$89,$2B2
dw -$10D,$28A
dw -$187,$249
dw -$1F1,$1F1
dw -$249,$187
dw -$28A,$10D
dw -$2B2,$89
dw -$2C0,0
dw -$2B2,-$89
dw -$28A,-$10D
dw -$249,-$187
dw -$1F1,-$1F1
dw -$187,-$249
dw -$10D,-$28A
dw -$89,-$2B2
;entry 11
dw 0,-$300
dw $95,-$2F1
dw $125,-$2C5
dw $1AA,-$27E
dw $21F,-$21F
dw $27E,-$1AA
dw $2C5,-$125
dw $2F1,-$95
dw $300,0
dw $2F1,$95
dw $2C5,$125
dw $27E,$1AA
dw $21F,$21F
dw $1AA,$27E
dw $125,$2C5
dw $95,$2F1
dw 0,$300
dw -$95,$2F1
dw -$125,$2C5
dw -$1AA,$27E
dw -$21F,$21F
dw -$27E,$1AA
dw -$2C5,$125
dw -$2F1,$95
dw -$300,0
dw -$2F1,-$95
dw -$2C5,-$125
dw -$27E,-$1AA
dw -$21F,-$21F
dw -$1AA,-$27E
dw -$125,-$2C5
dw -$95,-$2F1
;entry 12
dw 0,-$340
dw $A2,-$330
dw $13E,-$300
dw $1CE,-$2B3
dw $24C,-$24C
dw $2B3,-$1CE
dw $300,-$13E
dw $330,-$A2
dw $340,0
dw $330,$A2
dw $300,$13E
dw $2B3,$1CE
dw $24C,$24C
dw $1CE,$2B3
dw $13E,$300
dw $A2,$330
dw 0,$340
dw -$A2,$330
dw -$13E,$300
dw -$1CE,$2B3
dw -$24C,$24C
dw -$2B3,$1CE
dw -$300,$13E
dw -$330,$A2
dw -$340,0
dw -$330,-$A2
dw -$300,-$13E
dw -$2B3,-$1CE
dw -$24C,-$24C
dw -$1CE,-$2B3
dw -$13E,-$300
dw -$A2,-$330
;entry 13
dw 0,-$380
dw $AE,-$36E
dw $156,-$33B
dw $1F1,-$2E8
dw $279,-$279
dw $2E8,-$1F1
dw $33B,-$156
dw $36E,-$AE
dw $380,0
dw $36E,$AE
dw $33B,$156
dw $2E8,$1F1
dw $279,$279
dw $1F1,$2E8
dw $156,$33B
dw $AE,$36E
dw 0,$380
dw -$AE,$36E
dw -$156,$33B
dw -$1F1,$2E8
dw -$279,$279
dw -$2E8,$1F1
dw -$33B,$156
dw -$36E,$AE
dw -$380,0
dw -$36E,-$AE
dw -$33B,-$156
dw -$2E8,-$1F1
dw -$279,-$279
dw -$1F1,-$2E8
dw -$156,-$33B
dw -$AE,-$36E
;entry 14
dw 0,-$3C0
dw $BB,-$3AD
dw $16F,-$376
dw $215,-$31E
dw $2A6,-$2A6
dw $31E,-$215
dw $376,-$16F
dw $3AD,-$BB
dw $3C0,0
dw $3AD,$BB
dw $376,$16F
dw $31E,$215
dw $2A6,$2A6
dw $215,$31E
dw $16F,$376
dw $BB,$3AD
dw 0,$3C0
dw -$BB,$3AD
dw -$16F,$376
dw -$215,$31E
dw -$2A6,$2A6
dw -$31E,$215
dw -$376,$16F
dw -$3AD,$BB
dw -$3C0,0
dw -$3AD,-$BB
dw -$376,-$16F
dw -$31E,-$215
dw -$2A6,-$2A6
dw -$215,-$31E
dw -$16F,-$376
dw -$BB,-$3AD
;entry 15
dw 0,-$400
dw $C7,-$3EC
dw $187,-$3B2
dw $238,-$353
dw $2D4,-$2D4
dw $353,-$238
dw $3B2,-$187
dw $3EC,-$C7
dw $400,0
dw $3EC,$C7
dw $3B2,$187
dw $353,$238
dw $2D4,$2D4
dw $238,$353
dw $187,$3B2
dw $C7,$3EC
dw 0,$400
dw -$C7,$3EC
dw -$187,$3B2
dw -$238,$353
dw -$2D4,$2D4
dw -$353,$238
dw -$3B2,$187
dw -$3EC,$C7
dw -$400,0
dw -$3EC,-$C7
dw -$3B2,-$187
dw -$353,-$238
dw -$2D4,-$2D4
dw -$238,-$353
dw -$187,-$3B2
dw -$C7,-$3EC
;entry 16
dw 0,-$440
dw $D4,-$42B
dw $1A0,-$3ED
dw $25C,-$388
dw $301,-$301
dw $388,-$25C
dw $3ED,-$1A0
dw $42B,-$D4
dw $440,0
dw $42B,$D4
dw $3ED,$1A0
dw $388,$25C
dw $301,$301
dw $25C,$388
dw $1A0,$3ED
dw $D4,$42B
dw 0,$440
dw -$D4,$42B
dw -$1A0,$3ED
dw -$25C,$388
dw -$301,$301
dw -$388,$25C
dw -$3ED,$1A0
dw -$42B,$D4
dw -$440,0
dw -$42B,-$D4
dw -$3ED,-$1A0
dw -$388,-$25C
dw -$301,-$301
dw -$25C,-$388
dw -$1A0,-$3ED
dw -$D4,-$42B
;entry 17
dw 0,-$480
dw $E0,-$469
dw $1B8,-$428
dw $280,-$3BD
dw $32E,-$32E
dw $3BD,-$280
dw $428,-$1B8
dw $469,-$E0
dw $480,0
dw $469,$E0
dw $428,$1B8
dw $3BD,$280
dw $32E,$32E
dw $280,$3BD
dw $1B8,$428
dw $E0,$469
dw 0,$480
dw -$E0,$469
dw -$1B8,$428
dw -$280,$3BD
dw -$32E,$32E
dw -$3BD,$280
dw -$428,$1B8
dw -$469,$E0
dw -$480,0
dw -$469,-$E0
dw -$428,-$1B8
dw -$3BD,-$280
dw -$32E,-$32E
dw -$280,-$3BD
dw -$1B8,-$428
dw -$E0,-$469
;entry 18
dw 0,-$4C0
dw $ED,-$4A8
dw $1D1,-$463
dw $2A3,-$3F3
dw $35B,-$35B
dw $3F3,-$2A3
dw $463,-$1D1
dw $4A8,-$ED
dw $4C0,0
dw $4A8,$ED
dw $463,$1D1
dw $3F3,$2A3
dw $35B,$35B
dw $2A3,$3F3
dw $1D1,$463
dw $ED,$4A8
dw 0,$4C0
dw -$ED,$4A8
dw -$1D1,$463
dw -$2A3,$3F3
dw -$35B,$35B
dw -$3F3,$2A3
dw -$463,$1D1
dw -$4A8,$ED
dw -$4C0,0
dw -$4A8,-$ED
dw -$463,-$1D1
dw -$3F3,-$2A3
dw -$35B,-$35B
dw -$2A3,-$3F3
dw -$1D1,-$463
dw -$ED,-$4A8
;entry 19
dw 0,-$500
dw $F9,-$4E7
dw $1E9,-$49E
dw $2C7,-$428
dw $389,-$389
dw $428,-$2C7
dw $49E,-$1E9
dw $4E7,-$F9
dw $500,0
dw $4E7,$F9
dw $49E,$1E9
dw $428,$2C7
dw $389,$389
dw $2C7,$428
dw $1E9,$49E
dw $F9,$4E7
dw 0,$500
dw -$F9,$4E7
dw -$1E9,$49E
dw -$2C7,$428
dw -$389,$389
dw -$428,$2C7
dw -$49E,$1E9
dw -$4E7,$F9
dw -$500,0
dw -$4E7,-$F9
dw -$49E,-$1E9
dw -$428,-$2C7
dw -$389,-$389
dw -$2C7,-$428
dw -$1E9,-$49E
dw -$F9,-$4E7
;entry 20
dw 0,-$540
dw $106,-$526
dw $202,-$4D9
dw $2EA,-$45D
dw $3B6,-$3B6
dw $45D,-$2EA
dw $4D9,-$202
dw $526,-$106
dw $540,0
dw $526,$106
dw $4D9,$202
dw $45D,$2EA
dw $3B6,$3B6
dw $2EA,$45D
dw $202,$4D9
dw $106,$526
dw 0,$540
dw -$106,$526
dw -$202,$4D9
dw -$2EA,$45D
dw -$3B6,$3B6
dw -$45D,$2EA
dw -$4D9,$202
dw -$526,$106
dw -$540,0
dw -$526,-$106
dw -$4D9,-$202
dw -$45D,-$2EA
dw -$3B6,-$3B6
dw -$2EA,-$45D
dw -$202,-$4D9
dw -$106,-$526
;entry 21
dw 0,-$580
dw $112,-$564
dw $21A,-$514
dw $30E,-$492
dw $3E3,-$3E3
dw $492,-$30E
dw $514,-$21A
dw $564,-$112
dw $580,0
dw $564,$112
dw $514,$21A
dw $492,$30E
dw $3E3,$3E3
dw $30E,$492
dw $21A,$514
dw $112,$564
dw 0,$580
dw -$112,$564
dw -$21A,$514
dw -$30E,$492
dw -$3E3,$3E3
dw -$492,$30E
dw -$514,$21A
dw -$564,$112
dw -$580,0
dw -$564,-$112
dw -$514,-$21A
dw -$492,-$30E
dw -$3E3,-$3E3
dw -$30E,-$492
dw -$21A,-$514
dw -$112,-$564
;entry 22
dw 0,-$5C0
dw $11F,-$5A3
dw $233,-$54F
dw $331,-$4C7
dw $410,-$410
dw $4C7,-$331
dw $54F,-$233
dw $5A3,-$11F
dw $5C0,0
dw $5A3,$11F
dw $54F,$233
dw $4C7,$331
dw $410,$410
dw $331,$4C7
dw $233,$54F
dw $11F,$5A3
dw 0,$5C0
dw -$11F,$5A3
dw -$233,$54F
dw -$331,$4C7
dw -$410,$410
dw -$4C7,$331
dw -$54F,$233
dw -$5A3,$11F
dw -$5C0,0
dw -$5A3,-$11F
dw -$54F,-$233
dw -$4C7,-$331
dw -$410,-$410
dw -$331,-$4C7
dw -$233,-$54F
dw -$11F,-$5A3
;entry 23
dw 0,-$600
dw $12B,-$5E2
dw $24B,-$58B
dw $355,-$4FD
dw $43E,-$43E
dw $4FD,-$355
dw $58B,-$24B
dw $5E2,-$12B
dw $600,0
dw $5E2,$12B
dw $58B,$24B
dw $4FD,$355
dw $43E,$43E
dw $355,$4FD
dw $24B,$58B
dw $12B,$5E2
dw 0,$600
dw -$12B,$5E2
dw -$24B,$58B
dw -$355,$4FD
dw -$43E,$43E
dw -$4FD,$355
dw -$58B,$24B
dw -$5E2,$12B
dw -$600,0
dw -$5E2,-$12B
dw -$58B,-$24B
dw -$4FD,-$355
dw -$43E,-$43E
dw -$355,-$4FD
dw -$24B,-$58B
dw -$12B,-$5E2
;entry 24
dw 0,-$640
dw $138,-$621
dw $264,-$5C6
dw $378,-$532
dw $46B,-$46B
dw $532,-$378
dw $5C6,-$264
dw $621,-$138
dw $640,0
dw $621,$138
dw $5C6,$264
dw $532,$378
dw $46B,$46B
dw $378,$532
dw $264,$5C6
dw $138,$621
dw 0,$640
dw -$138,$621
dw -$264,$5C6
dw -$378,$532
dw -$46B,$46B
dw -$532,$378
dw -$5C6,$264
dw -$621,$138
dw -$640,0
dw -$621,-$138
dw -$5C6,-$264
dw -$532,-$378
dw -$46B,-$46B
dw -$378,-$532
dw -$264,-$5C6
dw -$138,-$621
;entry 25
dw 0,-$680
dw $144,-$660
dw $27C,-$601
dw $39C,-$567
dw $498,-$498
dw $567,-$39C
dw $601,-$27C
dw $660,-$144
dw $680,0
dw $660,$144
dw $601,$27C
dw $567,$39C
dw $498,$498
dw $39C,$567
dw $27C,$601
dw $144,$660
dw 0,$680
dw -$144,$660
dw -$27C,$601
dw -$39C,$567
dw -$498,$498
dw -$567,$39C
dw -$601,$27C
dw -$660,$144
dw -$680,0
dw -$660,-$144
dw -$601,-$27C
dw -$567,-$39C
dw -$498,-$498
dw -$39C,-$567
dw -$27C,-$601
dw -$144,-$660
;entry 26
dw 0,-$6C0
dw $151,-$69E
dw $295,-$63C
dw $3C0,-$59C
dw $4C5,-$4C5
dw $59C,-$3C0
dw $63C,-$295
dw $69E,-$151
dw $6C0,0
dw $69E,$151
dw $63C,$295
dw $59C,$3C0
dw $4C5,$4C5
dw $3C0,$59C
dw $295,$63C
dw $151,$69E
dw 0,$6C0
dw -$151,$69E
dw -$295,$63C
dw -$3C0,$59C
dw -$4C5,$4C5
dw -$59C,$3C0
dw -$63C,$295
dw -$69E,$151
dw -$6C0,0
dw -$69E,-$151
dw -$63C,-$295
dw -$59C,-$3C0
dw -$4C5,-$4C5
dw -$3C0,-$59C
dw -$295,-$63C
dw -$151,-$69E
;entry 27
dw 0,-$700
dw $15D,-$6DD
dw $2AD,-$677
dw $3E3,-$5D1
dw $4F3,-$4F3
dw $5D1,-$3E3
dw $677,-$2AD
dw $6DD,-$15D
dw $700,0
dw $6DD,$15D
dw $677,$2AD
dw $5D1,$3E3
dw $4F3,$4F3
dw $3E3,$5D1
dw $2AD,$677
dw $15D,$6DD
dw 0,$700
dw -$15D,$6DD
dw -$2AD,$677
dw -$3E3,$5D1
dw -$4F3,$4F3
dw -$5D1,$3E3
dw -$677,$2AD
dw -$6DD,$15D
dw -$700,0
dw -$6DD,-$15D
dw -$677,-$2AD
dw -$5D1,-$3E3
dw -$4F3,-$4F3
dw -$3E3,-$5D1
dw -$2AD,-$677
dw -$15D,-$6DD
;entry 28
dw 0,-$740
dw $16A,-$71C
dw $2C6,-$6B2
dw $407,-$607
dw $520,-$520
dw $607,-$407
dw $6B2,-$2C6
dw $71C,-$16A
dw $740,0
dw $71C,$16A
dw $6B2,$2C6
dw $607,$407
dw $520,$520
dw $407,$607
dw $2C6,$6B2
dw $16A,$71C
dw 0,$740
dw -$16A,$71C
dw -$2C6,$6B2
dw -$407,$607
dw -$520,$520
dw -$607,$407
dw -$6B2,$2C6
dw -$71C,$16A
dw -$740,0
dw -$71C,-$16A
dw -$6B2,-$2C6
dw -$607,-$407
dw -$520,-$520
dw -$407,-$607
dw -$2C6,-$6B2
dw -$16A,-$71C
;entry 29
dw 0,-$780
dw $176,-$75B
dw $2DE,-$6ED
dw $42A,-$63C
dw $54D,-$54D
dw $63C,-$42A
dw $6ED,-$2DE
dw $75B,-$176
dw $780,0
dw $75B,$176
dw $6ED,$2DE
dw $63C,$42A
dw $54D,$54D
dw $42A,$63C
dw $2DE,$6ED
dw $176,$75B
dw 0,$780
dw -$176,$75B
dw -$2DE,$6ED
dw -$42A,$63C
dw -$54D,$54D
dw -$63C,$42A
dw -$6ED,$2DE
dw -$75B,$176
dw -$780,0
dw -$75B,-$176
dw -$6ED,-$2DE
dw -$63C,-$42A
dw -$54D,-$54D
dw -$42A,-$63C
dw -$2DE,-$6ED
dw -$176,-$75B
;entry 30
dw 0,-$7C0
dw $183,-$799
dw $2F7,-$728
dw $44E,-$671
dw $57A,-$57A
dw $671,-$44E
dw $728,-$2F7
dw $799,-$183
dw $7C0,0
dw $799,$183
dw $728,$2F7
dw $671,$44E
dw $57A,$57A
dw $44E,$671
dw $2F7,$728
dw $183,$799
dw 0,$7C0
dw -$183,$799
dw -$2F7,$728
dw -$44E,$671
dw -$57A,$57A
dw -$671,$44E
dw -$728,$2F7
dw -$799,$183
dw -$7C0,0
dw -$799,-$183
dw -$728,-$2F7
dw -$671,-$44E
dw -$57A,-$57A
dw -$44E,-$671
dw -$2F7,-$728
dw -$183,-$799
;entry 31
dw 0,-$800
dw $18F,-$7D8
dw $30F,-$764
dw $471,-$6A6
dw $5A8,-$5A8
dw $6A6,-$471
dw $764,-$30F
dw $7D8,-$18F
dw $800,0
dw $7D8,$18F
dw $764,$30F
dw $6A6,$471
dw $5A8,$5A8
dw $471,$6A6
dw $30F,$764
dw $18F,$7D8
dw 0,$800
dw -$18F,$7D8
dw -$30F,$764
dw -$471,$6A6
dw -$5A8,$5A8
dw -$6A6,$471
dw -$764,$30F
dw -$7D8,$18F
dw -$800,0
dw -$7D8,-$18F
dw -$764,-$30F
dw -$6A6,-$471
dw -$5A8,-$5A8
dw -$471,-$6A6
dw -$30F,-$764
dw -$18F,-$7D8
;entry 32
dw 0,-$840
dw $19C,-$817
dw $328,-$79F
dw $495,-$6DC
dw $5D5,-$5D5
dw $6DC,-$495
dw $79F,-$328
dw $817,-$19C
dw $840,0
dw $817,$19C
dw $79F,$328
dw $6DC,$495
dw $5D5,$5D5
dw $495,$6DC
dw $328,$79F
dw $19C,$817
dw 0,$840
dw -$19C,$817
dw -$328,$79F
dw -$495,$6DC
dw -$5D5,$5D5
dw -$6DC,$495
dw -$79F,$328
dw -$817,$19C
dw -$840,0
dw -$817,-$19C
dw -$79F,-$328
dw -$6DC,-$495
dw -$5D5,-$5D5
dw -$495,-$6DC
dw -$328,-$79F
dw -$19C,-$817
;entry 33
dw 0,-$880
dw $1A8,-$856
dw $340,-$7DA
dw $4B8,-$711
dw $602,-$602
dw $711,-$4B8
dw $7DA,-$340
dw $856,-$1A8
dw $880,0
dw $856,$1A8
dw $7DA,$340
dw $711,$4B8
dw $602,$602
dw $4B8,$711
dw $340,$7DA
dw $1A8,$856
dw 0,$880
dw -$1A8,$856
dw -$340,$7DA
dw -$4B8,$711
dw -$602,$602
dw -$711,$4B8
dw -$7DA,$340
dw -$856,$1A8
dw -$880,0
dw -$856,-$1A8
dw -$7DA,-$340
dw -$711,-$4B8
dw -$602,-$602
dw -$4B8,-$711
dw -$340,-$7DA
dw -$1A8,-$856
;entry 34
dw 0,-$8C0
dw $1B5,-$894
dw $359,-$815
dw $4DC,-$746
dw $62F,-$62F
dw $746,-$4DC
dw $815,-$359
dw $894,-$1B5
dw $8C0,0
dw $894,$1B5
dw $815,$359
dw $746,$4DC
dw $62F,$62F
dw $4DC,$746
dw $359,$815
dw $1B5,$894
dw 0,$8C0
dw -$1B5,$894
dw -$359,$815
dw -$4DC,$746
dw -$62F,$62F
dw -$746,$4DC
dw -$815,$359
dw -$894,$1B5
dw -$8C0,0
dw -$894,-$1B5
dw -$815,-$359
dw -$746,-$4DC
dw -$62F,-$62F
dw -$4DC,-$746
dw -$359,-$815
dw -$1B5,-$894
;entry 35
dw 0,-$900
dw $1C1,-$8D3
dw $371,-$850
dw $500,-$77B
dw $65D,-$65D
dw $77B,-$500
dw $850,-$371
dw $8D3,-$1C1
dw $900,0
dw $8D3,$1C1
dw $850,$371
dw $77B,$500
dw $65D,$65D
dw $500,$77B
dw $371,$850
dw $1C1,$8D3
dw 0,$900
dw -$1C1,$8D3
dw -$371,$850
dw -$500,$77B
dw -$65D,$65D
dw -$77B,$500
dw -$850,$371
dw -$8D3,$1C1
dw -$900,0
dw -$8D3,-$1C1
dw -$850,-$371
dw -$77B,-$500
dw -$65D,-$65D
dw -$500,-$77B
dw -$371,-$850
dw -$1C1,-$8D3
;entry 36
dw 0,-$940
dw $1CD,-$912
dw $38A,-$88B
dw $523,-$7B0
dw $68A,-$68A
dw $7B0,-$523
dw $88B,-$38A
dw $912,-$1CD
dw $940,0
dw $912,$1CD
dw $88B,$38A
dw $7B0,$523
dw $68A,$68A
dw $523,$7B0
dw $38A,$88B
dw $1CD,$912
dw 0,$940
dw -$1CD,$912
dw -$38A,$88B
dw -$523,$7B0
dw -$68A,$68A
dw -$7B0,$523
dw -$88B,$38A
dw -$912,$1CD
dw -$940,0
dw -$912,-$1CD
dw -$88B,-$38A
dw -$7B0,-$523
dw -$68A,-$68A
dw -$523,-$7B0
dw -$38A,-$88B
dw -$1CD,-$912
;entry 37
dw 0,-$980
dw $1DA,-$951
dw $3A2,-$8C6
dw $547,-$7E6
dw $6B7,-$6B7
dw $7E6,-$547
dw $8C6,-$3A2
dw $951,-$1DA
dw $980,0
dw $951,$1DA
dw $8C6,$3A2
dw $7E6,$547
dw $6B7,$6B7
dw $547,$7E6
dw $3A2,$8C6
dw $1DA,$951
dw 0,$980
dw -$1DA,$951
dw -$3A2,$8C6
dw -$547,$7E6
dw -$6B7,$6B7
dw -$7E6,$547
dw -$8C6,$3A2
dw -$951,$1DA
dw -$980,0
dw -$951,-$1DA
dw -$8C6,-$3A2
dw -$7E6,-$547
dw -$6B7,-$6B7
dw -$547,-$7E6
dw -$3A2,-$8C6
dw -$1DA,-$951
;entry 38
dw 0,-$9C0
dw $1E6,-$990
dw $3BB,-$902
dw $56A,-$81B
dw $6E4,-$6E4
dw $81B,-$56A
dw $902,-$3BB
dw $990,-$1E6
dw $9C0,0
dw $990,$1E6
dw $902,$3BB
dw $81B,$56A
dw $6E4,$6E4
dw $56A,$81B
dw $3BB,$902
dw $1E6,$990
dw 0,$9C0
dw -$1E6,$990
dw -$3BB,$902
dw -$56A,$81B
dw -$6E4,$6E4
dw -$81B,$56A
dw -$902,$3BB
dw -$990,$1E6
dw -$9C0,0
dw -$990,-$1E6
dw -$902,-$3BB
dw -$81B,-$56A
dw -$6E4,-$6E4
dw -$56A,-$81B
dw -$3BB,-$902
dw -$1E6,-$990
;entry 39
dw 0,-$A00
dw $1F3,-$9CE
dw $3D3,-$93D
dw $58E,-$850
dw $712,-$712
dw $850,-$58E
dw $93D,-$3D3
dw $9CE,-$1F3
dw $A00,0
dw $9CE,$1F3
dw $93D,$3D3
dw $850,$58E
dw $712,$712
dw $58E,$850
dw $3D3,$93D
dw $1F3,$9CE
dw 0,$A00
dw -$1F3,$9CE
dw -$3D3,$93D
dw -$58E,$850
dw -$712,$712
dw -$850,$58E
dw -$93D,$3D3
dw -$9CE,$1F3
dw -$A00,0
dw -$9CE,-$1F3
dw -$93D,-$3D3
dw -$850,-$58E
dw -$712,-$712
dw -$58E,-$850
dw -$3D3,-$93D
dw -$1F3,-$9CE
;entry 40
dw 0,-$A40
dw $1FF,-$A0D
dw $3EC,-$978
dw $5B1,-$885
dw $73F,-$73F
dw $885,-$5B1
dw $978,-$3EC
dw $A0D,-$1FF
dw $A40,0
dw $A0D,$1FF
dw $978,$3EC
dw $885,$5B1
dw $73F,$73F
dw $5B1,$885
dw $3EC,$978
dw $1FF,$A0D
dw 0,$A40
dw -$1FF,$A0D
dw -$3EC,$978
dw -$5B1,$885
dw -$73F,$73F
dw -$885,$5B1
dw -$978,$3EC
dw -$A0D,$1FF
dw -$A40,0
dw -$A0D,-$1FF
dw -$978,-$3EC
dw -$885,-$5B1
dw -$73F,-$73F
dw -$5B1,-$885
dw -$3EC,-$978
dw -$1FF,-$A0D
;entry 41
dw 0,-$A80
dw $20C,-$A4C
dw $404,-$9B3
dw $5D5,-$8BA
dw $76C,-$76C
dw $8BA,-$5D5
dw $9B3,-$404
dw $A4C,-$20C
dw $A80,0
dw $A4C,$20C
dw $9B3,$404
dw $8BA,$5D5
dw $76C,$76C
dw $5D5,$8BA
dw $404,$9B3
dw $20C,$A4C
dw 0,$A80
dw -$20C,$A4C
dw -$404,$9B3
dw -$5D5,$8BA
dw -$76C,$76C
dw -$8BA,$5D5
dw -$9B3,$404
dw -$A4C,$20C
dw -$A80,0
dw -$A4C,-$20C
dw -$9B3,-$404
dw -$8BA,-$5D5
dw -$76C,-$76C
dw -$5D5,-$8BA
dw -$404,-$9B3
dw -$20C,-$A4C
;entry 42
dw 0,-$AC0
dw $218,-$A8B
dw $41D,-$9EE
dw $5F8,-$8F0
dw $799,-$799
dw $8F0,-$5F8
dw $9EE,-$41D
dw $A8B,-$218
dw $AC0,0
dw $A8B,$218
dw $9EE,$41D
dw $8F0,$5F8
dw $799,$799
dw $5F8,$8F0
dw $41D,$9EE
dw $218,$A8B
dw 0,$AC0
dw -$218,$A8B
dw -$41D,$9EE
dw -$5F8,$8F0
dw -$799,$799
dw -$8F0,$5F8
dw -$9EE,$41D
dw -$A8B,$218
dw -$AC0,0
dw -$A8B,-$218
dw -$9EE,-$41D
dw -$8F0,-$5F8
dw -$799,-$799
dw -$5F8,-$8F0
dw -$41D,-$9EE
dw -$218,-$A8B
;entry 43
dw 0,-$B00
dw $225,-$AC9
dw $435,-$A29
dw $61C,-$925
dw $7C7,-$7C7
dw $925,-$61C
dw $A29,-$435
dw $AC9,-$225
dw $B00,0
dw $AC9,$225
dw $A29,$435
dw $925,$61C
dw $7C7,$7C7
dw $61C,$925
dw $435,$A29
dw $225,$AC9
dw 0,$B00
dw -$225,$AC9
dw -$435,$A29
dw -$61C,$925
dw -$7C7,$7C7
dw -$925,$61C
dw -$A29,$435
dw -$AC9,$225
dw -$B00,0
dw -$AC9,-$225
dw -$A29,-$435
dw -$925,-$61C
dw -$7C7,-$7C7
dw -$61C,-$925
dw -$435,-$A29
dw -$225,-$AC9
;entry 44
dw 0,-$B40
dw $231,-$B08
dw $44E,-$A64
dw $640,-$95A
dw $7F4,-$7F4
dw $95A,-$640
dw $A64,-$44E
dw $B08,-$231
dw $B40,0
dw $B08,$231
dw $A64,$44E
dw $95A,$640
dw $7F4,$7F4
dw $640,$95A
dw $44E,$A64
dw $231,$B08
dw 0,$B40
dw -$231,$B08
dw -$44E,$A64
dw -$640,$95A
dw -$7F4,$7F4
dw -$95A,$640
dw -$A64,$44E
dw -$B08,$231
dw -$B40,0
dw -$B08,-$231
dw -$A64,-$44E
dw -$95A,-$640
dw -$7F4,-$7F4
dw -$640,-$95A
dw -$44E,-$A64
dw -$231,-$B08
;entry 45
dw 0,-$B80
dw $23E,-$B47
dw $466,-$A9F
dw $663,-$98F
dw $821,-$821
dw $98F,-$663
dw $A9F,-$466
dw $B47,-$23E
dw $B80,0
dw $B47,$23E
dw $A9F,$466
dw $98F,$663
dw $821,$821
dw $663,$98F
dw $466,$A9F
dw $23E,$B47
dw 0,$B80
dw -$23E,$B47
dw -$466,$A9F
dw -$663,$98F
dw -$821,$821
dw -$98F,$663
dw -$A9F,$466
dw -$B47,$23E
dw -$B80,0
dw -$B47,-$23E
dw -$A9F,-$466
dw -$98F,-$663
dw -$821,-$821
dw -$663,-$98F
dw -$466,-$A9F
dw -$23E,-$B47
;entry 46
dw 0,-$BC0
dw $24A,-$B86
dw $47F,-$ADB
dw $687,-$9C5
dw $84E,-$84E
dw $9C5,-$687
dw $ADB,-$47F
dw $B86,-$24A
dw $BC0,0
dw $B86,$24A
dw $ADB,$47F
dw $9C5,$687
dw $84E,$84E
dw $687,$9C5
dw $47F,$ADB
dw $24A,$B86
dw 0,$BC0
dw -$24A,$B86
dw -$47F,$ADB
dw -$687,$9C5
dw -$84E,$84E
dw -$9C5,$687
dw -$ADB,$47F
dw -$B86,$24A
dw -$BC0,0
dw -$B86,-$24A
dw -$ADB,-$47F
dw -$9C5,-$687
dw -$84E,-$84E
dw -$687,-$9C5
dw -$47F,-$ADB
dw -$24A,-$B86
;entry 47
dw 0,-$C00
dw $257,-$BC4
dw $497,-$B16
dw $6AA,-$9FA
dw $87C,-$87C
dw $9FA,-$6AA
dw $B16,-$497
dw $BC4,-$257
dw $C00,0
dw $BC4,$257
dw $B16,$497
dw $9FA,$6AA
dw $87C,$87C
dw $6AA,$9FA
dw $497,$B16
dw $257,$BC4
dw 0,$C00
dw -$257,$BC4
dw -$497,$B16
dw -$6AA,$9FA
dw -$87C,$87C
dw -$9FA,$6AA
dw -$B16,$497
dw -$BC4,$257
dw -$C00,0
dw -$BC4,-$257
dw -$B16,-$497
dw -$9FA,-$6AA
dw -$87C,-$87C
dw -$6AA,-$9FA
dw -$497,-$B16
dw -$257,-$BC4
;entry 48
dw 0,-$C40
dw $263,-$C03
dw $4B0,-$B51
dw $6CE,-$A2F
dw $8A9,-$8A9
dw $A2F,-$6CE
dw $B51,-$4B0
dw $C03,-$263
dw $C40,0
dw $C03,$263
dw $B51,$4B0
dw $A2F,$6CE
dw $8A9,$8A9
dw $6CE,$A2F
dw $4B0,$B51
dw $263,$C03
dw 0,$C40
dw -$263,$C03
dw -$4B0,$B51
dw -$6CE,$A2F
dw -$8A9,$8A9
dw -$A2F,$6CE
dw -$B51,$4B0
dw -$C03,$263
dw -$C40,0
dw -$C03,-$263
dw -$B51,-$4B0
dw -$A2F,-$6CE
dw -$8A9,-$8A9
dw -$6CE,-$A2F
dw -$4B0,-$B51
dw -$263,-$C03
;entry 49
dw 0,-$C80
dw $270,-$C42
dw $4C8,-$B8C
dw $6F1,-$A64
dw $8D6,-$8D6
dw $A64,-$6F1
dw $B8C,-$4C8
dw $C42,-$270
dw $C80,0
dw $C42,$270
dw $B8C,$4C8
dw $A64,$6F1
dw $8D6,$8D6
dw $6F1,$A64
dw $4C8,$B8C
dw $270,$C42
dw 0,$C80
dw -$270,$C42
dw -$4C8,$B8C
dw -$6F1,$A64
dw -$8D6,$8D6
dw -$A64,$6F1
dw -$B8C,$4C8
dw -$C42,$270
dw -$C80,0
dw -$C42,-$270
dw -$B8C,-$4C8
dw -$A64,-$6F1
dw -$8D6,-$8D6
dw -$6F1,-$A64
dw -$4C8,-$B8C
dw -$270,-$C42
;entry 50
dw 0,-$CC0
dw $27C,-$C81
dw $4E1,-$BC7
dw $715,-$A99
dw $903,-$903
dw $A99,-$715
dw $BC7,-$4E1
dw $C81,-$27C
dw $CC0,0
dw $C81,$27C
dw $BC7,$4E1
dw $A99,$715
dw $903,$903
dw $715,$A99
dw $4E1,$BC7
dw $27C,$C81
dw 0,$CC0
dw -$27C,$C81
dw -$4E1,$BC7
dw -$715,$A99
dw -$903,$903
dw -$A99,$715
dw -$BC7,$4E1
dw -$C81,$27C
dw -$CC0,0
dw -$C81,-$27C
dw -$BC7,-$4E1
dw -$A99,-$715
dw -$903,-$903
dw -$715,-$A99
dw -$4E1,-$BC7
dw -$27C,-$C81
;entry 51
dw 0,-$D00
dw $289,-$CC0
dw $4F9,-$C02
dw $738,-$ACF
dw $931,-$931
dw $ACF,-$738
dw $C02,-$4F9
dw $CC0,-$289
dw $D00,0
dw $CC0,$289
dw $C02,$4F9
dw $ACF,$738
dw $931,$931
dw $738,$ACF
dw $4F9,$C02
dw $289,$CC0
dw 0,$D00
dw -$289,$CC0
dw -$4F9,$C02
dw -$738,$ACF
dw -$931,$931
dw -$ACF,$738
dw -$C02,$4F9
dw -$CC0,$289
dw -$D00,0
dw -$CC0,-$289
dw -$C02,-$4F9
dw -$ACF,-$738
dw -$931,-$931
dw -$738,-$ACF
dw -$4F9,-$C02
dw -$289,-$CC0
;entry 52
dw 0,-$D40
dw $295,-$CFE
dw $512,-$C3D
dw $75C,-$B04
dw $95E,-$95E
dw $B04,-$75C
dw $C3D,-$512
dw $CFE,-$295
dw $D40,0
dw $CFE,$295
dw $C3D,$512
dw $B04,$75C
dw $95E,$95E
dw $75C,$B04
dw $512,$C3D
dw $295,$CFE
dw 0,$D40
dw -$295,$CFE
dw -$512,$C3D
dw -$75C,$B04
dw -$95E,$95E
dw -$B04,$75C
dw -$C3D,$512
dw -$CFE,$295
dw -$D40,0
dw -$CFE,-$295
dw -$C3D,-$512
dw -$B04,-$75C
dw -$95E,-$95E
dw -$75C,-$B04
dw -$512,-$C3D
dw -$295,-$CFE
;entry 53
dw 0,-$D80
dw $2A2,-$D3D
dw $52A,-$C78
dw $780,-$B39
dw $98B,-$98B
dw $B39,-$780
dw $C78,-$52A
dw $D3D,-$2A2
dw $D80,0
dw $D3D,$2A2
dw $C78,$52A
dw $B39,$780
dw $98B,$98B
dw $780,$B39
dw $52A,$C78
dw $2A2,$D3D
dw 0,$D80
dw -$2A2,$D3D
dw -$52A,$C78
dw -$780,$B39
dw -$98B,$98B
dw -$B39,$780
dw -$C78,$52A
dw -$D3D,$2A2
dw -$D80,0
dw -$D3D,-$2A2
dw -$C78,-$52A
dw -$B39,-$780
dw -$98B,-$98B
dw -$780,-$B39
dw -$52A,-$C78
dw -$2A2,-$D3D
;entry 54
dw 0,-$DC0
dw $2AE,-$D7C
dw $543,-$CB4
dw $7A3,-$B6E
dw $9B9,-$9B9
dw $B6E,-$7A3
dw $CB4,-$543
dw $D7C,-$2AE
dw $DC0,0
dw $D7C,$2AE
dw $CB4,$543
dw $B6E,$7A3
dw $9B9,$9B9
dw $7A3,$B6E
dw $543,$CB4
dw $2AE,$D7C
dw 0,$DC0
dw -$2AE,$D7C
dw -$543,$CB4
dw -$7A3,$B6E
dw -$9B9,$9B9
dw -$B6E,$7A3
dw -$CB4,$543
dw -$D7C,$2AE
dw -$DC0,0
dw -$D7C,-$2AE
dw -$CB4,-$543
dw -$B6E,-$7A3
dw -$9B9,-$9B9
dw -$7A3,-$B6E
dw -$543,-$CB4
dw -$2AE,-$D7C
;entry 55
dw 0,-$E00
dw $2BB,-$DBB
dw $55B,-$CEF
dw $7C7,-$BA3
dw $9E6,-$9E6
dw $BA3,-$7C7
dw $CEF,-$55B
dw $DBB,-$2BB
dw $E00,0
dw $DBB,$2BB
dw $CEF,$55B
dw $BA3,$7C7
dw $9E6,$9E6
dw $7C7,$BA3
dw $55B,$CEF
dw $2BB,$DBB
dw 0,$E00
dw -$2BB,$DBB
dw -$55B,$CEF
dw -$7C7,$BA3
dw -$9E6,$9E6
dw -$BA3,$7C7
dw -$CEF,$55B
dw -$DBB,$2BB
dw -$E00,0
dw -$DBB,-$2BB
dw -$CEF,-$55B
dw -$BA3,-$7C7
dw -$9E6,-$9E6
dw -$7C7,-$BA3
dw -$55B,-$CEF
dw -$2BB,-$DBB
;entry 56
dw 0,-$E40
dw $2C7,-$DF9
dw $574,-$D2A
dw $7EA,-$BD9
dw $A13,-$A13
dw $BD9,-$7EA
dw $D2A,-$574
dw $DF9,-$2C7
dw $E40,0
dw $DF9,$2C7
dw $D2A,$574
dw $BD9,$7EA
dw $A13,$A13
dw $7EA,$BD9
dw $574,$D2A
dw $2C7,$DF9
dw 0,$E40
dw -$2C7,$DF9
dw -$574,$D2A
dw -$7EA,$BD9
dw -$A13,$A13
dw -$BD9,$7EA
dw -$D2A,$574
dw -$DF9,$2C7
dw -$E40,0
dw -$DF9,-$2C7
dw -$D2A,-$574
dw -$BD9,-$7EA
dw -$A13,-$A13
dw -$7EA,-$BD9
dw -$574,-$D2A
dw -$2C7,-$DF9
;entry 57
dw 0,-$E80
dw $2D4,-$E38
dw $58C,-$D65
dw $80E,-$C0E
dw $A40,-$A40
dw $C0E,-$80E
dw $D65,-$58C
dw $E38,-$2D4
dw $E80,0
dw $E38,$2D4
dw $D65,$58C
dw $C0E,$80E
dw $A40,$A40
dw $80E,$C0E
dw $58C,$D65
dw $2D4,$E38
dw 0,$E80
dw -$2D4,$E38
dw -$58C,$D65
dw -$80E,$C0E
dw -$A40,$A40
dw -$C0E,$80E
dw -$D65,$58C
dw -$E38,$2D4
dw -$E80,0
dw -$E38,-$2D4
dw -$D65,-$58C
dw -$C0E,-$80E
dw -$A40,-$A40
dw -$80E,-$C0E
dw -$58C,-$D65
dw -$2D4,-$E38
;entry 58
dw 0,-$EC0
dw $2E0,-$E77
dw $5A5,-$DA0
dw $831,-$C43
dw $A6E,-$A6E
dw $C43,-$831
dw $DA0,-$5A5
dw $E77,-$2E0
dw $EC0,0
dw $E77,$2E0
dw $DA0,$5A5
dw $C43,$831
dw $A6E,$A6E
dw $831,$C43
dw $5A5,$DA0
dw $2E0,$E77
dw 0,$EC0
dw -$2E0,$E77
dw -$5A5,$DA0
dw -$831,$C43
dw -$A6E,$A6E
dw -$C43,$831
dw -$DA0,$5A5
dw -$E77,$2E0
dw -$EC0,0
dw -$E77,-$2E0
dw -$DA0,-$5A5
dw -$C43,-$831
dw -$A6E,-$A6E
dw -$831,-$C43
dw -$5A5,-$DA0
dw -$2E0,-$E77
;entry 59
dw 0,-$F00
dw $2ED,-$EB6
dw $5BD,-$DDB
dw $855,-$C78
dw $A9B,-$A9B
dw $C78,-$855
dw $DDB,-$5BD
dw $EB6,-$2ED
dw $F00,0
dw $EB6,$2ED
dw $DDB,$5BD
dw $C78,$855
dw $A9B,$A9B
dw $855,$C78
dw $5BD,$DDB
dw $2ED,$EB6
dw 0,$F00
dw -$2ED,$EB6
dw -$5BD,$DDB
dw -$855,$C78
dw -$A9B,$A9B
dw -$C78,$855
dw -$DDB,$5BD
dw -$EB6,$2ED
dw -$F00,0
dw -$EB6,-$2ED
dw -$DDB,-$5BD
dw -$C78,-$855
dw -$A9B,-$A9B
dw -$855,-$C78
dw -$5BD,-$DDB
dw -$2ED,-$EB6
;entry 60
dw 0,-$F40
dw $2F9,-$EF4
dw $5D5,-$E16
dw $878,-$CAE
dw $AC8,-$AC8
dw $CAE,-$878
dw $E16,-$5D5
dw $EF4,-$2F9
dw $F40,0
dw $EF4,$2F9
dw $E16,$5D5
dw $CAE,$878
dw $AC8,$AC8
dw $878,$CAE
dw $5D5,$E16
dw $2F9,$EF4
dw 0,$F40
dw -$2F9,$EF4
dw -$5D5,$E16
dw -$878,$CAE
dw -$AC8,$AC8
dw -$CAE,$878
dw -$E16,$5D5
dw -$EF4,$2F9
dw -$F40,0
dw -$EF4,-$2F9
dw -$E16,-$5D5
dw -$CAE,-$878
dw -$AC8,-$AC8
dw -$878,-$CAE
dw -$5D5,-$E16
dw -$2F9,-$EF4
;entry 61
dw 0,-$F80
dw $306,-$F33
dw $5EE,-$E51
dw $89C,-$CE3
dw $AF5,-$AF5
dw $CE3,-$89C
dw $E51,-$5EE
dw $F33,-$306
dw $F80,0
dw $F33,$306
dw $E51,$5EE
dw $CE3,$89C
dw $AF5,$AF5
dw $89C,$CE3
dw $5EE,$E51
dw $306,$F33
dw 0,$F80
dw -$306,$F33
dw -$5EE,$E51
dw -$89C,$CE3
dw -$AF5,$AF5
dw -$CE3,$89C
dw -$E51,$5EE
dw -$F33,$306
dw -$F80,0
dw -$F33,-$306
dw -$E51,-$5EE
dw -$CE3,-$89C
dw -$AF5,-$AF5
dw -$89C,-$CE3
dw -$5EE,-$E51
dw -$306,-$F33
;entry 62
dw 0,-$FC0
dw $312,-$F72
dw $606,-$E8D
dw $8C0,-$D18
dw $B23,-$B23
dw $D18,-$8C0
dw $E8D,-$606
dw $F72,-$312
dw $FC0,0
dw $F72,$312
dw $E8D,$606
dw $D18,$8C0
dw $B23,$B23
dw $8C0,$D18
dw $606,$E8D
dw $312,$F72
dw 0,$FC0
dw -$312,$F72
dw -$606,$E8D
dw -$8C0,$D18
dw -$B23,$B23
dw -$D18,$8C0
dw -$E8D,$606
dw -$F72,$312
dw -$FC0,0
dw -$F72,-$312
dw -$E8D,-$606
dw -$D18,-$8C0
dw -$B23,-$B23
dw -$8C0,-$D18
dw -$606,-$E8D
dw -$312,-$F72

jr_001_5ff7:
    push de
    xor a
    ld [unk_c822], a
    ld [unk_c824], a
    ld [unk_c825], a
    ld a, [unk_c821]
    ld [unk_c821], a
    ld a, [unk_c823]
    ld [unk_c823], a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld d, a
    ld a, [unk_c821]
    sub d
    ld [unk_c821], a
    ld a, [unk_c822]
    sbc $00
    ld [unk_c822], a
    bit 7, a
    jr z, jr_001_6033

    ld a, [unk_c821]
    cpl
    inc a
    ld [unk_c821], a
    ld hl, unk_c825
    inc [hl]

jr_001_6033:
    ld a, [unk_c821]
    and $f0
    swap a
    srl a
    ld d, a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld e, a
    ld a, [unk_c823]
    sub e
    ld [unk_c823], a
    ld a, [unk_c824]
    sbc $00
    ld [unk_c824], a
    bit 7, a
    jr z, jr_001_6063

    ld a, [unk_c823]
    cpl
    inc a
    ld [unk_c823], a
    ld hl, unk_c825
    inc [hl]
    inc [hl]

jr_001_6063:
    ld a, [unk_c823]
    and $f0
    swap a
    srl a
    cp d
    jr nc, jr_001_6070

    ld a, d

jr_001_6070:
    ld [unk_c827], a
    and a
    jr z, jr_001_608b

    ld h, a
    ld l, a
    ld a, [unk_c821]

jr_001_607b:
    srl a
    dec h
    jr nz, jr_001_607b

    ld e, a
    ld a, [unk_c823]

jr_001_6084:
    srl a
    dec l
    jr nz, jr_001_6084

    jr jr_001_6092

jr_001_608b:
    ld a, [unk_c821]
    ld e, a
    ld a, [unk_c823]

jr_001_6092:
    ld h, $00
    ld l, a
    add hl, hl
    add hl, hl
    add hl, hl
    add hl, hl
    add hl, hl
    ld d, $00
    add hl, de
    push hl
    ld de, $60f8
    add hl, de
    ld a, [unk_c825]
    and a
    jr z, jr_001_60ce

    cp $01
    jr z, jr_001_60ba

    cp $02
    jr z, jr_001_60c4

    ld a, [hl]
    add $10
    and $1f
    ld [fade_speed], a
    jr jr_001_60d2

jr_001_60ba:
    ld a, [hl]
    sub $20
    cpl
    inc a
    ld [fade_speed], a
    jr jr_001_60d2

jr_001_60c4:
    ld a, [hl]
    sub $10
    cpl
    inc a
    ld [fade_speed], a
    jr jr_001_60d2

jr_001_60ce:
    ld a, [hl]
    ld [fade_speed], a

jr_001_60d2:
    pop hl
    ld de, $64f8
    add hl, de
    ld a, [unk_c827]
    and a
    jr z, jr_001_60f2

    ld d, [hl]

jr_001_60de:
    sla d
    jr c, jr_001_60eb

    dec a
    jr nz, jr_001_60de

    ld a, d
    ld [unk_c821], a
    jr jr_001_60f6

jr_001_60eb:
    ld a, $ff
    ld [unk_c821], a
    jr jr_001_60f6

jr_001_60f2:
    ld a, [hl]
    ld [unk_c821], a

jr_001_60f6:
    pop de
    ret


db $10,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
db $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
db $10,$0C,$0A,$0A,$09,$09,$09,$09,$09,$09,$09,$08,$08,$08,$08,$08
db $08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
db $10,$0E,$0C,$0B,$0A,$0A,$0A,$09,$09,$09,$09,$09,$09,$09,$09,$09
db $09,$09,$09,$09,$09,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08,$08
db $10,$0E,$0D,$0C,$0B,$0B,$0A,$0A,$0A,$0A,$09,$09,$09,$09,$09,$09
db $09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$08
db $10,$0F,$0E,$0D,$0C,$0B,$0B,$0B,$0A,$0A,$0A,$0A,$0A,$0A,$09,$09
db $09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09
db $10,$0F,$0E,$0D,$0D,$0C,$0C,$0B,$0B,$0B,$0A,$0A,$0A,$0A,$0A,$0A
db $0A,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09
db $10,$0F,$0E,$0E,$0D,$0C,$0C,$0C,$0B,$0B,$0B,$0B,$0A,$0A,$0A,$0A
db $0A,$0A,$0A,$0A,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09,$09
db $10,$0F,$0F,$0E,$0D,$0D,$0C,$0C,$0C,$0B,$0B,$0B,$0B,$0B,$0A,$0A
db $0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$09,$09,$09,$09,$09,$09,$09,$09
db $10,$0F,$0F,$0E,$0E,$0D,$0D,$0C,$0C,$0C,$0B,$0B,$0B,$0B,$0B,$0A
db $0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$09,$09,$09,$09,$09
db $10,$0F,$0F,$0E,$0E,$0D,$0D,$0D,$0C,$0C,$0C,$0B,$0B,$0B,$0B,$0B
db $0B,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$09,$09
db $10,$0F,$0F,$0F,$0E,$0E,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0B,$0B,$0B
db $0B,$0B,$0B,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A
db $10,$10,$0F,$0F,$0E,$0E,$0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0B,$0B
db $0B,$0B,$0B,$0B,$0B,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A
db $10,$10,$0F,$0F,$0E,$0E,$0E,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C,$0B
db $0B,$0B,$0B,$0B,$0B,$0B,$0B,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A,$0A
db $10,$10,$0F,$0F,$0E,$0E,$0E,$0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C
db $0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0A,$0A,$0A,$0A,$0A,$0A,$0A
db $10,$10,$0F,$0F,$0F,$0E,$0E,$0E,$0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C
db $0C,$0C,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0A,$0A,$0A,$0A,$0A
db $10,$10,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0D,$0D,$0D,$0D,$0C,$0C,$0C
db $0C,$0C,$0C,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0A,$0A,$0A
db $10,$10,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0D,$0D,$0D,$0D,$0D,$0C,$0C
db $0C,$0C,$0C,$0C,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0A,$0A
db $10,$10,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0D,$0D,$0D,$0D,$0C,$0C
db $0C,$0C,$0C,$0C,$0C,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
db $10,$10,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0D,$0D,$0D,$0D,$0D,$0C
db $0C,$0C,$0C,$0C,$0C,$0C,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
db $10,$10,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0D,$0D,$0D,$0D,$0D
db $0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0B,$0B,$0B,$0B,$0B,$0B,$0B,$0B
db $10,$10,$0F,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0D,$0D,$0D,$0D,$0D
db $0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0B,$0B,$0B,$0B,$0B,$0B,$0B
db $10,$10,$10,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0D,$0D,$0D,$0D
db $0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0B,$0B,$0B,$0B,$0B,$0B
db $10,$10,$10,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0D,$0D,$0D,$0D
db $0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0B,$0B,$0B,$0B,$0B
db $10,$10,$10,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0E,$0D,$0D,$0D
db $0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0B,$0B,$0B
db $10,$10,$10,$0F,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0D,$0D,$0D
db $0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0B,$0B
db $10,$10,$10,$0F,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0E,$0D,$0D
db $0D,$0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0B
db $10,$10,$10,$0F,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0E,$0D,$0D
db $0D,$0D,$0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
db $10,$10,$10,$0F,$0F,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0E,$0D
db $0D,$0D,$0D,$0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
db $10,$10,$10,$0F,$0F,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0E,$0D
db $0D,$0D,$0D,$0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
db $10,$10,$10,$0F,$0F,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0E,$0E
db $0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C,$0C
db $10,$10,$10,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0E
db $0E,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C,$0C
db $10,$10,$10,$10,$0F,$0F,$0F,$0F,$0F,$0F,$0E,$0E,$0E,$0E,$0E,$0E
db $0E,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0D,$0C,$0C,$0C,$0C,$0C,$0C
db $00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F
db $10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
db $01,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F
db $10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
db $02,$02,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F
db $10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
db $03,$03,$03,$04,$05,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F
db $10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
db $04,$04,$04,$05,$05,$06,$07,$08,$08,$09,$0A,$0B,$0C,$0D,$0E,$0F
db $10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
db $05,$05,$05,$05,$06,$07,$07,$08,$09,$0A,$0B,$0C,$0D,$0D,$0E,$0F
db $10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
db $06,$06,$06,$06,$07,$07,$08,$09,$0A,$0A,$0B,$0C,$0D,$0E,$0F,$10
db $11,$12,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F
db $07,$07,$07,$07,$08,$08,$09,$09,$0A,$0B,$0C,$0D,$0D,$0E,$0F,$10
db $11,$12,$13,$14,$15,$16,$17,$18,$19,$19,$1A,$1B,$1C,$1D,$1E,$1F
db $08,$08,$08,$08,$08,$09,$0A,$0A,$0B,$0C,$0C,$0D,$0E,$0F,$10,$11
db $11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20
db $09,$09,$09,$09,$09,$0A,$0A,$0B,$0C,$0C,$0D,$0E,$0F,$0F,$10,$11
db $12,$13,$14,$15,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20
db $0A,$0A,$0A,$0A,$0A,$0B,$0B,$0C,$0C,$0D,$0E,$0E,$0F,$10,$11,$12
db $12,$13,$14,$15,$16,$17,$18,$19,$1A,$1A,$1B,$1C,$1D,$1E,$1F,$20
db $0B,$0B,$0B,$0B,$0B,$0C,$0C,$0D,$0D,$0E,$0E,$0F,$10,$11,$11,$12
db $13,$14,$15,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$1F,$20
db $0C,$0C,$0C,$0C,$0C,$0D,$0D,$0D,$0E,$0F,$0F,$10,$10,$11,$12,$13
db $14,$14,$15,$16,$17,$18,$19,$19,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21
db $0D,$0D,$0D,$0D,$0D,$0D,$0E,$0E,$0F,$0F,$10,$11,$11,$12,$13,$13
db $14,$15,$16,$17,$17,$18,$19,$1A,$1B,$1C,$1D,$1D,$1E,$1F,$20,$21
db $0E,$0E,$0E,$0E,$0E,$0E,$0F,$0F,$10,$10,$11,$11,$12,$13,$13,$14
db $15,$16,$16,$17,$18,$19,$1A,$1A,$1B,$1C,$1D,$1E,$1F,$20,$21,$22
db $0F,$0F,$0F,$0F,$0F,$0F,$10,$10,$11,$11,$12,$12,$13,$13,$14,$15
db $15,$16,$17,$18,$19,$19,$1A,$1B,$1C,$1D,$1E,$1E,$1F,$20,$21,$22
db $10,$10,$10,$10,$10,$10,$11,$11,$11,$12,$12,$13,$14,$14,$15,$15
db $16,$17,$18,$18,$19,$1A,$1B,$1C,$1C,$1D,$1E,$1F,$20,$21,$22,$22
db $11,$11,$11,$11,$11,$11,$12,$12,$12,$13,$13,$14,$14,$15,$16,$16
db $17,$18,$18,$19,$1A,$1B,$1B,$1C,$1D,$1E,$1F,$1F,$20,$21,$22,$23
db $12,$12,$12,$12,$12,$12,$12,$13,$13,$14,$14,$15,$15,$16,$16,$17
db $18,$18,$19,$1A,$1A,$1B,$1C,$1D,$1E,$1E,$1F,$20,$21,$22,$22,$23
db $13,$13,$13,$13,$13,$13,$13,$14,$14,$15,$15,$15,$16,$17,$17,$18
db $18,$19,$1A,$1A,$1B,$1C,$1D,$1D,$1E,$1F,$20,$21,$21,$22,$23,$24
db $14,$14,$14,$14,$14,$14,$14,$15,$15,$15,$16,$16,$17,$17,$18,$19
db $19,$1A,$1A,$1B,$1C,$1D,$1D,$1E,$1F,$20,$20,$21,$22,$23,$24,$24
db $15,$15,$15,$15,$15,$15,$15,$16,$16,$16,$17,$17,$18,$18,$19,$19
db $1A,$1B,$1B,$1C,$1D,$1D,$1E,$1F,$1F,$20,$21,$22,$23,$23,$24,$25
db $16,$16,$16,$16,$16,$16,$16,$17,$17,$17,$18,$18,$19,$19,$1A,$1A
db $1B,$1B,$1C,$1D,$1D,$1E,$1F,$1F,$20,$21,$22,$22,$23,$24,$25,$26
db $17,$17,$17,$17,$17,$17,$17,$18,$18,$18,$19,$19,$19,$1A,$1A,$1B
db $1C,$1C,$1D,$1D,$1E,$1F,$1F,$20,$21,$21,$22,$23,$24,$25,$25,$26
db $18,$18,$18,$18,$18,$18,$18,$19,$19,$19,$1A,$1A,$1A,$1B,$1B,$1C
db $1C,$1D,$1E,$1E,$1F,$1F,$20,$21,$21,$22,$23,$24,$24,$25,$26,$27
db $19,$19,$19,$19,$19,$19,$19,$19,$1A,$1A,$1A,$1B,$1B,$1C,$1C,$1D
db $1D,$1E,$1E,$1F,$20,$20,$21,$21,$22,$23,$24,$24,$25,$26,$27,$27
db $1A,$1A,$1A,$1A,$1A,$1A,$1A,$1A,$1B,$1B,$1B,$1C,$1C,$1D,$1D,$1E
db $1E,$1F,$1F,$20,$20,$21,$22,$22,$23,$24,$24,$25,$26,$26,$27,$28
db $1B,$1B,$1B,$1B,$1B,$1B,$1B,$1B,$1C,$1C,$1C,$1D,$1D,$1D,$1E,$1E
db $1F,$1F,$20,$21,$21,$22,$22,$23,$24,$24,$25,$26,$26,$27,$28,$29
db $1C,$1C,$1C,$1C,$1C,$1C,$1C,$1C,$1D,$1D,$1D,$1E,$1E,$1E,$1F,$1F
db $20,$20,$21,$21,$22,$23,$23,$24,$24,$25,$26,$26,$27,$28,$29,$29
db $1D,$1D,$1D,$1D,$1D,$1D,$1D,$1D,$1E,$1E,$1E,$1F,$1F,$1F,$20,$20
db $21,$21,$22,$22,$23,$23,$24,$25,$25,$26,$26,$27,$28,$29,$29,$2A
db $1E,$1E,$1E,$1E,$1E,$1E,$1E,$1E,$1F,$1F,$1F,$1F,$20,$20,$21,$21
db $22,$22,$22,$23,$24,$24,$25,$25,$26,$27,$27,$28,$29,$29,$2A,$2B
db $1F,$1F,$1F,$1F,$1F,$1F,$1F,$1F,$20,$20,$20,$20,$21,$21,$22,$22
db $22,$23,$23,$24,$24,$25,$26,$26,$27,$27,$28,$29,$29,$2A,$2B,$2B


jr_001_68f8:
    ld bc, $c120
    ld hl, $0004

jr_001_68fe:
    add hl, bc
    ld a, [hl]
    ld hl, $c81b
    sub [hl]

jr_001_6904:
    jr nz, jr_001_690b

    ld d, $00
    jp Jump_001_69f6


Call_001_690b:
jr_001_690b:
    add a
    ld [unk_c823], a
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [unk_c821], a
    xor a
    ld [unk_c822], a
    ld a, [unk_c823]
    bit 7, a
    jr nz, jr_001_698e

    ld a, [unk_c821]
    sub $44
    ld [unk_c821], a
    ld a, [unk_c822]
    sbc $00
    ld [unk_c822], a
    ld [unk_c820], a
    ld a, [unk_c821]
    ld [fade_speed], a
    ld hl, unk_c803
    ld a, [fade_speed]
    add [hl]
    ld [fade_speed], a
    ld a, [unk_c820]
    adc $00
    ld [unk_c820], a
    bit 7, a
    jr z, jr_001_6955

    xor a
    sub [hl]
    jr jr_001_6971

jr_001_6955:
    ld a, [fade_speed]
    sub $60
    ld [fade_speed], a
    ld a, [unk_c820]
    sbc $00
    ld [unk_c820], a
    bit 7, a
    jr nz, jr_001_696e

    ld a, $60
    sub [hl]
    jr jr_001_6971

jr_001_696e:
    ld a, [unk_c821]

jr_001_6971:
    ld hl, unk_c823
    bit 7, a
    jr nz, jr_001_6984

    cp [hl]
    jp c, Jump_001_6980

    ld d, [hl]
    jp Jump_001_69f6


Jump_001_6980:
    ld d, a
    jp Jump_001_69f6


jr_001_6984:
    cp [hl]
    jp nc, Jump_001_698b

    ld d, [hl]
    jr jr_001_69f6

Jump_001_698b:
    ld d, a
    jr jr_001_69f6

jr_001_698e:
    ld a, [unk_c821]
    sub $6c
    ld [unk_c821], a
    ld a, [unk_c822]
    sbc $00
    ld [unk_c822], a
    ld [unk_c820], a
    ld a, [unk_c821]
    ld [fade_speed], a
    ld hl, unk_c803
    ld a, [fade_speed]
    add [hl]
    ld [fade_speed], a
    ld a, [unk_c820]
    adc $00
    ld [unk_c820], a
    bit 7, a
    jr z, jr_001_69c1

    xor a
    sub [hl]
    jr jr_001_69dd

jr_001_69c1:
    ld a, [fade_speed]
    sub $60
    ld [fade_speed], a
    ld a, [unk_c820]
    sbc $00
    ld [unk_c820], a
    bit 7, a
    jr nz, jr_001_69da

    ld a, $60
    sub [hl]
    jr jr_001_69dd

jr_001_69da:
    ld a, [unk_c821]

jr_001_69dd:
    ld hl, unk_c823
    bit 7, a
    jr nz, jr_001_69ee

    cp [hl]
    jp c, Jump_001_69eb

    ld d, [hl]
    jr jr_001_69f6

Jump_001_69eb:
    ld d, a
    jr jr_001_69f6

jr_001_69ee:
    cp [hl]
    jp nc, Jump_001_69f5

    ld d, [hl]
    jr jr_001_69f6

Jump_001_69f5:
    ld d, a

Jump_001_69f6:
jr_001_69f6:
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld hl, $c81c
    sub [hl]
    jr nz, jr_001_6a06

    ld e, $00
    jp Jump_001_6af1


jr_001_6a06:
    add a
    ld [unk_c823], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [unk_c821], a
    xor a
    ld [unk_c822], a
    ld a, [unk_c823]
    bit 7, a
    jr nz, jr_001_6a89

    ld a, [unk_c821]
    sub $64
    ld [unk_c821], a
    ld a, [unk_c822]
    sbc $00
    ld [unk_c822], a
    ld [unk_c820], a
    ld a, [unk_c821]
    ld [fade_speed], a
    ld hl, unk_c804
    ld a, [fade_speed]
    add [hl]
    ld [fade_speed], a
    ld a, [unk_c820]
    adc $00
    ld [unk_c820], a
    bit 7, a
    jr z, jr_001_6a50

    xor a
    sub [hl]
    jr jr_001_6a6c

jr_001_6a50:
    ld a, [fade_speed]
    sub $70
    ld [fade_speed], a
    ld a, [unk_c820]
    sbc $00
    ld [unk_c820], a
    bit 7, a
    jr nz, jr_001_6a69

    ld a, $70
    sub [hl]
    jr jr_001_6a6c

jr_001_6a69:
    ld a, [unk_c821]

jr_001_6a6c:
    ld hl, unk_c823
    bit 7, a
    jr nz, jr_001_6a7f

    cp [hl]
    jp c, Jump_001_6a7b

    ld e, [hl]
    jp Jump_001_6af1


Jump_001_6a7b:
    ld e, a
    jp Jump_001_6af1


jr_001_6a7f:
    cp [hl]
    jp nc, Jump_001_6a86

    ld e, [hl]
    jr Jump_001_6af1

Jump_001_6a86:
    ld e, a
    jr Jump_001_6af1

jr_001_6a89:
    ld a, [unk_c821]
    sub $64
    ld [unk_c821], a
    ld a, [unk_c822]
    sbc $00
    ld [unk_c822], a
    ld [unk_c820], a
    ld a, [unk_c821]
    ld [fade_speed], a
    ld hl, unk_c804
    ld a, [fade_speed]
    add [hl]
    ld [fade_speed], a
    ld a, [unk_c820]
    adc $00
    ld [unk_c820], a
    bit 7, a
    jr z, jr_001_6abc

    xor a
    sub [hl]
    jr jr_001_6ad8

jr_001_6abc:
    ld a, [fade_speed]
    sub $70
    ld [fade_speed], a
    ld a, [unk_c820]
    sbc $00
    ld [unk_c820], a
    bit 7, a
    jr nz, jr_001_6ad5

    ld a, $70
    sub [hl]
    jr jr_001_6ad8

jr_001_6ad5:
    ld a, [unk_c821]

jr_001_6ad8:
    ld hl, unk_c823
    bit 7, a
    jr nz, jr_001_6ae9

    cp [hl]
    jp c, Jump_001_6ae6

    ld e, [hl]
    jr Jump_001_6af1

Jump_001_6ae6:
    ld e, a
    jr Jump_001_6af1

jr_001_6ae9:
    cp [hl]
    jp nc, Jump_001_6af0

    ld e, [hl]
    jr Jump_001_6af1

Jump_001_6af0:
    ld e, a

Jump_001_6af1:
    ld a, $1c
    ld [unk_c82d], a
    ld bc, $c100

jr_001_6af9:
    ld hl, $0001
    add hl, bc
    ld a, [hl]
    and a
    jr z, jr_001_6b0f

    ld hl, $0004
    add hl, bc
    ld a, [hl]
    sub d
    ld [hl], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    sub e
    ld [hl], a

jr_001_6b0f:
    ld hl, $0020
    add hl, bc
    ld b, h
    ld c, l
    ld hl, unk_c82d
    dec [hl]
    jr nz, jr_001_6af9

    ld a, [unk_c803]
    add d
    ld [unk_c803], a
    ld a, [unk_c804]
    add e
    ld [unk_c804], a
    ld bc, $c120
    ld hl, $0004
    add hl, bc
    ld a, [hl]
    ld [$c81b], a
    ld hl, $0005
    add hl, bc
    ld a, [hl]
    ld [$c81c], a
    ret

Title_Init:
    ;draw the tiles
    ld de, _SCRN0
    ld hl, titleScreenTiles
    call Draw_EntireScreenTiles

    ;music
    ld a, MUSICID_title
    call Play_Mus

    ;fade in
    ld a, PALFADE_LTN
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    ;init lcdc
    ld a, LCDCF_ON | LCDCF_WIN9C00 | LCDCF_BLK01 | LCDCF_OBJON | LCDCF_BGON
    ldh [rLCDC], a

    .wait_for_fade:
    call Do_Fadeproc_and_MenuRoll
    ld a, c
    or a
    jr z, .wait_for_fade

    ;cursorIndex = 0
    xor a
    ld [cursorIndex], a

    call TitleRender_selection0

Title_Loop:
    call Do_MenuRoll
    ;this statement does nothing because a is INPUT_PRESS after Do_MenuRoll
    ldh [INPUT_PRESS], a

    ;if no input, jump straight to main title proc
    and a
    jr z, Title_Main
    ;else, reset the demo timer
    xor a
    ld [titleDemoTimer], a
    ld [titleDemoTimer+1], a

Title_Main:
    ;demoTimer++
    ld a, [titleDemoTimer]
    add 1
    ld [titleDemoTimer], a
    ld a, [titleDemoTimer+1]
    adc 0
    ld [titleDemoTimer+1], a

    ;hl <- titleDemoTimer
    ld a, [titleDemoTimer+1]
    ld h, a
    ld a, [titleDemoTimer]
    ld l, a

    def demoTime EQU $0708
    ;load $0708 into de
    ;this is basically a mask, $0708 is how much time is needed
    ld de, demoTime

    ;load and flip $07, turning it into $f8
    ld a, d
    cpl
    ;stash result
    ld d, a

    ;load and flip $08, turning it into $f7
    ld a, e
    cpl
    ;stash result
    ld e, a

    inc de

    ;add current timer and de
    add hl, de

    ;if bit 7 of the hi of the timer != 0, let player control
    bit 7, h
    jr nz, Title_Input
    ;else go to demo

    ;reset the timer
    xor a
    ld [titleDemoTimer], a
    ld [titleDemoTimer+1], a

    ;demoing = true
    ld a, 1
    ld [demoing], a

    ;start demo (?)
    ld a, $20
    call Init_Mus_Fade
    jr Title_Leave

Title_Input:
    ;load current (held) button input
    ldh a, [INPUT_PRESS]

    bit PADB_A, a
    jr nz, Title_Progress
    bit PADB_START, a
    jr nz, Title_Progress

    bit PADB_UP, a
    jr nz, Title_MoveUp

    bit PADB_DOWN, a
    jr nz, Title_MoveDown

    bit PADB_SELECT, a
    jr nz, Title_MoveToggle

    jr Title_Loop

Title_MoveUp:
    ;load cursorIndex
    ld a, [cursorIndex]

    ;if a == 0, jump to default process
    or a
    jr z, Title_Loop
    ;else, move up

    ;cursorIndex = 0
    xor a
    ld [cursorIndex], a

    ;save data
    push hl
    push af

    ;play sfx
    ld hl, SFX_Title_Cursor
    ld a, 1
    call Play_SFX

    ;load data
    pop af
    pop hl

    ;update sceen
    call TitleRender_selection0
    jr Title_Loop

Title_MoveDown:
    ;load cursorIndex
    ld a, [cursorIndex]

    ;if a == 1, jump to default process
    or a
    jp nz, Title_Loop
    ;else, move down

    ;cursorIndex++
    inc a
    ld [cursorIndex], a

    ;save data
    push hl
    push af

    ;sfx
    ld hl, SFX_Title_Cursor
    ld a, 1
    call Play_SFX

    ;load data
    pop af
    pop hl

    ;update sceen
    call TitleRender_selection1
    jp Title_Loop

Title_MoveToggle:
    ;load cursorIndex
    ld a, [cursorIndex]

    ;if a == 0, move it down
    or a
    jr z, Title_MoveDown
    ;else, move it up
    jr Title_MoveUp

Title_Progress:
    ;store
    push hl
    push af

    ;sfx
    ld hl, SFX_Title_Select
    ld a, 1
    call Play_SFX

    ;restore
    pop af
    pop hl

    ;mus fade
    ld a, $10
    call Init_Mus_Fade

    ;fade
    ld a, PALFADE_NTL
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    ;change the actual scene
    ;calls this func and loops until the fade is completed
    .wait:
    call Do_Fadeproc_and_MenuRoll
    ld a, c
    or a
    jr z, .wait ;if a == 0, break

Title_Leave:
    ld a, [cursorIndex]
    ld c, a
    ret

;rendered Start Game as highlighted (with cursor), and continue game as dark
TitleRender_selection0:
    ;cursor
    ld de, _SCRN0 + (13 * $20) + 5
    ld a, [title_cursor_TILES+2]
    call AddTileToQueue

    ;get start game tiles
    ld hl, start_game_TILES
    ;get width to c
    ld a, [hl+]
    inc hl
    inc de
    ld c, a

    .copy_startgametiles:
    ld a, [hl+]
    call AddTileToQueue
    inc de
    dec c
    jr nz, .copy_startgametiles

    ;add blank tile to other selection
    ld de, _SCRN0 + (14 * $20) + 5
    ld a, $ff ;blank tile
    call AddTileToQueue
    inc de

    ;get continue game (dark) tiles
    ld hl, continue_game_dark_TILES
    ;get width to c
    ld a, [hl+]
    inc hl
    ld c, a

    .copy_continuegametiles:
    ld a, [hl+]
    call AddTileToQueue
    inc de
    dec c
    jr nz, .copy_continuegametiles

    ret

;rendered Start Game as dark, and continue game as highlighted (with cursor)
TitleRender_selection1:
    ;add blank tile to other selection
    ld de, _SCRN0 + (13 * $20) + 5
    ld a, $ff
    call AddTileToQueue
    inc de

    ;get start game (dark) tiles
    ld hl, start_game_dark_TILES
    ;get width to c
    ld a, [hl+]
    inc hl
    ld c, a

    .copy_startgametiles:
    ld a, [hl+]
    call AddTileToQueue
    inc de
    dec c
    jr nz, .copy_startgametiles

    ;cursor
    ld de, _SCRN0 + (14 * $20) + 5
    ld a, [title_cursor_TILES+2]
    call AddTileToQueue
    inc de

    ;get continue game tiles
    ld hl, continue_game_TILES
    ;get width to c
    ld a, [hl+]
    inc hl
    ld c, a

    .copy_continuegametiles:
    ld a, [hl+]
    call AddTileToQueue
    inc de
    dec c
    jr nz, .copy_continuegametiles

    ret

Fill_SCRN0:
    ;wait for vblank
    ldh a, [rLY]
    cp 145
    jr nc, .exit
    nop
    jr Fill_SCRN0
    .exit:

    xor a
    ldh [rLCDC], a

    ld a, $ff
    ld hl, _SCRN0
    ld bc, _SCRN1-_SCRN0
    .fill:
    ld a, $ff
    ld [hl+], a
    dec bc
    ld a, b
    or c
    jr nz, .fill

    ret


Do_Fadeproc_and_MenuRoll:
    ;run fade with delay 8
    ld a, 8
    call Fade_Proc
    ;store return in c
    ld c, a

Do_MenuRoll:
    push bc
    call CheckPad
    pop bc

    ld a, [unk_c803]
    ld [unk_c805], a
    ld [unk_c807], a

    ld a, [unk_c804]
    ld [unk_c806], a
    ld [unk_c808], a

    ;set vblank toggle off
    ld hl, unk_ffa1
    set 0, [hl]

    ;wait for vblank interrupt
    halt

    ;play music while vblank toggle is off
    .while_off:
    call Music_Player
    ld hl, unk_ffa1
    bit 1, [hl]
    jr z, .while_off
    ;at this point, vblank toggle is on

    ;turn it off again
    res 1, [hl]


    ;;;oh shit this is a menu roll. hell yeah

    ;if menu_roll_lastinput == INPUT_HOLD, jump
    ld a, [menu_roll_lastinput]
    ld hl, INPUT_HOLD
    cp [hl]
    jr z, .check_for_menu_roll
    ;else, is new input
    ld a, [hl]
    ld [menu_roll_lastinput], a
    ;menu_roll_waittime = 0
    xor a
    ld [menu_roll_waittime], a
    jr .end

    .check_for_menu_roll:
    ;if menu_roll_waittime == 30, jump
    ld a, [menu_roll_waittime]
    cp 30
    jr z, .init_delay

    ;else, menu_roll_waittime++
    inc a
    ld [menu_roll_waittime], a
    jr .end

    .init_delay:
    ;if menu_roll_delay == 4, jump
    ld a, [menu_roll_delay]
    cp 4
    jr z, .perform_roll

    ;else, menu_roll_delay++
    inc a
    ld [menu_roll_delay], a
    jr .end

    .perform_roll:
    ;clear menu_roll_delay
    xor a
    ld [menu_roll_delay], a

    ;INPUT_PRESS <- INPUT_HOLD
    ldh a, [INPUT_HOLD]
    ldh [INPUT_PRESS], a

    .end:
    ;return INPUT_PRESS
    ldh a, [INPUT_PRESS]
    ret

titleScreenTiles:
    db 20, 18
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $00, $01, $02, $03, $04, $05, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $20, $21, $22, $23, $24, $25, $26, $27, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $4a, $4b, $40, $41, $42, $43, $44, $45, $46, $47, $48, $49, $ff, $ff, $f2, $f3, $ff
    db $ff, $60, $61, $62, $63, $64, $65, $66, $67, $68, $69, $6a, $6b, $6c, $6d, $6e, $6f, $70, $71, $ff
    db $ff, $80, $81, $82, $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $8c, $8d, $8e, $8f, $90, $91, $ff
    db $ff, $a0, $a1, $a2, $a3, $a4, $a5, $a6, $a7, $a8, $a9, $aa, $ab, $ac, $ad, $ae, $af, $b0, $b1, $ff
    db $ff, $c0, $c1, $c2, $c3, $c4, $c5, $c6, $c7, $c8, $c9, $ca, $cb, $cc, $cd, $ce, $cf, $d0, $d1, $ff
    db $ff, $e0, $e1, $e2, $e3, $e4, $e5, $e6, $e7, $e8, $e9, $ea, $eb, $ec, $ed, $ee, $ef, $f0, $f1, $ff
    db $ff, $ff, $08, $09, $0a, $0b, $0c, $0d, $0e, $0f, $10, $11, $12, $13, $14, $15, $16, $17, $18, $ff
    db $ff, $ff, $28, $29, $2a, $2b, $2c, $2d, $2e, $2f, $30, $31, $32, $33, $34, $35, $36, $37, $38, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $19, $1a, $1b, $1c, $1d, $1e, $1f, $39, $3a, $3b, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $92, $93, $94, $1d, $1e, $1f, $39, $3a, $3b, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $9c, $b2, $b3, $b4, $b5, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $76, $58, $7c, $58, $7a, $ff, $7f, $9a, $7f, $95, $5c, $79, $ff, $7f, $96, $7c, $7c, $78, $9a

start_game_TILES:
    db 10, 1
    db $4E, $4F, $50, $51, $52, $53, $54, $55, $56, $57

continue_game_TILES:
    db 9, 1
    db $72, $73, $74, $52, $53, $54, $55, $56, $57

start_game_dark_TILES:
    db 10, 1
    db $19, $1A, $1B, $1C, $1D, $1E, $1F, $39, $3A, $3B

continue_game_dark_TILES:
    db 9, 1
    db $92, $93, $94, $1D, $1E, $1F, $39, $3A, $3B

title_cursor_TILES:
    db 1, 1
    db $4D

title_tiles_pointers:
    dw titleScreenTiles
    dw start_game_TILES
    dw continue_game_TILES
    dw start_game_dark_TILES
    dw continue_game_dark_TILES
    dw title_cursor_TILES

PasswordEntry_Init:
    ;draw tiles to _SCRN0
    ld de, _SCRN0
    ld hl, passwordEntryScreenTiles
    call Draw_EntireScreenTiles

    ;init music
    ld a, 19
    call Play_Mus

    ;start fade
    ld a, PALFADE_LTN
    ld d, PALFADE_CHOOSE_ALL
    call Init_Pal_Fade

    ;init lcdc
    ld a, LCDCF_ON | LCDCF_WIN9C00 | LCDCF_BLK01 | LCDCF_OBJON | LCDCF_BGON
    ldh [rLCDC], a

    .wait_for_fade:
    call Do_Fadeproc_and_MenuRoll
    ld a, c
    or a
    jr z, .wait_for_fade

    ;setup vram
    call PasswordRender_allempty

    ;draw cursor
    call Password_DrawCursor

PasswordEntry_Loop:
    ;do roll
    call Do_MenuRoll

    ;this does nothing
    ldh a, [INPUT_PRESS]

    ;jump table
    bit PADB_A, a
    jr nz, PasswordEntry_PAD_A
    bit PADB_B, a
    jp nz, PasswordEntry_PAD_B
    bit PADB_START, a
    jr nz, PasswordEntry_PAD_START
    bit PADB_RIGHT, a
    jr nz, PasswordEntry_PAD_RIGHT
    bit PADB_LEFT, a
    jr nz, PasswordEntry_PAD_LEFT

    jr PasswordEntry_Loop

PasswordEntry_Exit:
    ;choice to c
    ld c, a

    ;init music fade
    ld a, $10
    call Init_Mus_Fade

    ;init fade
    ld a, PALFADE_NTL
    ld d, PALFADE_CHOOSE_ALL
    push bc
    call Init_Pal_Fade

    .wait_for_fade:
    call Do_Fadeproc_and_MenuRoll
    ld a, c
    or a
    jr z, .wait_for_fade

    ;restore c
    pop bc

    ;c back to a
    ld a, c

    ret

PasswordEntry_PAD_RIGHT:
    ;clear old cursor
    call Password_DrawBlankCursor

    ;if cursorIndex >= 17, wrap back to 0
    ld a, [cursorIndex]
    inc a
    cp 17
    jr nz, .skip_zeroed
    xor a
    .skip_zeroed:
    ld [cursorIndex], a

    ;store
    push hl
    push af

    ;play sfx
    ld hl, SFX_Title_Cursor
    ld a, 1
    call Play_SFX

    ;restore
    pop af
    pop hl

    ;draw new cursor
    call Password_DrawCursor

    ;bye bye
    jr PasswordEntry_Loop

PasswordEntry_PAD_LEFT:
    ;clear old cursor
    call Password_DrawBlankCursor

    ;if cursorIndex <= 0, wrap back to 16
    ld a, [cursorIndex]
    dec a
    cp -1
    jr nz, .jr_001_6f3b
    ld a, 16
    .jr_001_6f3b:
    ld [cursorIndex], a

    ;store
    push hl
    push af

    ;play sfx
    ld hl, SFX_Title_Cursor
    ld a, 1
    call Play_SFX

    ;restore
    pop af
    pop hl

    ;draw new cursor
    call Password_DrawCursor

    ;bye bye
    jr PasswordEntry_Loop

PasswordEntry_PAD_START:
    ;a |= 1
    or 1

    ;store
    push hl
    push af

    ;play sfx
    ld hl, SFX_Title_Select
    ld a, 1
    call Play_SFX

    ;restore
    pop af
    pop hl

    ;bye bye
    jr PasswordEntry_Exit

PasswordEntry_PAD_A:
    ;if cursorIndex == 16, delete last letter
    ld a, [cursorIndex]
    cp 16
    jr z, PasswordEntry_PAD_B
    ;else, add letter

    ;currentPassword[passwordLetter] = cursorIndex
    ld c, a
    ld hl, currentPassword
    ld a, [passwordLetter]
    ld d, 0
    ld e, a
    add hl, de
    ld [hl], c

    ;passwordLetter++
    inc a
    ld [passwordLetter], a

    ;if passwordLetter == 6, jump
    cp 6
    jp z, Password_StartPasswordCheck
    ;else

    ;store
    push hl
    push af

    ;play sfx
    ld hl, SFX_Title_Select
    ld a, 1
    call Play_SFX

    ;restore
    pop af
    pop hl

    call Password_RenderAddedLetter

    ;bye bye
    jp PasswordEntry_Loop

PasswordEntry_PAD_B:
    ;if passwordLetter > 0, skip
    ld a, [passwordLetter]
    or a
    jr nz, .valid
    ;else
    ;... effectively do nothing. LOL

    ;store
    push hl
    push af

    ;play sfx
    ld hl, SFX_Password_EnterLetter
    ld a, 1
    call Play_SFX

    ;restore
    pop af
    pop hl

    ;bye bye
    jp PasswordEntry_Loop

    .valid:
    ;passwordLetter--
    dec a
    ld [passwordLetter], a

    ;store
    push hl
    push af

    ;play sfx
    ld hl, SFX_Password_EnterLetter
    ld a, 1
    call Play_SFX

    ;restore
    pop af
    pop hl

    call Password_RenderRemovedLetter

    ;bye bye
    jp PasswordEntry_Loop

Password_RenderAddedLetter:
    ;set current to blank
    ;currentPassword[passwordLetter] = $ff
    ld c, $ff
    ld hl, currentPassword
    ld a, [passwordLetter]
    ld d, 0
    ld e, a
    add hl, de
    ld [hl], c

    ;get pointer from passwordLetter-1
    ld a, [passwordLetter]
    dec a
    rlca
    rlca
    ld c, a
    ld b, 0

    ;get pointer to hl
    ld hl, Password_BoxAnchors
    add hl, bc

    ;first anchor to de
    ld e, [hl]
    inc hl
    ld d, [hl]
    inc hl

    ;store
    push hl
    push de

    ;hl = passwordSpritePointers[cursorIndex+18]
    ld a, [cursorIndex]
    add 18
    rlca
    ld c, a
    ld hl, passwordSpritePointers
    add hl, bc

    ;de <- (hl)
    ld e, [hl]
    inc hl
    ld d, [hl]

    ;bc <- de
    push de
    pop bc
    ;bc += 2
    inc bc
    inc bc

    ;restore
    pop de
    pop hl

    ;top row of new
    ld a, [bc]
    inc bc
    call AddTileToQueue
    inc de
    ld a, [bc]
    inc bc
    call AddTileToQueue
    inc de

    ;top row of highlighted
    ld a, [passwordEntryTiles_tile17+2]
    call AddTileToQueue
    inc de
    ld a, [passwordEntryTiles_tile17+2+1]
    call AddTileToQueue

    ;de <- (hl)
    ld e, [hl]
    inc hl
    ld d, [hl]

    ;bottom row of new
    ld a, [bc]
    inc bc
    call AddTileToQueue
    inc de
    ld a, [bc]
    inc bc
    call AddTileToQueue
    inc de

    ;bottom row of highlighted
    ld a, [passwordEntryTiles_tile17+2+2]
    call AddTileToQueue
    inc de
    ld a, [passwordEntryTiles_tile17+2+3]
    call AddTileToQueue

    ret

Password_AddLastLetter:
    ;set current to blank
    ;currentPassword[passwordLetter] = $ff
    ld c, $ff
    ld hl, currentPassword
    ld a, [passwordLetter]
    ld d, 0
    ld e, a
    add hl, de
    ld [hl], c

    ;get pointer from passwordLetter-1
    ld a, [passwordLetter]
    dec a
    rlca
    rlca
    ld c, a
    ld b, 0

    ;get pointer to hl
    ld hl, Password_BoxAnchors
    add hl, bc

    ;first anchor to de
    ld e, [hl]
    inc hl
    ld d, [hl]
    inc hl

    ;store
    push hl
    push de

    ;hl = passwordSpritePointers[cursorIndex+18]
    ld a, [cursorIndex]
    add 18
    rlca
    ld c, a
    ld hl, passwordSpritePointers
    add hl, bc

    ;de <- (hl)
    ld e, [hl]
    inc hl
    ld d, [hl]

    ;bc <- de
    push de
    pop bc
    ;bc += 2
    inc bc
    inc bc

    ;restore
    pop de
    pop hl

    ;top row of new
    ld a, [bc]
    inc bc
    call AddTileToQueue
    inc de
    ld a, [bc]
    inc bc
    call AddTileToQueue
    inc de

    ;de <- (hl)
    ld e, [hl]
    inc hl
    ld d, [hl]

    ;bottom row of new
    ld a, [bc]
    inc bc
    call AddTileToQueue
    inc de
    ld a, [bc]
    inc bc
    call AddTileToQueue
    inc de

    ret


Password_RenderRemovedLetter:
    ;get pointer from passwordLetter
    ld a, [passwordLetter]
    rlca
    rlca
    ld c, a
    ld b, 0

    ;get pointer to hl
    ld hl, Password_BoxAnchors
    add hl, bc

    ;first anchor to de
    ld e, [hl]
    inc hl
    ld d, [hl]
    inc hl

    ;top row of first
    ld a, [passwordEntryTiles_tile17+2]
    inc bc
    call AddTileToQueue
    inc de
    ld a, [passwordEntryTiles_tile17+2+1]
    inc bc
    call AddTileToQueue
    inc de

    ;top row of rest
    ld a, [passwordEmpty+2]
    call AddTileToQueue
    inc de
    ld a, [passwordEmpty+2+1]
    call AddTileToQueue

    ;bottom row of first
    ld e, [hl]
    inc hl
    ld d, [hl]
    ld a, [passwordEntryTiles_tile17+2+2]
    inc bc
    call AddTileToQueue
    inc de
    ld a, [passwordEntryTiles_tile17+2+3]
    inc bc
    call AddTileToQueue
    inc de

    ;top row of rest
    ld a, [passwordEmpty+2+2]
    call AddTileToQueue
    inc de
    ld a, [passwordEmpty+2+3]
    call AddTileToQueue

    ret

PasswordRender_allempty:
    ;reset
    xor a
    ld [cursorIndex], a
    ld [passwordLetter], a

    ;a = $ff
    dec a
    ;length
    ld b, 7
    ld hl, currentPassword

    ;write $ff over each password letter
    .clear_password:
    ld [hl+], a
    dec b
    jr nz, .clear_password

    ;write the top row of passwordEmpty to all of the boxes
    ld hl, _SCRN0 + (7 * $20) + 6
    ld c, 5
    .draw_top_row_blank:
    ld a, [passwordEmpty+2]
    ld [hl+], a
    ld a, [passwordEmpty+2+1]
    ld [hl+], a
    dec c
    jr nz, .draw_top_row_blank

    ;write the bottom row of passwordEmpty to all of the boxes
    ld hl, _SCRN0 + (8 * $20) + 6
    ld c, 5
    .draw_bottom_row_blank:
    ld a, [passwordEmpty+2+2]
    ld [hl+], a
    ld a, [passwordEmpty+2+3]
    ld [hl+], a
    dec c
    jr nz, .draw_bottom_row_blank

    ;write the first blank box (the highlighted one)
    ld hl, _SCRN0 + (7 * $20) + 4
    ld a, [passwordEntryTiles_tile17+2]
    ld [hl+], a
    ld a, [passwordEntryTiles_tile17+2+1]
    ld [hl+], a
    ld hl, _SCRN0 + (8 * $20) + 4
    ld a, [passwordEntryTiles_tile17+2+2]
    ld [hl+], a
    ld a, [passwordEntryTiles_tile17+2+3]
    ld [hl+], a

    ret

Password_StartPasswordCheck:
    ;add last letter
    call Password_AddLastLetter
    ;do a process frame
    call Do_MenuRoll

    ;read the current password.
    ;returns 0 if valid
    ld hl, currentPassword
    call StartPasswordRead
    or a
    jr z, .use_password

    ;if not valid,

    ;erase cursor
    call Password_DrawBlankCursor

    ;clear all
    ld a, [cursorIndex]
    push af
    call PasswordRender_allempty
    pop af
    ld [cursorIndex], a

    ;draw cursor
    call Password_DrawCursor

    ;bye bye
    jp PasswordEntry_Loop

    .use_password:
    ld c, 6 ;letters
    ld de, _SCRN0 + (7 * $20) + 4
    ld hl, currentPassword

    .flash_loop:
    push bc

    ;get pointer from passwordLetter+1
    ld a, [hl+]
    inc a
    rlca
    push hl
    ld hl, passwordSpritePointers
    ld b, 0
    ld c, a
    add hl, bc

    ;hl <- (hl)
    ld c, [hl]
    inc hl
    ld b, [hl]
    push bc
    pop hl
    ;hl += 2
    inc hl
    inc hl

    ;top row of new
    ld a, [hl+]
    call AddTileToQueue
    inc de
    ld a, [hl+]
    call AddTileToQueue
    inc de

    ;increment a row of tiles
    push de
    push hl
    ld hl, $20 - 2
    add hl, de
    push hl
    pop de
    pop hl

    ;bottom row of new
    ld a, [hl+]
    call AddTileToQueue
    inc de
    ld a, [hl]
    call AddTileToQueue

    ;finish
    pop de
    pop hl
    pop bc

    dec c
    jr nz, .flash_loop

    xor a
    jp PasswordEntry_Exit

Password_BoxAnchors:
    ;top row, bottom row
    dw $98E4,$9904
    dw $98E6,$9906
    dw $98E8,$9908
    dw $98EA,$990A
    dw $98EC,$990C
    dw $98EE,$990E

Password_DrawCursor:
    ld a, [passwordCursor+2]
    jr Password_DrawBlankCursor.draw

Password_DrawBlankCursor:
    ld a, $ff

    .draw:
    push af
    ld de, _SCRN0 + (13 * $20) + 2
    ;make hl from cursorIndex
    ld a, [cursorIndex]
    ld h, 0
    ld l, a
    ;new position
    add hl, de
    push hl
    pop de
    pop af

    call AddTileToQueue

    ret

jr_001_719d:
    ld de, _SCRN0
    ld hl, passwordGetTiles
    call Draw_EntireScreenTiles

    ld hl, currentPassword
    call Call_001_728b
    ld c, $06
    ld hl, currentPassword
    ld de, $0408

jr_001_71b4:
    push bc
    ld a, [hl+]
    push hl
    ld hl, $76e3
    add a
    ld b, $00
    ld c, a
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld a, [hl]
    ld b, a
    push bc
    pop hl
    call Call_001_72ce
    inc d
    inc d
    pop hl
    pop bc
    dec c
    jr nz, jr_001_71b4


    ld a, PALFADE_LTN
    ld d, PALFADE_CHOOSE_BG
    call Init_Pal_Fade

    ld a, LCDCF_ON | LCDCF_BLK01 | LCDCF_OBJON | LCDCF_BGON
    ldh [rLCDC], a

jr_001_71da:
    call Do_Fadeproc_and_MenuRoll
    ld a, c
    or a
    jr z, jr_001_71da

jr_001_71e1:
    call Do_MenuRoll
    ldh a, [INPUT_PRESS]
    and PADF_START | PADF_A
    jr nz, jr_001_71ec

    jr jr_001_71e1

jr_001_71ec:
    ld a, PALFADE_NTL
    ld d, PALFADE_CHOOSE_BG
    call Init_Pal_Fade

jr_001_71f3:
    call Do_Fadeproc_and_MenuRoll
    ld a, c
    or a
    jr z, jr_001_71f3

    ret

;hl == currentPassword
StartPasswordRead:
    ;stash
    push bc
    push de
    push hl

    ;b <- sizeof(currentPassword)
    ld b, 6

    ;save passwordStore pointer to de
    ld de, passwordStore

    ;store the user's entry to passwordStore
    .LoadCheckPassword_SPCLST:
    ld a, [hl+]
    ld [de], a
    inc de
    dec b
    jr nz, .LoadCheckPassword_SPCLST

    ;reset hl, load SPCLST and get ready for another loop
    ld hl, passwordStore
    ld de, PASSWORD_SPCLST
    ;b <- sizeof(currentPassword)
    ld b, 6

    .CheckPassword_SPCLST:
    ;if SPCLST[b] != passwordStore[b] skip to JSSJSS
    ld a, [de]
    cp [hl]
    jr nz, .LoadCheckPassword_JSSJSS

    inc de
    inc hl
    dec b
    jr nz, .CheckPassword_SPCLST

    ;by this point, you must have input SPCLST
    ;go to Special Stage (Stage 9) with 50 lives
    ld a, 50
    ld [playerLives], a
    ld a, 8
    ld [currentStage], a
    xor a
    jr .end

    .LoadCheckPassword_JSSJSS:
    ;reset hl, load JSSJSS and get ready for another loop
    ld hl, passwordStore
    ld de, PASSWORD_JSSJSS
    ;b <- sizeof(currentPassword)
    ld b, 6

    .CheckPassword_JSSJSS:
    ;if JSSJSS[b] != passwordStore[b] skip to Valid Stage Checking
    ld a, [de]
    cp [hl]
    jr nz, .CheckPassword_ValidStage

    inc de
    inc hl
    dec b
    jr nz, .CheckPassword_JSSJSS

    ;by this point, you must have input JSSJSS
    ;go to Stage 1 with 50 lives
    ld a, 50
    ld [playerLives], a
    ld a, 0
    ld [currentStage], a
    xor a
    jr .end

    .CheckPassword_ValidStage:
    ;;this is where it checks for a proper password checksum
    ;;tools/passwordGenerator.py for it's python equivalent
    ;;TODO: notate this better. lol

    ;reset hl
    ld hl, passwordStore
    ld a, [hl+]
    add [hl]
    inc hl
    add [hl]
    inc hl
    add [hl]
    inc hl
    ld b, a
    swap a
    and $0f

    ;CHECK 1
    cp [hl]
    jr nz, .end_err

    inc hl
    ld a, b
    and $0f

    ;CHECK 2
    cp [hl]
    jr nz, .end_err

    ld hl, passwordStore
    ld a, [hl+]
    ld c, a
    xor [hl]
    inc hl

    ;CHECK 3 - keep stage# under 8 (special stage)
    cp 8
    jr nc, .end_err

    ;CHECK 4 - stage 1 doesn't have a password. why would it?
    cp 0
    jr z, .end_err

    ;set the current stage
    ld [currentStage], a

    ld a, c
    xor [hl]
    inc hl
    swap a
    ld b, a
    ld a, c
    xor [hl]
    or b

    ;CHECK 5
    cp 100
    jr nc, .end_err

    ;all checks have passed, load into whatever stage was picked
    ;give the player 5 lives as if it was a new game
    ld a, STARTING_LIVES
    ld [playerLives], a

    xor a

    .end:
    pop hl
    pop de
    pop bc
    ret

    .end_err:
    ld a, 1
    jr .end

Call_001_728b:
    push af
    push bc
    push de
    push hl
    call Call_000_24cd
    push hl
    push hl
    ld b, a
    and $0f
    ld [hl+], a
    ld d, a
    ld c, a
    ld a, [currentStage]
    xor c
    and $0f
    ld [hl+], a
    ld a, [playerLives]
    swap a
    and $0f
    xor d
    and $0f
    ld [hl+], a
    ld a, [playerLives]
    and $0f
    xor d
    and $0f
    ld [hl+], a
    pop hl
    xor a
    ld a, [hl+]
    add [hl]
    inc hl
    add [hl]
    inc hl
    add [hl]
    inc hl
    ld b, a
    swap a
    and $0f
    ld [hl+], a
    ld a, b
    and $0f
    ld [hl], a
    pop hl
    pop hl
    pop de
    pop bc
    pop af
    ret


Call_001_72ce:
    push af
    push bc
    push de
    push hl
    call Call_000_087e
    ld a, [hl+]
    ld [passwordStore], a
    ld a, [hl+]
    ld b, a

Jump_001_72db:
    ld a, [passwordStore]
    ld c, a

Jump_001_72df:
    ld a, [hl+]
    call AddTileToQueue
    inc de
    dec c
    jp nz, Jump_001_72df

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
    jp nz, Jump_001_72db

    pop hl
    pop de
    pop bc
    pop af
    ret


    push af
    push bc
    push de
    push hl
    call Call_000_0896
    ld a, [hl+]
    ld [passwordStore], a
    ld a, [hl+]
    ld b, a

Jump_001_730d:
    ld a, [passwordStore]
    ld c, a

Jump_001_7311:
    ld a, [hl+]
    call AddTileToQueue
    inc de
    dec c
    jp nz, Jump_001_7311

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
    jp nz, Jump_001_730d

    pop hl
    pop de
    pop bc
    pop af
    ret

    charmap "B", 0
    charmap "C", 1
    charmap "D", 2
    charmap "F", 3
    charmap "G", 4
    charmap "H", 5
    charmap "J", 6
    charmap "K", 7
    charmap "L", 8
    charmap "M", 9
    charmap "N", $A
    charmap "P", $B
    charmap "Q", $C
    charmap "R", $D
    charmap "S", $E
    charmap "T", $F

;BCDFGHJKLMNPQRST
PASSWORD_SPCLST:
    db "SPCLST"

PASSWORD_JSSJSS:
    db "JSSJSS"

passwordEntryScreenTiles:
    db 20, 18
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ad, $ae, $af, $b0, $b1, $b2
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $cc, $cd, $ce, $cf, $d0, $d1, $d2
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $e5, $e6, $e7, $e8, $e9, $ea
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $e0, $e1, $e2, $e3, $e4, $ff
    db $ff, $ff, $ff, $ff, $ff, $a7, $a0, $a1, $a2, $a2, $a3, $a4, $a5, $a6, $a7, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $c7, $c0, $c1, $c2, $c2, $c3, $c4, $c5, $c6, $c7, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $a8, $a9, $a8, $a9, $a8, $a9, $a8, $a9, $a8, $a9, $a8, $a9, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $c8, $c9, $c8, $c9, $c8, $c9, $c8, $c9, $c8, $c9, $c8, $c9, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $81, $82, $83, $85, $86, $87, $89, $8a, $8b, $8c, $8d, $8f, $90, $91, $92, $93, $9a, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $eb, $ec, $ed, $ee, $ef, $f0, $f1, $f2, $f3, $f4, $f5, $f6, $f7, $f8, $f9, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff

passwordEntryTiles_tile1:
    db 2, 2
    db $02, $03
    db $22, $23

passwordEntryTiles_tile2:
    db 2, 2
    db $06, $07
    db $26, $27

passwordEntryTiles_tile3:
    db 2, 2
    db $0a, $0b
    db $2a, $2b

passwordEntryTiles_tile4:
    db 2, 2
    db $0e, $0f
    db $2e, $2f

passwordEntryTiles_tile5:
    db 2, 2
    db $12, $13
    db $32, $33

passwordEntryTiles_tile6:
    db 2, 2
    db $16, $17
    db $36, $37

passwordEntryTiles_tile7:
    db 2, 2
    db $1a, $1b
    db $3a, $3b

passwordEntryTiles_tile8:
    db 2, 2
    db $1e, $1f
    db $3e, $3f

passwordEntryTiles_tile9:
    db 2, 2
    db $42, $43
    db $62, $63

passwordEntryTiles_tile10:
    db 2, 2
    db $46, $47
    db $66, $67

passwordEntryTiles_tile11:
    db 2, 2
    db $4a, $4b
    db $6a, $6b

passwordEntryTiles_tile12:
    db 2, 2
    db $4e, $4f
    db $6e, $6f

passwordEntryTiles_tile13:
    db 2, 2
    db $52, $53
    db $72, $73

passwordEntryTiles_tile14:
    db 2, 2
    db $56, $57
    db $76, $77

passwordEntryTiles_tile15:
    db 2, 2
    db $5a, $5b
    db $7a, $7b

passwordEntryTiles_tile16:
    db 2, 2
    db $5e, $5f
    db $7e, $7f

passwordEntryTiles_tile17:
    db 2, 2
    db $aa, $ab
    db $ca, $cb

passwordB:
    db 2, 2
    db $00, $01
    db $20, $21

passwordC:
    db 2, 2
    db $04, $05
    db $24, $25

passwordD:
    db 2, 2
    db $08, $09
    db $28, $29

passwordF:
    db 2, 2
    db $0c, $0d
    db $2c, $2d

passwordG:
    db 2, 2
    db $10, $11
    db $30, $31

passwordH:
    db 2, 2
    db $14, $15
    db $34, $35

passwordJ:
    db 2, 2
    db $18, $19
    db $38, $39

passwordK:
    db 2, 2
    db $1c, $1d
    db $3c, $3d

passwordL:
    db 2, 2
    db $40, $41
    db $60, $61

passwordM:
    db 2, 2
    db $44, $45
    db $64, $65

passwordN:
    db 2, 2
    db $48, $49
    db $68, $69

passwordP:
    db 2, 2
    db $4c, $4d
    db $6c, $6d

passwordQ:
    db 2, 2
    db $50, $51
    db $70, $71

passwordR:
    db 2, 2
    db $54, $55
    db $74, $75

passwordS:
    db 2, 2
    db $58, $59
    db $78, $79

passwordT:
    db 2, 2
    db $5c, $5d
    db $7c, $7d

passwordEmpty:
    db 2, 2
    db $a8, $a9
    db $c8, $c9

passwordCursor:
    db 1, 1
    db $ac

passwordGetTiles:
    db 20, 18
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $a7, $a0, $a1, $a2, $a2, $a3, $a4, $a5, $a6, $a7, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $c7, $c0, $c1, $c2, $c2, $c3, $c4, $c5, $c6, $c7, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $aa, $ab, $aa, $ab, $aa, $ab, $aa, $ab, $aa, $ab, $aa, $ab, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ca, $cb, $ca, $cb, $ca, $cb, $ca, $cb, $ca, $cb, $ca, $cb, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $eb, $ec, $ed, $ee, $ef, $f2, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff

passwordSpritePointers:
    dw passwordEntryScreenTiles
    dw passwordEntryTiles_tile1
    dw passwordEntryTiles_tile2
    dw passwordEntryTiles_tile3
    dw passwordEntryTiles_tile4
    dw passwordEntryTiles_tile5
    dw passwordEntryTiles_tile6
    dw passwordEntryTiles_tile7
    dw passwordEntryTiles_tile8
    dw passwordEntryTiles_tile9
    dw passwordEntryTiles_tile10
    dw passwordEntryTiles_tile11
    dw passwordEntryTiles_tile12
    dw passwordEntryTiles_tile13
    dw passwordEntryTiles_tile14
    dw passwordEntryTiles_tile15
    dw passwordEntryTiles_tile16
    dw passwordEntryTiles_tile17
    dw passwordB
    dw passwordC
    dw passwordD
    dw passwordF
    dw passwordG
    dw passwordH
    dw passwordJ
    dw passwordK
    dw passwordL
    dw passwordM
    dw passwordN
    dw passwordP
    dw passwordQ
    dw passwordR
    dw passwordS
    dw passwordT
    dw passwordEmpty
    dw passwordCursor
    dw passwordGetTiles
