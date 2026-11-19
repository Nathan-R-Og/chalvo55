.segment1
music_cmd_tempo $DC
music_cmd_p1sweep $00
music_cmd_p1lenduty $03, $00
music_cmd_fade $00, $05, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $01, $01
music_cmd_p1envvol $03, $00, $00

music_cmd_wait $0C, $0C
music_cmd_wait $18, $18
music_cmd_attack $01, $06
.segment1_loop:
music_cmd_play $3D, $18, $18
music_cmd_wait $18, $18
music_cmd_play $40, $18, $18
music_cmd_wait $18, $18
music_cmd_play $39, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3B, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3D, $18, $18
music_cmd_wait $18, $18
music_cmd_play $40, $18, $18
music_cmd_wait $18, $18
music_cmd_play $39, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3B, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3C, $18, $18
music_cmd_wait $18, $18
music_cmd_play $40, $18, $18
music_cmd_wait $18, $18
music_cmd_play $39, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3B, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3C, $18, $18
music_cmd_wait $18, $18
music_cmd_play $40, $18, $18
music_cmd_wait $18, $18
music_cmd_play $39, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3B, $18, $18
music_cmd_wait $18, $18
music_cmd_jumpto .segment1_loop
music_cmd_end
.segment2:
music_cmd_p1lenduty $03, $00
music_cmd_fade $00, $04, $00
music_cmd_p1envvol $0D, $00, $00

music_cmd_attack $01, $06

music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $02, $02

music_cmd_wait $0C, $0C
.segment2_loop:
music_cmd_play $3D, $18, $18
music_cmd_wait $18, $18
music_cmd_play $40, $18, $18
music_cmd_wait $18, $18
music_cmd_play $39, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3B, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3D, $18, $18
music_cmd_wait $18, $18
music_cmd_play $40, $18, $18
music_cmd_wait $18, $18
music_cmd_play $39, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3B, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3C, $18, $18
music_cmd_wait $18, $18
music_cmd_play $40, $18, $18
music_cmd_wait $18, $18
music_cmd_play $39, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3B, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3C, $18, $18
music_cmd_wait $18, $18
music_cmd_play $40, $18, $18
music_cmd_wait $18, $18
music_cmd_play $39, $18, $18
music_cmd_wait $18, $18
music_cmd_play $3B, $18, $18
music_cmd_wait $18, $18
music_cmd_jumpto .segment2_loop
music_cmd_end
.segment3:

music_cmd_wsetwave Wavetable_5

music_cmd_wunk $40
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $04, $04

music_cmd_wait $0C, $09
.segment3_loop:
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $09
music_cmd_play $10, $0C, $09
music_cmd_play $19, $18, $FF
music_cmd_play $19, $0C, $09
music_cmd_play $19, $0C, $09
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $09
music_cmd_play $10, $0C, $09
music_cmd_play $14, $18, $FF
music_cmd_play $14, $0C, $09
music_cmd_play $14, $0C, $09
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $09
music_cmd_play $10, $0C, $09
music_cmd_play $19, $18, $FF
music_cmd_play $19, $0C, $09
music_cmd_play $19, $0C, $09
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $09
music_cmd_play $10, $0C, $09
music_cmd_play $14, $18, $FF
music_cmd_play $14, $0C, $09
music_cmd_play $14, $0C, $09
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $09
music_cmd_play $10, $0C, $09
music_cmd_play $18, $18, $FF
music_cmd_play $18, $0C, $09
music_cmd_play $18, $0C, $09
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $09
music_cmd_play $10, $0C, $09
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $09
music_cmd_play $13, $0C, $09
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $09
music_cmd_play $10, $0C, $09
music_cmd_play $18, $18, $FF
music_cmd_play $18, $0C, $09
music_cmd_play $18, $0C, $09
music_cmd_play $10, $18, $FF
music_cmd_play $10, $0C, $09
music_cmd_play $10, $0C, $09
music_cmd_play $13, $18, $FF
music_cmd_play $13, $0C, $09
music_cmd_play $13, $0C, $09
music_cmd_jumpto .segment3_loop
music_cmd_end
.segment4:

music_cmd_wait $C0, $C0
music_cmd_end

