.segment1
music_cmd_tempo $DC
music_cmd_p1sweep $00
music_cmd_p1lenduty $00, $00
music_cmd_fade $00, $07, $00
music_cmd_p1envvol $0B, $00, $00

music_cmd_wait $10, $10

music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $01, $01

music_cmd_wait $30, $2A
music_cmd_play $0F, $30, $2A
music_cmd_play $1B, $30, $2A
music_cmd_play $11, $30, $2A
music_cmd_play $1D, $30, $2A
music_cmd_play $13, $30, $2A
music_cmd_play $1F, $30, $2A
music_cmd_play $0C, $30, $2A
music_cmd_play $18, $30, $2A
music_cmd_play $11, $30, $2A
music_cmd_play $0F, $30, $2A
music_cmd_play $0E, $30, $2A
music_cmd_play $0C, $30, $2A
music_cmd_play $16, $20, $1C
music_cmd_play $16, $30, $0C
music_cmd_play $0F, $10, $0C
music_cmd_wait $20, $18
music_cmd_play $03, $30, $24
music_cmd_end
.segment2:
music_cmd_p1lenduty $03, $00
music_cmd_fade $00, $06, $00
music_cmd_p1envvol $0C, $00, $00

music_cmd_wait $10, $06

music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $02, $02

music_cmd_wait $30, $12
music_cmd_wait $30, $12
music_cmd_play $3A, $30, $12
music_cmd_wait $30, $12
music_cmd_play $3A, $30, $12
music_cmd_wait $30, $12
music_cmd_play $37, $30, $12
music_cmd_wait $30, $12
music_cmd_play $34, $30, $12
music_cmd_play $38, $30, $12
music_cmd_play $37, $30, $12
music_cmd_play $38, $30, $12
music_cmd_play $33, $30, $12
music_cmd_play $33, $20, $0C
music_cmd_play $33, $30, $0C
music_cmd_play $2E, $10, $0C
music_cmd_wait $20, $18
music_cmd_wait $30, $24
music_cmd_end
.segment3:

music_cmd_wsetwave Wavetable_5

music_cmd_wunk $20
music_cmd_unk $03, $00
music_cmd_unk2 $20
music_cmd_unk3 $06
music_cmd_detune $00
music_cmd_pan $04, $04

music_cmd_wait $30, $2A
music_cmd_wait $10, $0E
music_cmd_play $33, $10, $0E
music_cmd_play $2E, $10, $0E
music_cmd_play $2B, $10, $0E
music_cmd_play $27, $10, $0E
music_cmd_play $2B, $10, $0E
music_cmd_play $2E, $10, $0E
music_cmd_play $32, $10, $0E
music_cmd_play $2E, $10, $0E
music_cmd_play $2B, $10, $0E
music_cmd_play $27, $10, $0E
music_cmd_play $2B, $10, $0E
music_cmd_play $2E, $10, $0E
music_cmd_play $30, $10, $0E
music_cmd_play $2B, $10, $0E
music_cmd_play $27, $10, $0E
music_cmd_play $2E, $10, $0E
music_cmd_play $2B, $10, $0E
music_cmd_play $27, $10, $0E
music_cmd_play $2C, $10, $0E
music_cmd_play $24, $10, $0E
music_cmd_play $28, $10, $0E
music_cmd_play $2B, $10, $0E
music_cmd_play $24, $10, $0E
music_cmd_play $28, $10, $0E
music_cmd_play $29, $10, $0E
music_cmd_play $20, $10, $0E
music_cmd_play $24, $10, $0E
music_cmd_play $2B, $10, $0E
music_cmd_play $20, $10, $0E
music_cmd_play $24, $10, $0E
music_cmd_play $2C, $10, $0E
music_cmd_play $24, $10, $0E
music_cmd_play $27, $10, $0E
music_cmd_play $2D, $10, $0E
music_cmd_play $27, $10, $0E
music_cmd_play $2A, $10, $0E
music_cmd_play $2E, $20, $1C
music_cmd_play $22, $30, $0C
music_cmd_play $27, $10, $0C
music_cmd_wait $20, $20
music_cmd_play $1B, $30, $30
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

music_cmd_wait $10, $10

music_cmd_fade $00, $04, $00
music_cmd_p1envvol $0C, $00, $00

music_cmd_play $1F, $30, $30

music_cmd_fade $00, $01, $00
music_cmd_p1envvol $0B, $00, $00

music_cmd_play $30, $30, $0C
music_cmd_play $30, $30, $2A
music_cmd_play $30, $20, $08
music_cmd_play $30, $10, $04
music_cmd_play $30, $30, $2A
music_cmd_play $30, $30, $0C
music_cmd_play $30, $30, $2A
music_cmd_play $30, $20, $08
music_cmd_play $30, $10, $04
music_cmd_play $30, $30, $2A
music_cmd_play $30, $30, $2A
music_cmd_play $30, $30, $2A
music_cmd_play $30, $20, $1C
music_cmd_play $30, $10, $04
music_cmd_play $30, $30, $2A
music_cmd_play $30, $20, $1C
music_cmd_play $30, $30, $2A
music_cmd_play $30, $10, $0E
music_cmd_wait $20, $1C

music_cmd_fade $00, $04, $00
music_cmd_p1envvol $0C, $00, $00

music_cmd_play $1F, $60, $60
music_cmd_end

