.segment1
music_cmd_tempo $DC
music_cmd_p1sweep $00
music_cmd_p1lenduty $00, $00
music_cmd_fade $00, $00, $00
music_cmd_unk $0A, $00
music_cmd_unk2 $24
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $01, $01
music_cmd_p1envvol $0D, $00, $00

music_cmd_wait $0C, $0C
music_cmd_attack $01, $06
music_cmd_play $39, $0C, $0C
music_cmd_play $34, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $2D, $0C, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $24, $0C, $0C
music_cmd_play $21, $0C, $0C
music_cmd_play $1C, $0C, $0C
music_cmd_play $1B, $60, $60
music_cmd_end
.segment2:
music_cmd_p1lenduty $02, $00
music_cmd_fade $00, $00, $00
music_cmd_p1envvol $07, $00, $00

music_cmd_attack $01, $06

music_cmd_unk $0A, $00
music_cmd_unk2 $24
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $02, $02

music_cmd_wait $0C, $0C
music_cmd_wait $0C, $0C
music_cmd_play $39, $0C, $0C
music_cmd_play $34, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $2D, $0C, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $24, $0C, $0C
music_cmd_play $21, $0C, $0C
music_cmd_play $12, $60, $60
music_cmd_end
.segment3:

music_cmd_wsetwave Wavetable_5

music_cmd_wunk $20

music_cmd_attack $01, $06

music_cmd_unk $0A, $00
music_cmd_unk2 $1E
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $04, $04

music_cmd_wait $0C, $0C
music_cmd_play $34, $0C, $0C
music_cmd_play $31, $0C, $0C
music_cmd_play $2D, $0C, $0C
music_cmd_play $28, $0C, $0C
music_cmd_play $24, $0C, $0C
music_cmd_play $21, $0C, $0C
music_cmd_play $1C, $0C, $0C
music_cmd_play $18, $0C, $0C
music_cmd_play $17, $60, $60
music_cmd_end
.segment4:

music_cmd_end

