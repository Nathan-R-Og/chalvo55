.segment1
music_cmd_tempo $DB
music_cmd_p1sweep $00
music_cmd_p1lenduty $02, $00
music_cmd_fade $00, $05, $00
music_cmd_p1envvol $0B, $00, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $01, $01

music_cmd_wait $0C, $07
.segment1_loop:
music_cmd_play $16, $30, $1E
music_cmd_play $11, $18, $FF
music_cmd_play $11, $0C, $07
music_cmd_play $16, $18, $0F
music_cmd_play $16, $18, $0F
music_cmd_play $16, $0C, $07
music_cmd_play $11, $30, $1E
music_cmd_play $17, $30, $1E
music_cmd_play $11, $18, $FF
music_cmd_play $11, $0C, $07
music_cmd_play $17, $18, $0F
music_cmd_play $17, $18, $0F
music_cmd_play $16, $0C, $07
music_cmd_play $13, $30, $1E
music_cmd_play $18, $30, $1E
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $07
music_cmd_play $18, $18, $0F
music_cmd_play $18, $18, $0F
music_cmd_play $18, $0C, $07
music_cmd_play $13, $30, $1E
music_cmd_play $18, $30, $1E
music_cmd_play $12, $18, $FF
music_cmd_play $12, $0C, $07
music_cmd_play $18, $18, $0F
music_cmd_play $18, $18, $0F
music_cmd_play $18, $0C, $07
music_cmd_play $11, $30, $1E
music_cmd_play $16, $30, $1E
music_cmd_play $11, $18, $FF
music_cmd_play $11, $0C, $07
music_cmd_play $16, $18, $0F
music_cmd_play $16, $18, $0F
music_cmd_play $16, $0C, $07
music_cmd_play $11, $30, $1E
music_cmd_play $17, $30, $1E
music_cmd_play $11, $18, $FF
music_cmd_play $11, $0C, $07
music_cmd_play $17, $18, $0F
music_cmd_play $17, $18, $0F
music_cmd_play $16, $0C, $07
music_cmd_play $13, $30, $1E
music_cmd_play $18, $30, $1E
music_cmd_play $12, $18, $FF
music_cmd_play $12, $0C, $07
music_cmd_play $18, $18, $0F
music_cmd_play $18, $18, $0F
music_cmd_play $18, $0C, $07
music_cmd_play $11, $30, $1E
music_cmd_play $16, $18, $0F
music_cmd_play $16, $18, $0F
music_cmd_play $14, $0C, $07
music_cmd_play $15, $18, $0F
music_cmd_play $16, $18, $0F
music_cmd_play $16, $18, $FF
music_cmd_play $16, $0C, $07
music_cmd_play $18, $18, $0F
music_cmd_play $1A, $18, $0F
music_cmd_play $1B, $30, $1E
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $07
music_cmd_play $11, $18, $0F
music_cmd_play $11, $0C, $07
music_cmd_play $13, $18, $0F
music_cmd_play $14, $18, $0F
music_cmd_play $15, $18, $0F
music_cmd_play $1A, $30, $1E
music_cmd_play $14, $18, $FF
music_cmd_play $14, $0C, $07
music_cmd_play $13, $18, $0F
music_cmd_play $13, $0C, $07
music_cmd_play $14, $18, $0F
music_cmd_play $16, $18, $0F
music_cmd_play $17, $18, $0F
music_cmd_play $18, $30, $1E
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $07
music_cmd_play $11, $18, $0F
music_cmd_play $11, $0C, $07
music_cmd_play $13, $18, $0F
music_cmd_play $14, $18, $0F
music_cmd_play $15, $18, $0F
music_cmd_play $16, $30, $1E
music_cmd_play $11, $18, $FF
music_cmd_play $11, $0C, $07
music_cmd_play $16, $18, $0F
music_cmd_play $16, $0C, $07
music_cmd_play $18, $18, $0F
music_cmd_play $19, $18, $0F
music_cmd_play $1A, $18, $0F
music_cmd_play $1B, $30, $1E
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $07
music_cmd_play $11, $18, $0F
music_cmd_play $11, $0C, $07
music_cmd_play $13, $18, $0F
music_cmd_play $14, $18, $0F
music_cmd_play $15, $18, $0F
music_cmd_play $1A, $30, $1E
music_cmd_play $14, $18, $FF
music_cmd_play $14, $0C, $07
music_cmd_play $13, $18, $0F
music_cmd_play $13, $0C, $07
music_cmd_play $14, $18, $0F
music_cmd_play $16, $18, $0F
music_cmd_play $17, $18, $0F
music_cmd_play $18, $30, $1E
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $07
music_cmd_play $11, $18, $0F
music_cmd_play $11, $0C, $07
music_cmd_play $13, $18, $0F
music_cmd_play $14, $18, $0F
music_cmd_play $15, $18, $0F
music_cmd_play $16, $18, $0F
music_cmd_play $16, $18, $0F
music_cmd_play $14, $0C, $07
music_cmd_play $15, $18, $0F
music_cmd_play $16, $18, $FF
music_cmd_play $16, $0C, $07
music_cmd_play $1D, $30, $0C
music_cmd_play $11, $18, $0F
music_cmd_jumpto .segment1_loop
music_cmd_end
.segment2:
music_cmd_p1lenduty $01, $00
music_cmd_p1envvol $07, $00, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $02, $02

music_cmd_wait $0C, $0C
.segment2_loop:

music_cmd_fade $0F, $04, $00

music_cmd_play $3A, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3A, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3A, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $3B, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $3B, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3B, $18, $09
music_cmd_play $3B, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3B, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $3C, $18, $09
music_cmd_play $33, $18, $09
music_cmd_play $3C, $18, $09
music_cmd_play $33, $0C, $04
music_cmd_play $3C, $18, $09
music_cmd_play $3C, $18, $09
music_cmd_play $33, $0C, $04
music_cmd_play $3C, $18, $09
music_cmd_play $33, $18, $09
music_cmd_play $3C, $18, $09
music_cmd_play $33, $18, $09
music_cmd_play $3C, $18, $09
music_cmd_play $33, $0C, $04
music_cmd_play $3C, $18, $09
music_cmd_play $3C, $18, $09
music_cmd_play $33, $0C, $04
music_cmd_play $3C, $18, $09
music_cmd_play $33, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3A, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3A, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $3B, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $3B, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3B, $18, $09
music_cmd_play $3B, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3B, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $3C, $18, $09
music_cmd_play $33, $18, $09
music_cmd_play $3C, $18, $09
music_cmd_play $33, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $39, $18, $09
music_cmd_play $33, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $33, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $38, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $3A, $0C, $04
music_cmd_wait $60, $24
music_cmd_play $3A, $18, $09
music_cmd_play $33, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $33, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $39, $18, $09
music_cmd_play $33, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $33, $18, $09
music_cmd_play $39, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $39, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $38, $18, $09
music_cmd_play $38, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $38, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $37, $18, $09
music_cmd_play $30, $18, $09
music_cmd_play $37, $18, $09
music_cmd_play $30, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $39, $18, $09
music_cmd_play $30, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $30, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3A, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3A, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $33, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $33, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $39, $18, $09
music_cmd_play $33, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $33, $18, $09
music_cmd_play $39, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $39, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3A, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $32, $0C, $04
music_cmd_play $3A, $18, $09
music_cmd_play $32, $18, $09
music_cmd_play $37, $18, $09
music_cmd_play $30, $18, $09
music_cmd_play $37, $18, $09
music_cmd_play $30, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $39, $18, $09
music_cmd_play $30, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $30, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $3A, $18, $09
music_cmd_play $38, $0C, $04
music_cmd_play $39, $18, $09
music_cmd_play $3A, $18, $FF
music_cmd_play $3A, $0C, $04

music_cmd_fade $00, $06, $00

music_cmd_play $31, $30, $FF
music_cmd_play $31, $18, $06
music_cmd_jumpto .segment2_loop
music_cmd_end
.segment3:
music_cmd_unk $02, $00
music_cmd_unk2 $1A
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $04, $04

music_cmd_wait $0C, $0C
.segment3_loop:
music_cmd_wsetwave Wavetable_10

music_cmd_wunk $20

music_cmd_attack $01, $19
music_cmd_play $3E, $30, $2A
music_cmd_play $35, $30, $2A
music_cmd_play $3A, $0C, $0A
music_cmd_play $3C, $18, $15
music_cmd_play $3E, $18, $15
music_cmd_play $3F, $18, $15
music_cmd_play $41, $0C, $0A
music_cmd_play $44, $30, $2A
music_cmd_play $43, $30, $2A
music_cmd_play $3D, $30, $2A
music_cmd_play $3E, $30, $2A
music_cmd_play $41, $30, $2A
music_cmd_play $3F, $30, $2A
music_cmd_play $41, $0C, $0A
music_cmd_play $3F, $18, $15
music_cmd_play $3E, $18, $15
music_cmd_play $3F, $18, $15
music_cmd_play $37, $0C, $0A
music_cmd_play $3E, $30, $2A
music_cmd_play $3F, $30, $2A
music_cmd_play $3A, $30, $2A
music_cmd_play $3C, $30, $2A
music_cmd_play $3E, $30, $2A
music_cmd_play $35, $30, $2A
music_cmd_play $3A, $0C, $0A
music_cmd_play $3C, $18, $15
music_cmd_play $3E, $18, $15
music_cmd_play $3F, $18, $15
music_cmd_play $41, $0C, $0A
music_cmd_play $44, $30, $2A
music_cmd_play $43, $30, $2A
music_cmd_play $3D, $30, $2A
music_cmd_play $3E, $30, $2A
music_cmd_play $41, $0C, $0A
music_cmd_play $3F, $18, $15
music_cmd_play $3E, $18, $15
music_cmd_play $3F, $18, $15
music_cmd_play $37, $0C, $0A
music_cmd_play $3A, $30, $2A
music_cmd_play $39, $30, $2A
music_cmd_play $3A, $18, $15
music_cmd_play $3A, $18, $15
music_cmd_play $38, $0C, $0A
music_cmd_play $39, $18, $15
music_cmd_play $3A, $18, $FF
music_cmd_play $3A, $0C, $0A
music_cmd_play $3A, $18, $15
music_cmd_play $3F, $18, $15
music_cmd_play $41, $18, $15
music_cmd_play $43, $18, $15
music_cmd_play $42, $0C, $0A
music_cmd_play $43, $18, $15
music_cmd_play $46, $18, $15
music_cmd_play $45, $18, $15
music_cmd_play $43, $18, $15
music_cmd_play $3F, $18, $15
music_cmd_play $40, $18, $FF
music_cmd_play $40, $0C, $0A
music_cmd_play $41, $18, $15
music_cmd_play $40, $0C, $0A
music_cmd_play $41, $18, $15
music_cmd_play $44, $18, $15
music_cmd_play $43, $60, $FF
music_cmd_play $43, $0C, $0A
music_cmd_play $3F, $18, $15
music_cmd_play $3E, $0C, $0A
music_cmd_play $3F, $18, $15
music_cmd_play $46, $18, $15
music_cmd_play $45, $18, $15
music_cmd_play $43, $18, $15
music_cmd_play $3A, $18, $15
music_cmd_play $3C, $18, $FF
music_cmd_play $3C, $0C, $0A
music_cmd_play $3E, $30, $2A
music_cmd_play $3F, $18, $15
music_cmd_play $41, $30, $2A
music_cmd_play $3A, $18, $15
music_cmd_play $3F, $18, $15
music_cmd_play $41, $18, $15
music_cmd_play $43, $18, $15
music_cmd_play $42, $0C, $0A
music_cmd_play $43, $18, $15
music_cmd_play $4A, $18, $15
music_cmd_play $48, $60, $FF
music_cmd_play $48, $0C, $0A
music_cmd_play $41, $18, $15
music_cmd_play $3E, $0C, $0A
music_cmd_play $41, $18, $15
music_cmd_play $48, $18, $15
music_cmd_play $46, $30, $FF
music_cmd_play $46, $0C, $0A
music_cmd_play $3C, $18, $15
music_cmd_play $3E, $18, $15
music_cmd_play $41, $18, $15
music_cmd_play $3F, $0C, $0A
music_cmd_play $3E, $18, $15
music_cmd_play $3F, $18, $15
music_cmd_play $37, $0C, $0A
music_cmd_play $3E, $30, $2A
music_cmd_play $3C, $30, $2A
music_cmd_play $3A, $60, $FF
music_cmd_play $3A, $18, $15
music_cmd_wsetwave Wavetable_5

music_cmd_wunk $40

music_cmd_attack $01, $04
music_cmd_play $2D, $30, $FF
music_cmd_play $2D, $18, $06
music_cmd_jumpto .segment3_loop
music_cmd_end
.segment4:
music_cmd_p1envvol $0B, $00, $00
music_cmd_nunk $DF
music_cmd_fade $00, $01, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $08, $08

music_cmd_wait $0C, $0C
.segment4_loop:
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $12
music_cmd_play $30, $0C, $09
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $12
music_cmd_wait $0C, $09
music_cmd_wait $18, $12
music_cmd_play $1F, $18, $12
music_cmd_play $1F, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $03
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $12
music_cmd_play $30, $0C, $09
music_cmd_play $30, $18, $12
music_cmd_play $30, $18, $12
music_cmd_wait $0C, $09
music_cmd_wait $30, $24
music_cmd_play $1F, $18, $12
music_cmd_jumpto .segment4_loop
music_cmd_end

