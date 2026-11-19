.segment1
music_cmd_tempo $DC
music_cmd_p1sweep $00
music_cmd_p1lenduty $03, $00
music_cmd_fade $00, $07, $00
music_cmd_unk $03, $00
music_cmd_unk2 $30
music_cmd_unk3 $06
music_cmd_detune $00
music_cmd_pan $01, $01
music_cmd_p1envvol $0D, $00, $00

music_cmd_wait $0C, $0C
music_cmd_attack $01, $06
music_cmd_play $35, $60, $60
music_cmd_play $37, $60, $60
music_cmd_play $33, $18, $FF
music_cmd_play $33, $0C, $0C
music_cmd_play $35, $18, $FF
music_cmd_play $35, $0C, $0C
music_cmd_play $32, $30, $18
music_cmd_wait $0C, $06
music_cmd_play $2E, $0C, $0A
music_cmd_play $2E, $30, $2A
music_cmd_end
.segment2:
music_cmd_p1lenduty $00, $00
music_cmd_fade $00, $07, $00
music_cmd_p1envvol $0A, $00, $00

music_cmd_attack $01, $04

music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $02, $02

music_cmd_wait $0C, $0C
music_cmd_play $16, $18, $FF
music_cmd_play $16, $0C, $0C
music_cmd_play $11, $18, $FF
music_cmd_play $11, $0C, $0C
music_cmd_play $12, $18, $18
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $0C
music_cmd_play $0E, $18, $FF
music_cmd_play $0E, $0C, $0C
music_cmd_play $11, $18, $18
music_cmd_play $0F, $18, $FF
music_cmd_play $0F, $0C, $0C
music_cmd_play $11, $18, $FF
music_cmd_play $11, $0C, $0C
music_cmd_play $16, $30, $18
music_cmd_wait $0C, $06
music_cmd_play $16, $0C, $0A
music_cmd_play $16, $30, $2A
music_cmd_end
.segment3:

music_cmd_wsetwave Wavetable_5

music_cmd_wunk $20

music_cmd_attack $01, $04

music_cmd_unk $03, $00
music_cmd_unk2 $30
music_cmd_unk3 $06
music_cmd_detune $00
music_cmd_pan $04, $04

music_cmd_wait $0C, $0C
music_cmd_play $3A, $0C, $0C
music_cmd_play $35, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $35, $0C, $0C
music_cmd_play $3A, $0C, $0C
music_cmd_play $35, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $35, $0C, $0C
music_cmd_play $3B, $0C, $0C
music_cmd_play $35, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $35, $0C, $0C
music_cmd_play $3B, $0C, $0C
music_cmd_play $35, $0C, $0C
music_cmd_play $32, $0C, $0C
music_cmd_play $35, $0C, $0C
music_cmd_play $3C, $0C, $0C
music_cmd_play $35, $0C, $0C
music_cmd_play $39, $0C, $0C
music_cmd_play $3D, $0C, $0C
music_cmd_play $35, $0C, $0C
music_cmd_play $39, $0C, $0C
music_cmd_play $3E, $30, $18
music_cmd_wait $0C, $06
music_cmd_play $2E, $0C, $0A
music_cmd_play $2E, $30, $2A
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

music_cmd_wait $0C, $0A
music_cmd_play $30, $18, $FF
music_cmd_play $30, $0C, $0A
music_cmd_play $30, $18, $FF
music_cmd_play $30, $0C, $0A
music_cmd_play $30, $18, $15
music_cmd_play $30, $18, $FF
music_cmd_play $30, $0C, $0A
music_cmd_play $30, $18, $FF
music_cmd_play $30, $0C, $0A
music_cmd_play $30, $18, $15
music_cmd_play $30, $18, $FF
music_cmd_play $30, $0C, $0A
music_cmd_play $30, $18, $FF
music_cmd_play $30, $0C, $0A
music_cmd_play $30, $30, $FF
music_cmd_play $30, $0C, $0A
music_cmd_play $30, $0C, $0A
music_cmd_play $30, $30, $2A
music_cmd_end

