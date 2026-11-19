.segment1
music_cmd_tempo $E1
music_cmd_p1sweep $06
music_cmd_p1lenduty $02, $00
music_cmd_fade $00, $00, $00

music_cmd_attack $00, $00

music_cmd_unk $01, $00
music_cmd_unk2 $00
music_cmd_unk3 $04
music_cmd_detune $00
music_cmd_pan $01, $01

music_cmd_wait $0C, $0C

music_cmd_p1envvol $0C, $00, $00

music_cmd_play $3B, $30, $30

music_cmd_p1envvol $09, $00, $00

music_cmd_play $3B, $30, $30

music_cmd_p1envvol $06, $00, $00

music_cmd_play $3B, $30, $30

music_cmd_p1envvol $03, $00, $00

music_cmd_play $3B, $30, $30
music_cmd_end
.segment2:
music_cmd_p1lenduty $02, $00
music_cmd_fade $00, $06, $00

music_cmd_attack $00, $00

music_cmd_unk $01, $00
music_cmd_unk2 $00
music_cmd_unk3 $04
music_cmd_detune $01
music_cmd_pan $02, $02

music_cmd_wait $0C, $0C
music_cmd_wait $0C, $0C

music_cmd_p1envvol $09, $00, $00

music_cmd_play $3B, $30, $30

music_cmd_p1envvol $06, $00, $00

music_cmd_play $3B, $30, $30

music_cmd_p1envvol $03, $00, $00

music_cmd_play $3B, $30, $30

music_cmd_p1envvol $01, $00, $00

music_cmd_play $3B, $30, $30
music_cmd_end
.segment3:

music_cmd_wsetwave Wavetable_10

music_cmd_wunk $60

music_cmd_attack $00, $00

music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $01
music_cmd_pan $04, $04

music_cmd_wait $0C, $0C
music_cmd_end
.segment4:
music_cmd_p1envvol $0D, $00, $00
music_cmd_nunk $DF
music_cmd_fade $00, $07, $00
music_cmd_unk $7A, $01
music_cmd_unk2 $00
music_cmd_unk3 $FA
music_cmd_detune $00
music_cmd_pan $08, $08

music_cmd_wait $0C, $0C
music_cmd_end

