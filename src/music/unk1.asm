.segment1
music_cmd_tempo $D2
music_cmd_p1sweep $00
music_cmd_p1lenduty $00, $00
music_cmd_fade $00, $00, $00
music_cmd_p1envvol $0B, $00, $00

music_cmd_attack $02, $06

music_cmd_unk $02, $00
music_cmd_unk2 $1F
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $01, $01

music_cmd_wait $0C, $0A
.segment1_loop:
music_cmd_play $34, $0C, $0A
music_cmd_play $34, $0C, $0A
music_cmd_play $34, $0C, $0A
music_cmd_play $34, $30, $2A
music_cmd_play $30, $0C, $0A
music_cmd_play $30, $0C, $0A
music_cmd_play $34, $0C, $0A
music_cmd_play $30, $0C, $0A
music_cmd_play $34, $0C, $0A
music_cmd_play $37, $0C, $0A
music_cmd_play $37, $0C, $0A
music_cmd_play $37, $0C, $0A
music_cmd_play $37, $0C, $FF
music_cmd_play $37, $30, $FF
music_cmd_play $37, $0C, $0A
music_cmd_play $37, $0C, $0A
music_cmd_play $36, $0C, $0A
music_cmd_play $35, $0C, $0A
music_cmd_jumpto .segment1_loop
music_cmd_end
.segment2:
music_cmd_p1lenduty $00, $00
music_cmd_fade $00, $00, $00
music_cmd_p1envvol $0C, $00, $00

music_cmd_attack $02, $06

music_cmd_unk $02, $00
music_cmd_unk2 $1F
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $02, $02

music_cmd_wait $0C, $0A
.segment2_loop:
music_cmd_play $37, $0C, $0A
music_cmd_play $37, $0C, $0A
music_cmd_play $37, $0C, $0A
music_cmd_play $37, $30, $2A
music_cmd_play $2B, $0C, $0A
music_cmd_play $34, $0C, $0A
music_cmd_play $37, $0C, $0A
music_cmd_play $34, $0C, $0A
music_cmd_play $37, $0C, $0A
music_cmd_play $3A, $0C, $0A
music_cmd_play $3A, $0C, $0A
music_cmd_play $3A, $0C, $0A
music_cmd_play $3A, $0C, $FF
music_cmd_play $3A, $30, $FF
music_cmd_play $3A, $0C, $0A
music_cmd_play $3A, $0C, $0A
music_cmd_play $39, $0C, $0A
music_cmd_play $38, $0C, $0A
music_cmd_jumpto .segment2_loop
music_cmd_end
.segment3:

music_cmd_wsetwave Wavetable_8

music_cmd_wunk $60

music_cmd_attack $01, $01

music_cmd_unk $02, $00
music_cmd_unk2 $1F
music_cmd_unk3 $08
music_cmd_detune $01
music_cmd_pan $04, $04

music_cmd_wait $0C, $0A
.segment3_loop:
music_cmd_play $43, $0C, $0A
music_cmd_play $43, $0C, $0A
music_cmd_play $43, $0C, $0A
music_cmd_play $43, $30, $2A
music_cmd_play $37, $0C, $0A
music_cmd_play $40, $0C, $0A
music_cmd_play $43, $0C, $0A
music_cmd_play $40, $0C, $0A
music_cmd_play $43, $0C, $0A
music_cmd_play $46, $0C, $0A
music_cmd_play $46, $0C, $0A
music_cmd_play $46, $0C, $0A
music_cmd_play $46, $0C, $FF
music_cmd_play $46, $30, $FF
music_cmd_play $46, $0C, $0A
music_cmd_play $46, $0C, $0A
music_cmd_play $45, $0C, $0A
music_cmd_play $44, $0C, $0A
music_cmd_jumpto .segment3_loop
music_cmd_end
.segment4:
music_cmd_p1envvol $0A, $00, $00
music_cmd_nunk $DF
music_cmd_fade $00, $01, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $08, $08

music_cmd_wait $0C, $0C
.segment4_loop:
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $06, $06
music_cmd_play $30, $06, $06
music_cmd_play $30, $06, $06
music_cmd_play $30, $06, $06
music_cmd_play $30, $06, $06
music_cmd_play $30, $06, $06
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $06, $06
music_cmd_play $30, $06, $06
music_cmd_play $30, $06, $06
music_cmd_play $30, $06, $06
music_cmd_play $30, $06, $06
music_cmd_play $30, $06, $06
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_play $30, $0C, $0C
music_cmd_jumpto .segment4_loop
music_cmd_end

