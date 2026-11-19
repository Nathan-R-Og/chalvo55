.segment1
music_cmd_tempo $DC
music_cmd_p1sweep $00
music_cmd_p1lenduty $02, $00
music_cmd_fade $00, $06, $00
music_cmd_p1envvol $0B, $00, $00

music_cmd_attack $01, $02

music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $01, $01

music_cmd_wait $18, $18
music_cmd_wait $30, $30
.segment1_loop:
music_cmd_play $15, $30, $1E
music_cmd_play $1C, $18, $FF
music_cmd_play $1C, $0C, $07
music_cmd_play $15, $0C, $FF
music_cmd_play $15, $18, $FF
music_cmd_play $15, $0C, $07
music_cmd_play $15, $0C, $07
music_cmd_play $1C, $30, $1E
music_cmd_play $15, $30, $1E
music_cmd_play $1E, $18, $FF
music_cmd_play $1E, $0C, $07
music_cmd_play $15, $0C, $FF
music_cmd_play $15, $18, $FF
music_cmd_play $15, $0C, $07
music_cmd_play $15, $0C, $07
music_cmd_play $1E, $30, $1E
music_cmd_play $15, $30, $1E
music_cmd_play $1C, $18, $FF
music_cmd_play $1C, $0C, $07
music_cmd_play $15, $0C, $FF
music_cmd_play $15, $18, $FF
music_cmd_play $15, $0C, $07
music_cmd_play $15, $0C, $07
music_cmd_play $1C, $30, $1E
music_cmd_play $15, $30, $1E
music_cmd_play $1E, $18, $FF
music_cmd_play $1E, $0C, $07
music_cmd_play $15, $0C, $FF
music_cmd_play $15, $18, $FF
music_cmd_play $15, $0C, $07
music_cmd_play $15, $0C, $07
music_cmd_play $1E, $30, $1E
music_cmd_play $15, $30, $1E
music_cmd_play $1C, $18, $FF
music_cmd_play $1C, $0C, $07
music_cmd_play $15, $0C, $FF
music_cmd_play $15, $18, $FF
music_cmd_play $15, $0C, $07
music_cmd_play $15, $0C, $07
music_cmd_play $1C, $30, $1E
music_cmd_play $15, $30, $1E
music_cmd_play $1E, $18, $FF
music_cmd_play $1E, $0C, $07
music_cmd_play $15, $0C, $FF
music_cmd_play $15, $18, $FF
music_cmd_play $15, $0C, $07
music_cmd_play $15, $0C, $07
music_cmd_play $1E, $30, $1E
music_cmd_play $15, $30, $1E
music_cmd_play $1C, $18, $FF
music_cmd_play $1C, $0C, $07
music_cmd_play $15, $0C, $FF
music_cmd_play $15, $18, $FF
music_cmd_play $15, $0C, $07
music_cmd_play $15, $0C, $07
music_cmd_play $1C, $30, $1E
music_cmd_play $15, $30, $1E
music_cmd_play $1E, $18, $FF
music_cmd_play $1E, $0C, $07
music_cmd_play $15, $0C, $FF
music_cmd_play $15, $18, $FF
music_cmd_play $15, $0C, $07
music_cmd_play $15, $0C, $07
music_cmd_play $1E, $30, $1E
music_cmd_play $11, $30, $1E
music_cmd_play $18, $18, $FF
music_cmd_play $18, $0C, $07
music_cmd_play $11, $0C, $FF
music_cmd_play $11, $18, $FF
music_cmd_play $11, $0C, $07
music_cmd_play $11, $0C, $07
music_cmd_play $18, $30, $1E
music_cmd_play $13, $30, $1E
music_cmd_play $1A, $18, $FF
music_cmd_play $1A, $0C, $07
music_cmd_play $13, $0C, $FF
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $07
music_cmd_play $13, $0C, $07
music_cmd_play $1A, $30, $1E
music_cmd_play $15, $30, $1E
music_cmd_play $1C, $18, $FF
music_cmd_play $1C, $0C, $07
music_cmd_play $15, $0C, $FF
music_cmd_play $15, $18, $FF
music_cmd_play $15, $0C, $07
music_cmd_play $15, $0C, $07
music_cmd_play $1C, $30, $1E
music_cmd_play $12, $30, $1E
music_cmd_play $18, $18, $FF
music_cmd_play $18, $0C, $07
music_cmd_play $12, $0C, $FF
music_cmd_play $12, $18, $FF
music_cmd_play $12, $0C, $07
music_cmd_play $12, $0C, $07
music_cmd_play $18, $30, $1E
music_cmd_play $11, $30, $1E
music_cmd_play $18, $18, $FF
music_cmd_play $18, $0C, $07
music_cmd_play $11, $0C, $FF
music_cmd_play $11, $18, $FF
music_cmd_play $11, $0C, $07
music_cmd_play $11, $0C, $07
music_cmd_play $18, $30, $1E
music_cmd_play $13, $30, $1E
music_cmd_play $1A, $18, $FF
music_cmd_play $1A, $0C, $07
music_cmd_play $13, $0C, $FF
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $07
music_cmd_play $13, $0C, $07
music_cmd_play $1A, $30, $1E
music_cmd_play $10, $30, $1E
music_cmd_play $1C, $18, $FF
music_cmd_play $1C, $0C, $07
music_cmd_play $10, $0C, $FF
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $07
music_cmd_play $10, $0C, $07
music_cmd_play $1C, $30, $1E
music_cmd_play $10, $60, $60
music_cmd_wait $30, $30
music_cmd_play $17, $30, $2A
music_cmd_jumpto .segment1_loop
music_cmd_end
.segment2:
music_cmd_p1lenduty $03, $00
music_cmd_fade $00, $01, $00
music_cmd_p1envvol $09, $00, $00

music_cmd_attack $02, $06

music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $02, $02

music_cmd_wait $18, $18
music_cmd_wait $30, $30
.segment2_loop:
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $29, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $29, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $29, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $29, $18, $0C
music_cmd_play $2F, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $2F, $0C, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $2F, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $2F, $18, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $2F, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $2A, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $2A, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $2A, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $2A, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $29, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $29, $18, $0C
music_cmd_play $30, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $29, $0C, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $29, $18, $0C
music_cmd_play $2F, $18, $0C
music_cmd_play $29, $18, $0C
music_cmd_play $2F, $0C, $0C
music_cmd_play $29, $18, $0C
music_cmd_play $2F, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $2F, $18, $0C
music_cmd_play $29, $0C, $0C
music_cmd_play $2F, $18, $0C
music_cmd_play $29, $18, $0C
music_cmd_play $32, $18, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $28, $18, $0C
music_cmd_play $32, $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $32, $18, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $32, $18, $0C
music_cmd_play $28, $60, $FF
music_cmd_play $28, $18, $0C
music_cmd_wait $60, $60
music_cmd_jumpto .segment2_loop
music_cmd_end
.segment3:

music_cmd_wsetwave Wavetable_4

music_cmd_wunk $20
music_cmd_unk $03, $00
music_cmd_unk2 $38
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $04, $04

music_cmd_wait $18, $18
music_cmd_wait $30, $30
.segment3_loop:
music_cmd_play $3F, $06, $06
music_cmd_play $40, $30, $FF
music_cmd_play $40, $18, $FF
music_cmd_play $40, $0C, $FF
music_cmd_play $40, $06, $FF
music_cmd_play $40, $18, $0C
music_cmd_play $3E, $18, $FF
music_cmd_play $3E, $0C, $0C
music_cmd_play $3C, $18, $FF
music_cmd_play $3C, $0C, $0C
music_cmd_play $3B, $18, $FF
music_cmd_play $3B, $0C, $0C
music_cmd_play $39, $18, $FF
music_cmd_play $39, $0C, $0C
music_cmd_play $38, $18, $FF
music_cmd_play $38, $18, $18
music_cmd_play $39, $18, $FF
music_cmd_play $39, $0C, $0C
music_cmd_play $3B, $18, $FF
music_cmd_play $3B, $0C, $0C
music_cmd_play $35, $06, $06
music_cmd_play $37, $06, $06
music_cmd_play $35, $18, $18
music_cmd_play $34, $30, $FF
music_cmd_play $34, $0C, $FF
music_cmd_play $34, $C0, $60
music_cmd_wait $30, $30
music_cmd_play $34, $30, $30
music_cmd_play $3F, $06, $06
music_cmd_play $40, $30, $FF
music_cmd_play $40, $18, $FF
music_cmd_play $40, $0C, $FF
music_cmd_play $40, $06, $FF
music_cmd_play $40, $18, $0C
music_cmd_play $3E, $18, $FF
music_cmd_play $3E, $0C, $0C
music_cmd_play $3C, $18, $FF
music_cmd_play $3C, $0C, $0C
music_cmd_play $3B, $18, $FF
music_cmd_play $3B, $0C, $0C
music_cmd_play $39, $18, $FF
music_cmd_play $39, $0C, $0C
music_cmd_play $38, $18, $FF
music_cmd_play $38, $18, $18
music_cmd_play $39, $18, $FF
music_cmd_play $39, $0C, $0C
music_cmd_play $3B, $18, $FF
music_cmd_play $3B, $0C, $0C
music_cmd_play $35, $06, $06
music_cmd_play $37, $06, $06
music_cmd_play $35, $18, $18
music_cmd_play $34, $30, $FF
music_cmd_play $34, $0C, $FF
music_cmd_play $34, $C0, $60
music_cmd_wait $18, $18
music_cmd_play $37, $06, $06
music_cmd_play $39, $18, $FF
music_cmd_play $39, $06, $06
music_cmd_play $37, $18, $FF
music_cmd_play $37, $0C, $0C
music_cmd_play $35, $60, $FF
music_cmd_play $35, $18, $FF
music_cmd_play $35, $0C, $0C
music_cmd_play $39, $18, $FF
music_cmd_play $39, $0C, $0C
music_cmd_play $3C, $18, $18
music_cmd_play $3B, $30, $FF
music_cmd_play $3B, $18, $18
music_cmd_play $3A, $18, $18
music_cmd_play $3B, $18, $FF
music_cmd_play $3B, $0C, $0C
music_cmd_play $3C, $18, $FF
music_cmd_play $3C, $0C, $0C
music_cmd_play $3E, $18, $18
music_cmd_play $3B, $18, $FF
music_cmd_play $3B, $0C, $0C
music_cmd_play $39, $30, $FF
music_cmd_play $39, $0C, $FF
music_cmd_play $39, $60, $60
music_cmd_play $36, $60, $60
music_cmd_wait $18, $18
music_cmd_play $38, $0C, $0C
music_cmd_play $39, $18, $18
music_cmd_play $3B, $18, $FF
music_cmd_play $3B, $0C, $0C
music_cmd_play $35, $60, $FF
music_cmd_play $35, $18, $FF
music_cmd_play $35, $0C, $0C
music_cmd_play $39, $18, $FF
music_cmd_play $39, $0C, $0C
music_cmd_play $3C, $18, $18
music_cmd_play $3C, $18, $FF
music_cmd_play $3C, $0C, $0C
music_cmd_play $3B, $18, $FF
music_cmd_play $3B, $0C, $0C
music_cmd_play $3A, $18, $18
music_cmd_play $3B, $18, $FF
music_cmd_play $3B, $0C, $0C
music_cmd_play $3C, $18, $FF
music_cmd_play $3C, $0C, $0C
music_cmd_play $3E, $18, $18
music_cmd_play $40, $60, $FF
music_cmd_play $40, $30, $30
music_cmd_play $28, $03, $03
music_cmd_play $29, $03, $03
music_cmd_play $2B, $03, $03
music_cmd_play $2D, $03, $03
music_cmd_play $2F, $03, $03
music_cmd_play $30, $03, $03
music_cmd_play $32, $03, $03
music_cmd_play $34, $03, $03
music_cmd_play $35, $03, $03
music_cmd_play $37, $03, $03
music_cmd_play $39, $03, $03
music_cmd_play $3B, $03, $03
music_cmd_play $3C, $03, $03
music_cmd_play $3E, $03, $03
music_cmd_play $40, $03, $03
music_cmd_play $41, $03, $03
music_cmd_play $43, $30, $FF
music_cmd_play $43, $30, $30
music_cmd_wait $60, $60
music_cmd_jumpto .segment3_loop
music_cmd_end
.segment4:
music_cmd_nunk $DF
music_cmd_fade $00, $01, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $08, $08

music_cmd_wait $18, $18

music_cmd_p1envvol $0C, $00, $00

music_cmd_play $1F, $30, $30
.segment4_loop:

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01
music_cmd_play $30, $18, $15

music_cmd_p1envvol $0C, $00, $00

music_cmd_play $1F, $0C, $0C
music_cmd_play $1F, $18, $18
music_cmd_play $1F, $0C, $0C
music_cmd_play $1F, $0C, $0C
music_cmd_play $1F, $0C, $0C
music_cmd_play $1F, $0C, $0C
music_cmd_play $1F, $0C, $0C
music_cmd_jumpto .segment4_loop
music_cmd_end

