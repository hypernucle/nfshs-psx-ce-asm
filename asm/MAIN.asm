.psx

.include "patches.inc"
.include "func_header.inc"

.include "Base_Vars.asm"

;******************************************************************************

.open "../../original/Need for Speed - High Stakes (USA)/NFS4.EXE", "../../cd/nfshs_ce/NFS4.EXE", 0x80010000-0x800

; Inplaces
.include "NFS_EXE.asm"
.include "NFS_EXE_Debug.asm"

.include "NFS_ExCarSlots_MemMap.asm"
.include "NFS_ExCarSlots.asm"
.include "NFS_ExTrackSlots.asm"

.close

;******************************************************************************
; FRONT.BIN

.open "../../original/Need for Speed - High Stakes (USA)/FRONT.BIN", "../../cd/nfshs_ce/FRONT.BIN", 0x80010000

; Inplaces
.include "FRONT_BIN.asm"
.include "FRONT_BIN_Debug.asm"

.include "FRONT_ExCarSlots.asm"
.include "FRONT_ExTrackSlots.asm"

.close

;******************************************************************************
