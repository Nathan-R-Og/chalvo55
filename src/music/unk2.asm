.segment1
music_cmd_tempo $DE
music_cmd_p1sweep $00
music_cmd_pan $01, $01
music_cmd_p1envvol $0B, $00, $00
music_cmd_fade $00, $05, $00

music_cmd_attack $00, $00

music_cmd_p1lenduty $01, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00

music_cmd_wait $0C, $09
.segment1_loop:
music_cmd_play $18, $18, $12
music_cmd_wait $18, $12
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $09
music_cmd_play $18, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $18, $18, $12
music_cmd_play $13, $30, $24
music_cmd_play $15, $18, $12
music_cmd_wait $18, $12
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $09
music_cmd_play $15, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $15, $18, $12
music_cmd_play $10, $30, $24
music_cmd_play $11, $18, $12
music_cmd_wait $18, $12
music_cmd_play $0C, $18, $FF
music_cmd_play $0C, $0C, $09
music_cmd_play $11, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $11, $18, $12
music_cmd_play $0C, $30, $24
music_cmd_play $13, $18, $12
music_cmd_wait $18, $12
music_cmd_play $0E, $18, $FF
music_cmd_play $0E, $0C, $09
music_cmd_play $13, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $13, $18, $12
music_cmd_play $0E, $30, $24
music_cmd_play $18, $18, $12
music_cmd_wait $18, $12
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $09
music_cmd_play $18, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $18, $18, $12
music_cmd_play $13, $30, $24
music_cmd_play $15, $18, $12
music_cmd_wait $18, $12
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $09
music_cmd_play $15, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $15, $18, $12
music_cmd_play $10, $30, $24
music_cmd_play $11, $18, $12
music_cmd_wait $18, $12
music_cmd_play $0C, $18, $FF
music_cmd_play $0C, $0C, $09
music_cmd_play $11, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $13, $18, $12
music_cmd_play $0E, $30, $24
music_cmd_play $18, $18, $12
music_cmd_wait $18, $12
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $09
music_cmd_play $18, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $18, $18, $12
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $09
music_cmd_play $18, $0C, $09
music_cmd_play $11, $18, $12
music_cmd_wait $18, $12
music_cmd_play $0C, $18, $FF
music_cmd_play $0C, $0C, $09
music_cmd_play $11, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $11, $18, $12
music_cmd_play $0C, $30, $24
music_cmd_play $18, $18, $12
music_cmd_wait $18, $12
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $09
music_cmd_play $18, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $18, $18, $12
music_cmd_play $13, $30, $24
music_cmd_play $11, $18, $12
music_cmd_wait $18, $12
music_cmd_play $0C, $18, $FF
music_cmd_play $0C, $0C, $09
music_cmd_play $11, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $13, $18, $12
music_cmd_play $0E, $30, $24
music_cmd_play $18, $18, $12
music_cmd_wait $18, $12
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $09
music_cmd_play $18, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $18, $18, $12
music_cmd_play $17, $30, $24
music_cmd_play $15, $18, $12
music_cmd_wait $18, $12
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $09
music_cmd_play $15, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $15, $18, $12
music_cmd_play $10, $30, $24
music_cmd_play $11, $18, $12
music_cmd_wait $18, $12
music_cmd_play $0C, $18, $FF
music_cmd_play $0C, $0C, $09
music_cmd_play $11, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $11, $18, $12
music_cmd_play $0C, $30, $24
music_cmd_play $13, $18, $12
music_cmd_wait $18, $12
music_cmd_play $0E, $18, $FF
music_cmd_play $0E, $0C, $09
music_cmd_play $13, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $13, $18, $12
music_cmd_play $0E, $30, $24
music_cmd_play $13, $18, $12
music_cmd_wait $18, $12
music_cmd_play $0E, $18, $FF
music_cmd_play $0E, $0C, $09
music_cmd_play $13, $0C, $09
music_cmd_wait $18, $12
music_cmd_play $13, $18, $12
music_cmd_play $0E, $18, $FF
music_cmd_play $0E, $0C, $09
music_cmd_play $13, $0C, $09
music_cmd_jumpto .segment1_loop
music_cmd_end
.segment2:
music_cmd_detune $00
music_cmd_pan $02, $02
music_cmd_p1envvol $0B, $00, $00

music_cmd_attack $00, $00

music_cmd_fade $00, $02, $00
music_cmd_p1lenduty $01, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00

music_cmd_wait $0C, $0C
.segment2_loop:
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $FF
music_cmd_play $2B, $0C, $0C
music_cmd_play $2B, $0C, $FF
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $FF
music_cmd_play $2B, $0C, $0C
music_cmd_play $2B, $0C, $0C
music_cmd_play $28, $18, $18
music_cmd_play $28, $18, $18
music_cmd_play $28, $18, $FF
music_cmd_play $28, $0C, $0C
music_cmd_play $28, $0C, $FF
music_cmd_play $28, $18, $18
music_cmd_play $28, $18, $18
music_cmd_play $28, $18, $FF
music_cmd_play $28, $0C, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $FF
music_cmd_play $2D, $0C, $0C
music_cmd_play $2D, $0C, $FF
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $FF
music_cmd_play $2D, $0C, $0C
music_cmd_play $2D, $0C, $0C
music_cmd_play $2F, $18, $18
music_cmd_play $2F, $18, $18
music_cmd_play $2F, $18, $FF
music_cmd_play $2F, $0C, $0C
music_cmd_play $2F, $0C, $FF
music_cmd_play $2F, $18, $18
music_cmd_play $2F, $18, $18
music_cmd_play $2F, $18, $FF
music_cmd_play $2F, $0C, $0C
music_cmd_play $2F, $0C, $0C
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $FF
music_cmd_play $2B, $0C, $0C
music_cmd_play $2B, $0C, $FF
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $FF
music_cmd_play $2B, $0C, $0C
music_cmd_play $2B, $0C, $0C
music_cmd_play $28, $18, $18
music_cmd_play $28, $18, $18
music_cmd_play $28, $18, $FF
music_cmd_play $28, $0C, $0C
music_cmd_play $28, $0C, $FF
music_cmd_play $28, $18, $18
music_cmd_play $28, $18, $18
music_cmd_play $28, $18, $FF
music_cmd_play $28, $0C, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $FF
music_cmd_play $2D, $0C, $0C
music_cmd_play $26, $0C, $FF
music_cmd_play $26, $18, $18
music_cmd_play $26, $18, $18
music_cmd_play $26, $18, $FF
music_cmd_play $26, $0C, $0C
music_cmd_play $26, $0C, $0C
music_cmd_play $29, $18, $18
music_cmd_play $2B, $18, $18
music_cmd_play $30, $18, $FF
music_cmd_play $30, $0C, $0C
music_cmd_play $28, $0C, $FF
music_cmd_play $28, $18, $18
music_cmd_play $2B, $18, $18
music_cmd_play $30, $18, $FF
music_cmd_play $30, $0C, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $FF
music_cmd_play $2D, $0C, $0C
music_cmd_play $2D, $0C, $FF
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $FF
music_cmd_play $2D, $0C, $0C
music_cmd_play $2D, $0C, $0C
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $FF
music_cmd_play $2B, $0C, $0C
music_cmd_play $2B, $0C, $FF
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $18
music_cmd_play $2B, $18, $FF
music_cmd_play $2B, $0C, $0C
music_cmd_play $2B, $0C, $0C
music_cmd_play $24, $18, $18
music_cmd_play $24, $18, $18
music_cmd_play $24, $18, $FF
music_cmd_play $24, $0C, $0C
music_cmd_play $26, $0C, $FF
music_cmd_play $26, $18, $18
music_cmd_play $26, $18, $18
music_cmd_play $26, $18, $FF
music_cmd_play $26, $0C, $0C
music_cmd_play $26, $0C, $0C
music_cmd_play $28, $18, $18
music_cmd_play $28, $18, $18
music_cmd_play $28, $18, $FF
music_cmd_play $28, $0C, $0C
music_cmd_play $28, $0C, $FF
music_cmd_play $28, $18, $18
music_cmd_play $28, $18, $18
music_cmd_play $26, $18, $FF
music_cmd_play $26, $0C, $0C
music_cmd_play $26, $0C, $0C
music_cmd_play $24, $18, $18
music_cmd_play $24, $18, $18
music_cmd_play $24, $18, $FF
music_cmd_play $24, $0C, $0C
music_cmd_play $24, $0C, $FF
music_cmd_play $24, $18, $18
music_cmd_play $24, $18, $18
music_cmd_play $24, $18, $FF
music_cmd_play $24, $0C, $0C
music_cmd_play $24, $0C, $0C
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $FF
music_cmd_play $2D, $0C, $0C
music_cmd_play $2D, $0C, $FF
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $18
music_cmd_play $2D, $18, $FF
music_cmd_play $2D, $0C, $0C
music_cmd_play $2D, $0C, $0C
music_cmd_play $2F, $18, $18
music_cmd_play $2F, $18, $18
music_cmd_play $2F, $18, $FF
music_cmd_play $2F, $0C, $0C
music_cmd_play $2F, $0C, $FF
music_cmd_play $2F, $18, $18
music_cmd_play $2F, $18, $18
music_cmd_play $2F, $18, $FF
music_cmd_play $2F, $0C, $0C
music_cmd_play $2F, $0C, $0C
music_cmd_play $30, $18, $18
music_cmd_play $32, $18, $18
music_cmd_play $37, $18, $FF
music_cmd_play $37, $0C, $0C
music_cmd_play $2F, $0C, $FF
music_cmd_play $2F, $18, $18
music_cmd_play $32, $18, $18
music_cmd_play $37, $18, $FF
music_cmd_play $37, $0C, $0C
music_cmd_play $2F, $0C, $0C
music_cmd_jumpto .segment2_loop
music_cmd_end
.segment3:

music_cmd_wsetwave Wavetable_5

music_cmd_wunk $20

music_cmd_attack $01, $12

music_cmd_unk $03, $00
music_cmd_unk2 $26
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $04, $04

music_cmd_wait $0C, $0A
.segment3_loop:
music_cmd_play $30, $18, $15
music_cmd_play $30, $18, $15
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $0A
music_cmd_play $30, $0C, $FF
music_cmd_play $30, $18, $15
music_cmd_play $2F, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $30, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $2D, $0C, $0A
music_cmd_play $28, $0C, $FF
music_cmd_play $28, $60, $54
music_cmd_play $29, $18, $15
music_cmd_play $29, $18, $15
music_cmd_play $29, $18, $15
music_cmd_play $29, $0C, $0A
music_cmd_play $29, $0C, $FF
music_cmd_play $29, $18, $15
music_cmd_play $28, $18, $15
music_cmd_play $24, $18, $15
music_cmd_play $29, $18, $15
music_cmd_play $26, $30, $FF
music_cmd_play $26, $18, $15
music_cmd_play $28, $0C, $0A
music_cmd_play $29, $0C, $0A
music_cmd_play $2B, $60, $54
music_cmd_play $30, $18, $15
music_cmd_play $30, $18, $15
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $0A
music_cmd_play $30, $0C, $FF
music_cmd_play $30, $18, $15
music_cmd_play $2F, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $30, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $2D, $0C, $0A
music_cmd_play $28, $0C, $FF
music_cmd_play $28, $60, $54
music_cmd_play $29, $18, $15
music_cmd_play $29, $18, $15
music_cmd_play $29, $18, $15
music_cmd_play $29, $0C, $0A
music_cmd_play $2F, $0C, $FF
music_cmd_play $2F, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $2F, $18, $15
music_cmd_play $30, $C0, $A8
music_cmd_play $30, $18, $15
music_cmd_play $30, $18, $15
music_cmd_play $30, $18, $15
music_cmd_play $2F, $0C, $0A
music_cmd_play $30, $0C, $FF
music_cmd_play $30, $60, $54
music_cmd_play $32, $18, $15
music_cmd_play $32, $18, $15
music_cmd_play $34, $18, $15
music_cmd_play $32, $0C, $0A
music_cmd_play $30, $0C, $FF
music_cmd_play $30, $30, $2A
music_cmd_play $2B, $30, $2A
music_cmd_play $2D, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $2F, $0C, $0A
music_cmd_play $30, $0C, $FF
music_cmd_play $30, $18, $15
music_cmd_play $2F, $18, $15
music_cmd_play $2F, $18, $FF
music_cmd_play $2F, $0C, $0A
music_cmd_play $30, $0C, $0A
music_cmd_play $2D, $18, $FF
music_cmd_play $2D, $0C, $0A
music_cmd_play $2B, $0C, $FF
music_cmd_play $2B, $30, $FF
music_cmd_play $2B, $30, $2A
music_cmd_play $29, $30, $2A
music_cmd_play $28, $60, $54
music_cmd_play $28, $18, $15
music_cmd_play $2D, $18, $15
music_cmd_play $2F, $18, $15
music_cmd_play $30, $18, $15
music_cmd_play $35, $30, $2A
music_cmd_play $34, $18, $FF
music_cmd_play $34, $0C, $0A
music_cmd_play $30, $0C, $FF
music_cmd_play $30, $30, $FF
music_cmd_play $30, $18, $15
music_cmd_play $30, $0C, $0A
music_cmd_play $31, $0C, $0A
music_cmd_play $32, $60, $FF
music_cmd_play $32, $30, $FF
music_cmd_play $32, $18, $15
music_cmd_play $34, $0C, $0A
music_cmd_play $35, $0C, $0A
music_cmd_play $37, $C0, $A8
music_cmd_jumpto .segment3_loop
music_cmd_end
.segment4:
music_cmd_p1envvol $0B, $00, $00
music_cmd_nunk $DF
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $08, $08

music_cmd_wait $0C, $0C
.segment4_loop:

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $0C, $0A

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $18, $06

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01
music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $1F, $18, $12

music_cmd_fade $00, $01, $00

music_cmd_play $30, $0C, $01

music_cmd_fade $00, $02, $00

music_cmd_play $30, $0C, $03
music_cmd_wait $18, $06
music_cmd_play $30, $18, $06
music_cmd_play $1F, $0C, $09
music_cmd_play $1F, $0C, $09
music_cmd_play $1F, $0C, $09
music_cmd_play $1F, $0C, $09
music_cmd_jumpto .segment4_loop
music_cmd_end

