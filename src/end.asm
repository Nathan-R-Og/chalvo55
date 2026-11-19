SECTION "Images 8", ROMX[$4000], BANK[$1d]
bank_img_stageTransition2: INCBIN "gfx/stageTransition2.2bpp"
bank_img_worldMap: INCBIN "gfx/worldMap.2bpp"
SECTION "Special Stage", ROMX[$4000], BANK[$1e]
INCLUDE "src/specialStage/specialStage.asm"
SECTION "Boss", ROMX[$4000], BANK[$1f]
INCLUDE "src/stageBoss/stageBoss.asm"