.segment1
music_cmd_tempo $D9
music_cmd_p1sweep $00
music_cmd_p1lenduty $02, $00
music_cmd_fade $00, $00, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $01, $01

music_cmd_wait $0C, $09

music_cmd_p1envvol $0A, $00, $00
.segment1_loop:

music_cmd_play $18, $20, $18
music_cmd_wait $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $20, $18
music_cmd_wait $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $20, $18
music_cmd_wait $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_play $18, $10, $0C
music_cmd_jumpto .segment1_loop
music_cmd_end
.segment2:
music_cmd_p1lenduty $01, $00
music_cmd_fade $00, $03, $00
music_cmd_unk $00, $00
music_cmd_unk2 $00
music_cmd_unk3 $00
music_cmd_detune $00
music_cmd_pan $02, $02

music_cmd_wait $0C, $0C
.segment2_loop:

music_cmd_p1envvol $08, $00, $00

music_cmd_play $2B, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $37, $10, $10
music_cmd_play $2B, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $37, $10, $10
music_cmd_play $2B, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $37, $10, $10
music_cmd_play $2B, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $37, $10, $10
music_cmd_play $2A, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $36, $10, $10
music_cmd_play $2A, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $36, $10, $10
music_cmd_play $2A, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $36, $10, $10
music_cmd_play $2A, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $36, $10, $10
music_cmd_play $29, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $35, $10, $10
music_cmd_play $29, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $35, $10, $10
music_cmd_play $29, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $35, $10, $10
music_cmd_play $29, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $35, $10, $10
music_cmd_play $27, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $33, $10, $10
music_cmd_play $27, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $33, $10, $10
music_cmd_play $27, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $33, $10, $10
music_cmd_play $27, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $33, $10, $10
music_cmd_play $2B, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $37, $10, $10
music_cmd_play $2B, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $37, $10, $10
music_cmd_play $2B, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $37, $10, $10
music_cmd_play $2B, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $37, $10, $10
music_cmd_play $2C, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $38, $10, $10
music_cmd_play $2C, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $38, $10, $10
music_cmd_play $2C, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $38, $10, $10
music_cmd_play $2C, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $38, $10, $10
music_cmd_play $2F, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $3B, $10, $10
music_cmd_play $2F, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $3B, $10, $10
music_cmd_play $2F, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $3B, $10, $10
music_cmd_play $2F, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $3B, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $33, $10, $10
music_cmd_play $36, $10, $10
music_cmd_play $39, $10, $10
music_cmd_play $3C, $10, $10
music_cmd_play $3F, $10, $10
music_cmd_play $42, $10, $10
music_cmd_play $45, $10, $10
music_cmd_play $48, $10, $10
music_cmd_play $4B, $10, $10
music_cmd_play $4E, $10, $10
music_cmd_play $51, $10, $10
music_cmd_jumpto .segment2_loop
music_cmd_end
.segment3:

music_cmd_wsetwave Wavetable_4

music_cmd_wunk $20

music_cmd_attack $00, $0C

music_cmd_unk $02, $00
music_cmd_unk2 $28
music_cmd_unk3 $08
music_cmd_detune $00
music_cmd_pan $04, $04

music_cmd_wait $0C, $0C
.segment3_loop:
music_cmd_play $43, $C0, $C0
music_cmd_play $42, $C0, $C0
music_cmd_play $41, $C0, $C0
music_cmd_play $3F, $C0, $C0
music_cmd_play $43, $C0, $C0
music_cmd_play $44, $C0, $C0
music_cmd_play $47, $C0, $C0
music_cmd_play $48, $C0, $C0
music_cmd_jumpto .segment3_loop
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

music_cmd_wait $0C, $0C
.segment4_loop:
music_cmd_play $30, $20, $20
music_cmd_wait $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $20, $20
music_cmd_wait $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $20, $20
music_cmd_wait $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_play $30, $10, $10
music_cmd_jumpto .segment4_loop
music_cmd_end

