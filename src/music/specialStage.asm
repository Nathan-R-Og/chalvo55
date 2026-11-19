.segment1
music_cmd_tempo $D9
music_cmd_p1sweep $00
music_cmd_pan $01, $01

music_cmd_wait $0C, $0C
.segment1_loop:

music_cmd_p1envvol $0B, $00, $00
music_cmd_fade $00, $05, $00

music_cmd_attack $00, $00

music_cmd_p1lenduty $00, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00

music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $18, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15
music_cmd_play $19, $18, $15
music_cmd_wait $18, $15

music_cmd_p1envvol $0A, $00, $00
music_cmd_fade $00, $00, $00

music_cmd_attack $01, $02

music_cmd_p1lenduty $03, $00
music_cmd_unk $01, $00
music_cmd_unk2 $00
music_cmd_unk3 $07

music_cmd_play $3B, $C0, $C0
music_cmd_play $3A, $C0, $C0
music_cmd_play $39, $C0, $C0
music_cmd_play $38, $C0, $C0
music_cmd_play $3B, $C0, $C0
music_cmd_play $3A, $C0, $C0
music_cmd_play $39, $C0, $C0
music_cmd_play $38, $C0, $C0
music_cmd_jumpto .segment1_loop
music_cmd_end
.segment2:
music_cmd_detune $00
music_cmd_pan $02, $02

music_cmd_wait $0C, $0C
.segment2_loop:

music_cmd_p1envvol $0D, $00, $00
music_cmd_fade $00, $03, $00
music_cmd_p1lenduty $03, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00

music_cmd_play $30, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $33, $30, $30
music_cmd_play $33, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $30, $30
music_cmd_play $30, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $33, $30, $30
music_cmd_play $33, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $30, $30
music_cmd_wait $C0, $C0
music_cmd_wait $C0, $C0
music_cmd_play $31, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $34, $0C, $0C
music_cmd_play $34, $30, $30
music_cmd_play $34, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $31, $30, $30
music_cmd_play $31, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $34, $0C, $0C
music_cmd_play $34, $30, $30
music_cmd_play $34, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $31, $30, $30
music_cmd_wait $C0, $C0
music_cmd_wait $C0, $C0
music_cmd_play $30, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $33, $30, $30
music_cmd_play $33, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $30, $30
music_cmd_play $30, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $33, $30, $30
music_cmd_play $33, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $30, $30
music_cmd_wait $C0, $C0
music_cmd_wait $C0, $C0
music_cmd_play $31, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $34, $0C, $0C
music_cmd_play $34, $30, $30
music_cmd_play $34, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $31, $30, $30
music_cmd_play $31, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $34, $0C, $0C
music_cmd_play $34, $30, $30
music_cmd_play $34, $0C, $0C
music_cmd_play $33, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $31, $30, $30
music_cmd_wait $C0, $C0
music_cmd_wait $C0, $C0

music_cmd_p1envvol $0A, $00, $00
music_cmd_fade $00, $00, $00

music_cmd_attack $01, $02

music_cmd_p1lenduty $03, $00
music_cmd_unk $01, $00
music_cmd_unk2 $00
music_cmd_unk3 $07

music_cmd_play $30, $60, $60
music_cmd_play $2F, $60, $60
music_cmd_play $2F, $60, $60
music_cmd_play $2E, $60, $60
music_cmd_play $2E, $60, $60
music_cmd_play $2D, $60, $60
music_cmd_play $2D, $60, $60
music_cmd_play $2C, $60, $60
music_cmd_play $30, $60, $60
music_cmd_play $2F, $60, $60
music_cmd_play $2F, $60, $60
music_cmd_play $2E, $60, $60
music_cmd_play $2E, $60, $60
music_cmd_play $2D, $60, $60
music_cmd_play $2D, $60, $60
music_cmd_play $2C, $60, $60
music_cmd_jumpto .segment2_loop
music_cmd_end
.segment3:
music_cmd_detune $00
music_cmd_pan $04, $04

music_cmd_wait $0C, $0C
.segment3_loop:
music_cmd_wsetwave Wavetable_7

music_cmd_wunk $20

music_cmd_attack $00, $00

music_cmd_unk $05, $00
music_cmd_unk2 $04
music_cmd_unk3 $28

music_cmd_play $24, $C0, $C0
music_cmd_play $27, $C0, $C0
music_cmd_play $2A, $C0, $C0
music_cmd_play $2D, $C0, $C0
music_cmd_play $25, $C0, $C0
music_cmd_play $28, $C0, $C0
music_cmd_play $2B, $C0, $C0
music_cmd_play $2E, $C0, $C0
music_cmd_wsetwave Wavetable_4

music_cmd_wunk $20

music_cmd_attack $01, $04

music_cmd_unk $01, $00
music_cmd_unk2 $2B
music_cmd_unk3 $08

music_cmd_play $48, $30, $2A
music_cmd_play $48, $30, $2A
music_cmd_play $48, $30, $2A
music_cmd_play $48, $30, $2A
music_cmd_play $4B, $30, $2A
music_cmd_play $4B, $30, $2A
music_cmd_play $4B, $30, $2A
music_cmd_play $4B, $30, $2A
music_cmd_play $4E, $30, $2A
music_cmd_play $4E, $30, $2A
music_cmd_play $4E, $30, $2A
music_cmd_play $4E, $30, $2A
music_cmd_play $51, $30, $2A
music_cmd_play $51, $30, $2A
music_cmd_play $51, $30, $2A
music_cmd_play $51, $30, $2A
music_cmd_play $49, $30, $2A
music_cmd_play $49, $30, $2A
music_cmd_play $49, $30, $2A
music_cmd_play $49, $30, $2A
music_cmd_play $4C, $30, $2A
music_cmd_play $4C, $30, $2A
music_cmd_play $4C, $30, $2A
music_cmd_play $4C, $30, $2A
music_cmd_play $4F, $30, $2A
music_cmd_play $4F, $30, $2A
music_cmd_play $4F, $30, $2A
music_cmd_play $4F, $30, $2A
music_cmd_play $52, $30, $2A
music_cmd_play $52, $30, $2A
music_cmd_play $52, $30, $2A
music_cmd_play $52, $30, $2A
music_cmd_wsetwave Wavetable_5

music_cmd_wunk $40

music_cmd_attack $01, $02

music_cmd_unk $01, $00
music_cmd_unk2 $00
music_cmd_unk3 $08

music_cmd_play $30, $60, $60
music_cmd_play $2F, $60, $60
music_cmd_play $2F, $60, $60
music_cmd_play $2E, $60, $60
music_cmd_play $2E, $60, $60
music_cmd_play $2D, $60, $60
music_cmd_play $2D, $60, $60
music_cmd_play $2C, $60, $60
music_cmd_play $30, $60, $60
music_cmd_play $2F, $60, $60
music_cmd_play $2F, $60, $60
music_cmd_play $2E, $60, $60
music_cmd_play $2E, $60, $60
music_cmd_play $2D, $60, $60

music_cmd_wunk $20

music_cmd_attack $01, $08

music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00

music_cmd_play $44, $0C, $0C
music_cmd_play $41, $0C, $0C
music_cmd_play $3E, $0C, $0C
music_cmd_play $3B, $0C, $0C
music_cmd_play $38, $0C, $0C
music_cmd_play $35, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $2F, $0C, $0C
music_cmd_play $2C, $0C, $0C
music_cmd_play $29, $0C, $0C
music_cmd_play $26, $0C, $0C
music_cmd_play $23, $0C, $0C
music_cmd_play $20, $0C, $0C
music_cmd_play $1D, $0C, $0C
music_cmd_play $1A, $0C, $0C
music_cmd_play $17, $0C, $0C
music_cmd_jumpto .segment3_loop
music_cmd_end
.segment4:
music_cmd_nunk $DF
music_cmd_fade $00, $02, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $08, $08

music_cmd_wait $0C, $0C
.segment4_loop:

music_cmd_p1envvol $0A, $00, $00

music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $30, $18, $0C
music_cmd_play $1F, $18, $0C
music_cmd_play $39, $18, $0C

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $0E, $01

music_cmd_p1envvol $07, $00, $00

music_cmd_play $30, $0A, $01
music_cmd_play $30, $0E, $01
music_cmd_play $30, $0A, $01

music_cmd_p1envvol $0D, $00, $00

music_cmd_play $1F, $30, $30
music_cmd_jumpto .segment4_loop
music_cmd_end

