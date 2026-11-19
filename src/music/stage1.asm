.segment1
music_cmd_tempo $DC
music_cmd_p1sweep $00
music_cmd_p1lenduty $01, $00
music_cmd_fade $00, $05, $00
music_cmd_p1envvol $0B, $00, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $01, $01

music_cmd_wait $20, $20
music_cmd_play $16, $10, $0A
music_cmd_play $18, $20, $14
music_cmd_play $1A, $10, $0A
.segment1_loop:
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $16, $40, $FF
music_cmd_play $16, $10, $06
music_cmd_play $16, $10, $0A
music_cmd_play $16, $40, $FF
music_cmd_play $16, $10, $06
music_cmd_play $16, $10, $0A
music_cmd_play $16, $40, $FF
music_cmd_play $16, $10, $06
music_cmd_play $16, $10, $0A
music_cmd_play $16, $40, $FF
music_cmd_play $16, $10, $06
music_cmd_play $16, $10, $0A
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $14, $40, $FF
music_cmd_play $14, $10, $06
music_cmd_play $14, $10, $0A
music_cmd_play $14, $40, $FF
music_cmd_play $14, $10, $06
music_cmd_play $14, $10, $0A
music_cmd_play $16, $30, $1E
music_cmd_play $15, $30, $1E
music_cmd_play $16, $30, $1E
music_cmd_play $17, $30, $1E
music_cmd_play $16, $20, $14
music_cmd_play $18, $10, $0A
music_cmd_play $1A, $20, $14
music_cmd_play $1B, $10, $FF
music_cmd_play $1B, $20, $04
music_cmd_play $1B, $10, $0A
music_cmd_play $16, $30, $1E
music_cmd_play $14, $40, $FF
music_cmd_play $14, $10, $06
music_cmd_play $14, $10, $0A
music_cmd_play $14, $40, $FF
music_cmd_play $14, $10, $06
music_cmd_play $14, $10, $0A
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $14, $40, $FF
music_cmd_play $14, $10, $06
music_cmd_play $14, $10, $0A
music_cmd_play $14, $40, $FF
music_cmd_play $14, $10, $06
music_cmd_play $14, $10, $0A
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $14, $40, $FF
music_cmd_play $16, $10, $06
music_cmd_play $14, $10, $0A
music_cmd_play $14, $40, $FF
music_cmd_play $14, $10, $06
music_cmd_play $14, $10, $0A
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $1B, $40, $FF
music_cmd_play $1B, $10, $06
music_cmd_play $1B, $10, $0A
music_cmd_play $11, $40, $FF
music_cmd_play $11, $10, $06
music_cmd_play $11, $10, $0A
music_cmd_play $11, $30, $1E
music_cmd_play $11, $10, $0A
music_cmd_play $13, $10, $0A
music_cmd_play $15, $10, $0A
music_cmd_play $16, $60, $FF
music_cmd_play $16, $30, $12
music_cmd_play $16, $30, $2A
music_cmd_jumpto .segment1_loop
music_cmd_end
.segment2:
music_cmd_p1lenduty $02, $00
music_cmd_fade $0F, $04, $00
music_cmd_p1envvol $0D, $00, $00

music_cmd_attack $02, $06

music_cmd_unk $03, $00
music_cmd_unk2 $24
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $02, $02

music_cmd_wait $60, $60
.segment2_loop:

music_cmd_p1envvol $0C, $00, $00

music_cmd_play $37, $20, $20
music_cmd_play $36, $10, $10
music_cmd_play $37, $20, $20
music_cmd_play $33, $10, $FF
music_cmd_play $33, $20, $20
music_cmd_play $2B, $10, $10
music_cmd_play $2C, $20, $20
music_cmd_play $2E, $10, $10
music_cmd_play $35, $20, $20
music_cmd_play $34, $10, $10
music_cmd_play $35, $20, $20
music_cmd_play $32, $10, $FF
music_cmd_play $32, $60, $60
music_cmd_play $35, $20, $20
music_cmd_play $34, $10, $10
music_cmd_play $35, $20, $20
music_cmd_play $32, $10, $FF
music_cmd_play $32, $20, $20
music_cmd_play $2C, $10, $10
music_cmd_play $2D, $20, $20
music_cmd_play $2E, $10, $10
music_cmd_play $33, $20, $20
music_cmd_play $32, $10, $10
music_cmd_play $33, $20, $20
music_cmd_play $2E, $10, $FF
music_cmd_play $2E, $60, $60
music_cmd_play $33, $20, $20
music_cmd_play $32, $10, $10
music_cmd_play $33, $20, $20
music_cmd_play $37, $10, $FF
music_cmd_play $37, $20, $20
music_cmd_play $35, $10, $10
music_cmd_play $33, $20, $20
music_cmd_play $31, $10, $10
music_cmd_play $2F, $20, $20
music_cmd_play $30, $10, $10
music_cmd_play $33, $20, $20
music_cmd_play $38, $10, $FF
music_cmd_play $38, $20, $20
music_cmd_play $30, $10, $10
music_cmd_play $30, $20, $20
music_cmd_play $2F, $10, $10
music_cmd_play $2E, $20, $20
music_cmd_play $2D, $10, $10
music_cmd_play $2E, $20, $20
music_cmd_play $2F, $10, $10
music_cmd_play $30, $20, $20
music_cmd_play $31, $10, $10
music_cmd_play $32, $20, $20
music_cmd_play $38, $10, $10
music_cmd_play $37, $20, $20
music_cmd_play $2E, $10, $10
music_cmd_play $35, $20, $20
music_cmd_play $33, $10, $10
music_cmd_wait $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $32, $20, $20
music_cmd_play $33, $10, $10

music_cmd_p1envvol $0D, $00, $00

music_cmd_play $30, $60, $60
music_cmd_wait $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $32, $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $2E, $60, $60
music_cmd_wait $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $32, $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $30, $60, $60
music_cmd_wait $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $35, $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $37, $30, $30
music_cmd_play $33, $20, $20
music_cmd_play $2E, $10, $10
music_cmd_wait $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $32, $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $30, $60, $60
music_cmd_wait $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $32, $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $2E, $60, $60
music_cmd_wait $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $32, $20, $20
music_cmd_play $33, $10, $10
music_cmd_play $35, $30, $30
music_cmd_play $37, $20, $20
music_cmd_play $35, $10, $FF
music_cmd_play $35, $20, $20
music_cmd_play $30, $10, $10
music_cmd_play $30, $20, $20
music_cmd_play $35, $10, $10
music_cmd_play $32, $30, $30
music_cmd_play $30, $30, $30
music_cmd_play $2F, $30, $30
music_cmd_play $2E, $30, $30
music_cmd_jumpto .segment2_loop
music_cmd_end
.segment3:

music_cmd_wait $60, $60
.segment3_loop:
music_cmd_wsetwave Wavetable_5

music_cmd_wunk $60

music_cmd_attack $00, $00

music_cmd_unk $03, $00
music_cmd_unk2 $1E
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $04, $04

music_cmd_wait $10, $10
music_cmd_play $2B, $20, $20
music_cmd_play $2A, $10, $10
music_cmd_play $2B, $20, $20
music_cmd_play $27, $10, $FF
music_cmd_play $27, $20, $20
music_cmd_play $1F, $10, $10
music_cmd_play $20, $20, $20
music_cmd_play $22, $10, $10
music_cmd_play $29, $20, $20
music_cmd_play $28, $10, $10
music_cmd_play $29, $20, $20
music_cmd_play $26, $10, $FF
music_cmd_play $26, $60, $60
music_cmd_play $29, $20, $20
music_cmd_play $28, $10, $10
music_cmd_play $29, $20, $20
music_cmd_play $26, $10, $FF
music_cmd_play $26, $20, $20
music_cmd_play $20, $10, $10
music_cmd_play $21, $20, $20
music_cmd_play $22, $10, $10
music_cmd_play $27, $20, $20
music_cmd_play $26, $10, $10
music_cmd_play $27, $20, $20
music_cmd_play $22, $10, $FF
music_cmd_play $22, $60, $60
music_cmd_play $27, $20, $20
music_cmd_play $26, $10, $10
music_cmd_play $27, $20, $20
music_cmd_play $2B, $10, $FF
music_cmd_play $2B, $20, $20
music_cmd_play $29, $10, $10
music_cmd_play $27, $20, $20
music_cmd_play $25, $10, $10
music_cmd_play $23, $20, $20
music_cmd_play $24, $10, $10
music_cmd_play $27, $20, $20
music_cmd_play $2C, $10, $FF
music_cmd_play $2C, $20, $20
music_cmd_play $24, $10, $10
music_cmd_play $24, $20, $20
music_cmd_play $23, $10, $10
music_cmd_play $22, $20, $20
music_cmd_play $21, $10, $10
music_cmd_play $22, $20, $20
music_cmd_play $23, $10, $10
music_cmd_play $24, $20, $20
music_cmd_play $25, $10, $10
music_cmd_play $26, $20, $20
music_cmd_play $2C, $10, $10
music_cmd_play $2B, $20, $20
music_cmd_play $22, $10, $10
music_cmd_play $29, $20, $20
music_cmd_play $27, $20, $20
music_cmd_wait $20, $20
music_cmd_play $27, $10, $10
music_cmd_play $26, $10, $10

music_cmd_wunk $20

music_cmd_attack $01, $04

music_cmd_unk $03, $00
music_cmd_unk2 $20
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $04, $04

music_cmd_play $20, $20, $20
music_cmd_play $24, $10, $10
music_cmd_play $27, $20, $20
music_cmd_play $2C, $10, $FF
music_cmd_play $2C, $60, $60
music_cmd_play $1B, $20, $20
music_cmd_play $1F, $10, $10
music_cmd_play $22, $20, $20
music_cmd_play $27, $10, $FF
music_cmd_play $27, $60, $60
music_cmd_play $20, $20, $20
music_cmd_play $24, $10, $10
music_cmd_play $27, $20, $20
music_cmd_play $2C, $10, $FF
music_cmd_play $2C, $60, $60
music_cmd_play $1B, $20, $20
music_cmd_play $1F, $10, $10
music_cmd_play $22, $20, $20
music_cmd_play $27, $10, $10
music_cmd_play $27, $30, $30
music_cmd_play $2B, $30, $30
music_cmd_play $20, $20, $20
music_cmd_play $24, $10, $10
music_cmd_play $27, $20, $20
music_cmd_play $2C, $10, $FF
music_cmd_play $2C, $60, $60
music_cmd_play $1B, $20, $20
music_cmd_play $1F, $10, $10
music_cmd_play $22, $20, $20
music_cmd_play $27, $10, $FF
music_cmd_play $27, $60, $60
music_cmd_play $1D, $20, $20
music_cmd_play $21, $10, $10
music_cmd_play $24, $20, $20
music_cmd_play $29, $10, $10
music_cmd_play $29, $30, $30
music_cmd_play $24, $30, $30
music_cmd_play $29, $60, $60
music_cmd_play $2C, $30, $30
music_cmd_play $2C, $30, $30
music_cmd_jumpto .segment3_loop
music_cmd_end
.segment4:
music_cmd_p1envvol $0B, $00, $00
music_cmd_nunk $DF
music_cmd_fade $00, $02, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $08, $08

music_cmd_wait $60, $60
.segment4_loop:
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_play $30, $20, $1C
music_cmd_play $30, $10, $0E
music_cmd_play $30, $20, $1C
music_cmd_play $30, $10, $0E
music_cmd_wait $30, $2A
music_cmd_play $1F, $30, $24
music_cmd_play $30, $20, $04
music_cmd_wait $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_wait $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $30, $30
music_cmd_play $30, $20, $04
music_cmd_wait $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_wait $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $30, $30
music_cmd_play $30, $20, $04
music_cmd_wait $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_wait $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $30, $30
music_cmd_play $30, $20, $04
music_cmd_wait $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_wait $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $30, $30
music_cmd_play $30, $20, $04
music_cmd_wait $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_wait $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $30, $30
music_cmd_play $30, $20, $04
music_cmd_wait $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_wait $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $30, $30
music_cmd_play $30, $20, $04
music_cmd_wait $10, $02
music_cmd_play $30, $20, $20
music_cmd_play $30, $10, $02
music_cmd_wait $20, $04
music_cmd_play $30, $10, $02
music_cmd_play $30, $30, $30
music_cmd_play $30, $20, $04
music_cmd_wait $10, $02
music_cmd_play $30, $20, $04
music_cmd_wait $10, $02
music_cmd_play $30, $20, $04
music_cmd_wait $10, $02
music_cmd_play $30, $10, $0E
music_cmd_play $30, $10, $0E
music_cmd_play $30, $10, $0E
music_cmd_jumpto .segment4_loop
music_cmd_end

