; -----
; Replay_StoringControllerData - player input buffer for replays. You can limit it to get some huge free space.
; 0x4000 gives about 30–32 minutes of replay time in single-player modes and up to 15 minutes of replay time in split-screen mode; the tests were done with players cars in constant driving. 0x6000 – 0x4000 = 8192 free bytes. "padding" with empty space was added around any occupied areas in the code just to be sure.
; 0x80118E50 - buffer start
@StoringControllerData_BufferSize	equ	 0x4000
.org 0x800B4DB0
	slti	 $v0, $v0, @StoringControllerData_BufferSize
.org 0x800B4C3C
	li		 $s0, @StoringControllerData_BufferSize - 0x1
;
.org 0x8011CE60
.area 8096,0

; Camera_gFlags - variety of in-game cameras, including both player & replay cameras.
;
@Exe_HoodCam_gFlags_Pitch				equ	0x01
@Exe_HoodCam_gFlags_Jostling			equ	0x02
@Exe_HoodCam_gFlags_Tracking			equ	0x04
@Exe_HoodCam_gFlags_CheckWalls			equ	0x08
@Exe_HoodCam_gFlags_NoLookBack			equ	0x10
@Exe_HoodCam_gFlags_CheckCollisions		equ	0x20
;
@Exe_HoodCam_gFlags_0x2D	equ	(@Exe_HoodCam_gFlags_Pitch | @Exe_HoodCam_gFlags_Tracking | @Exe_HoodCam_gFlags_CheckWalls | @Exe_HoodCam_gFlags_CheckCollisions)
@Exe_HoodCam_gFlags_0x14	equ	(@Exe_HoodCam_gFlags_Tracking | @Exe_HoodCam_gFlags_NoLookBack)
Exe_HoodCam_gFlags:
; Bumper cam
	.dw		0 ; arm.X
	.dw		26214 ; arm.Y
	.dw		58982 ; arm.Z
	.dw		@Exe_HoodCam_gFlags_Jostling ; flags
; 
	.dw		0
	.dw		26214
	.dw		58982
	.dw		@Exe_HoodCam_gFlags_NoLookBack
; 
	.dw		0
	.dw		75366
	.dw		-314572
	.dw		@Exe_HoodCam_gFlags_0x2D
; 
	.dw		0
	.dw		75366
	.dw		-314572
	.dw		@Exe_HoodCam_gFlags_0x2D
; 
	.dw		0
	.dw		75366
	.dw		-314572
	.dw		@Exe_HoodCam_gFlags_0x2D
; 
	.dw		0
	.dw		131072
	.dw		-393216
	.dw		@Exe_HoodCam_gFlags_0x2D
; 
	.dw		0
	.dw		131072
	.dw		-393216
	.dw		@Exe_HoodCam_gFlags_0x2D
; 
	.dw		0
	.dw		321126
	.dw		-439091
	.dw		@Exe_HoodCam_gFlags_0x2D
; 
	.dw		-114688
	.dw		16384
	.dw		-245760
	.dw		(@Exe_HoodCam_gFlags_Tracking | @Exe_HoodCam_gFlags_CheckWalls + @Exe_HoodCam_gFlags_NoLookBack | @Exe_HoodCam_gFlags_CheckCollisions)
; 
	.dw		0
	.dw		100270
	.dw		268697
	.dw		(@Exe_HoodCam_gFlags_CheckWalls | @Exe_HoodCam_gFlags_NoLookBack | @Exe_HoodCam_gFlags_CheckCollisions)
; 
	.dw		0
	.dw		0
	.dw		0
	.dw		(@Exe_HoodCam_gFlags_Tracking | @Exe_HoodCam_gFlags_CheckWalls + @Exe_HoodCam_gFlags_NoLookBack | @Exe_HoodCam_gFlags_CheckCollisions)
; 
	.dw		0
	.dw		0
	.dw		0
	.dw		@Exe_HoodCam_gFlags_0x14
; 
	.dw		0
	.dw		0
	.dw		0
	.dw		@Exe_HoodCam_gFlags_0x14
; 
	.dw		0
	.dw		983040
	.dw		-131072
	.dw		@Exe_HoodCam_gFlags_0x14
; 
	.dw		0
	.dw		0
	.dw		0
	.dw		@Exe_HoodCam_gFlags_NoLookBack
; 
	.dw		0
	.dw		65536
	.dw		-32702
	.dw		(@Exe_HoodCam_gFlags_Jostling | @Exe_HoodCam_gFlags_NoLookBack)
; 
	.dw		0
	.dw		0
	.dw		0
	.dw		(@Exe_HoodCam_gFlags_CheckWalls | @Exe_HoodCam_gFlags_NoLookBack)
; 
	.dw		0
	.dw		0
	.dw		0
	.dw		@Exe_HoodCam_gFlags_0x14
; 
	.dw		0
	.dw		0
	.dw		0
	.dw		@Exe_HoodCam_gFlags_0x14
; Hood camera
	.dw		0
	.dw		26214
	.dw		58982
	.dw		@Exe_HoodCam_gFlags_Jostling
	
.align 4
	
; Controller real button bindings
@ControlButton_Select       		equ 0x00000001
@ControlButton_DPadUp             	equ 0x00000010
@ControlButton_DPadRight          	equ 0x00000020
@ControlButton_DPadDown           	equ 0x00000040
@ControlButton_DPadLeft           	equ 0x00000080
@ControlButton_L2           		equ 0x00000100
@ControlButton_R2           		equ 0x00000200
@ControlButton_L1           		equ 0x00000400
@ControlButton_R1           		equ 0x00000800
@ControlButton_Triangle             equ 0x00001000
@ControlButton_Circle          		equ 0x00002000
@ControlButton_Cross           		equ 0x00004000
@ControlButton_Square           	equ 0x00008000
@ControlButton_RStickUp             equ 0x00100000
@ControlButton_RStickRight          equ 0x00200000
@ControlButton_RStickDown           equ 0x00400000
@ControlButton_RStickLeft         	equ 0x00800000
@ControlButton_LStickUp             equ 0x10000000
@ControlButton_LStickRight          equ 0x20000000
@ControlButton_LStickDown           equ 0x40000000
@ControlButton_LStickLeft           equ 0x80000000

; Pad Slot 0: NeGcon, Pad Slot 1: Analog, Pad Slot 2: Digital
Front_ControllerLayouts_UIMappings:
; Config A
; #0: TurnLeft
	.dw		 @ControlButton_RStickLeft, @ControlButton_LStickLeft, @ControlButton_DPadLeft
; #1: TurnRight
	.dw		 @ControlButton_RStickRight, @ControlButton_LStickRight, @ControlButton_DPadRight
; #2: Accel	
	.dw		 @ControlButton_Cross, @ControlButton_Cross, @ControlButton_Cross
; #3: Brake
	.dw		 @ControlButton_Square, @ControlButton_Square, @ControlButton_Square
; #4: Handbrake	
	.dw		 @ControlButton_Circle, @ControlButton_Circle, @ControlButton_Circle
; #5: ShiftUp
	.dw		 @ControlButton_DPadUp, @ControlButton_R1, @ControlButton_R1
; #6: ShiftDown
	.dw		 @ControlButton_DPadDown, @ControlButton_R2, @ControlButton_R2
; #7: Camera
	.dw		 @ControlButton_Triangle, @ControlButton_Triangle, @ControlButton_Triangle
; #8: LookBack	
	.dw		 @ControlButton_R1, @ControlButton_L2, @ControlButton_L2
; #9: Horn
	.dw		 @ControlButton_DPadLeft, @ControlButton_DPadUp, @ControlButton_DPadUp
; #10: Siren
	.dw		 @ControlButton_DPadUp, @ControlButton_DPadUp, @ControlButton_DPadUp
; #11: PoliceMenu
	.dw		 @ControlButton_L1, @ControlButton_L1, @ControlButton_L1
; #12: CarReset
	.dw		 @ControlButton_DPadRight, @ControlButton_Select, @ControlButton_Select
; Config B
; #0: TurnLeft
	.dw		 @ControlButton_RStickLeft, @ControlButton_LStickLeft, @ControlButton_DPadLeft
; #1: TurnRight
	.dw		 @ControlButton_RStickRight, @ControlButton_LStickRight, @ControlButton_DPadRight
; #2: Accel
	.dw		 @ControlButton_Cross, @ControlButton_LStickUp, @ControlButton_Square
; #3: Brake
	.dw		 @ControlButton_Square, @ControlButton_LStickDown, @ControlButton_Cross
; #4: Handbrake
	.dw		 @ControlButton_Circle, @ControlButton_Circle, @ControlButton_Circle
; #5: ShiftUp
	.dw		 @ControlButton_DPadUp, @ControlButton_RStickUp, @ControlButton_R1
; #6: ShiftDown
	.dw		 @ControlButton_DPadDown, @ControlButton_RStickDown, @ControlButton_R2
; #7: Camera
	.dw		 @ControlButton_Triangle, @ControlButton_Triangle, @ControlButton_Triangle
; #8: LookBack
	.dw		 @ControlButton_DPadRight, @ControlButton_L2, @ControlButton_L2
; #9: Horn
	.dw		 @ControlButton_DPadLeft, @ControlButton_DPadUp, @ControlButton_DPadUp
; #10: Siren
	.dw		 @ControlButton_DPadUp, @ControlButton_DPadUp, @ControlButton_DPadUp
; #11: PoliceMenu
	.dw		 @ControlButton_L1, @ControlButton_L1, @ControlButton_L1
; #12: CarReset
	.dw		 @ControlButton_R1, @ControlButton_Select, @ControlButton_Select
; Config C
; #0: TurnLeft
	.dw		 @ControlButton_RStickLeft, @ControlButton_LStickLeft, @ControlButton_DPadLeft
; #1: TurnRight
	.dw		 @ControlButton_RStickRight, @ControlButton_LStickRight, @ControlButton_DPadRight
; #2: Accel
	.dw		 @ControlButton_Square, @ControlButton_Cross, @ControlButton_Cross
; #3: Brake
	.dw		 @ControlButton_Cross, @ControlButton_Square, @ControlButton_Square
; #4: Handbrake
	.dw		 @ControlButton_Circle, @ControlButton_Circle, @ControlButton_Circle
; #5: ShiftUp
	.dw		 @ControlButton_DPadUp, @ControlButton_R2, @ControlButton_R2
; #6: ShiftDown
	.dw		 @ControlButton_DPadDown, @ControlButton_L2, @ControlButton_L2
; #7: Camera
	.dw		 @ControlButton_Triangle, @ControlButton_Triangle, @ControlButton_Triangle
; #8: LookBack
	.dw		 @ControlButton_R1, @ControlButton_R1, @ControlButton_R1
; #9: Horn	
	.dw		 @ControlButton_DPadLeft, @ControlButton_DPadUp, @ControlButton_DPadUp
; #10: Siren
	.dw		 @ControlButton_DPadUp, @ControlButton_DPadUp, @ControlButton_DPadUp
; #11: PoliceMenu
	.dw		 @ControlButton_L1, @ControlButton_L1, @ControlButton_L1
; #12: CarReset
	.dw		 @ControlButton_DPadRight, @ControlButton_Select, @ControlButton_Select
; Config D
; #0: TurnLeft
	.dw		 @ControlButton_RStickLeft, @ControlButton_LStickLeft, @ControlButton_DPadLeft
; #1: TurnRight
	.dw		 @ControlButton_RStickRight, @ControlButton_LStickRight, @ControlButton_DPadRight
; #2: Accel
	.dw		 @ControlButton_Cross, @ControlButton_R2, @ControlButton_R2
; #3: Brake
	.dw		 @ControlButton_Square, @ControlButton_L2, @ControlButton_L2
; #4: Handbrake
	.dw		 @ControlButton_Circle, @ControlButton_Circle, @ControlButton_Circle
; #5: ShiftUp
	.dw		 @ControlButton_DPadUp, @ControlButton_Square, @ControlButton_Square
; #6: ShiftDown
	.dw		 @ControlButton_DPadDown, @ControlButton_Cross, @ControlButton_Cross
; #7: Camera
	.dw		 @ControlButton_Triangle, @ControlButton_R1, @ControlButton_R1
; #8: LookBack
	.dw		 @ControlButton_R1, @ControlButton_Triangle, @ControlButton_Triangle
; #9: Horn
	.dw		 @ControlButton_DPadLeft, @ControlButton_DPadUp, @ControlButton_DPadUp
; #10: Siren
	.dw		 @ControlButton_DPadUp, @ControlButton_DPadUp, @ControlButton_DPadUp
; #11: PoliceMenu
	.dw		 @ControlButton_L1, @ControlButton_L1, @ControlButton_L1
; #12: CarReset
	.dw		 @ControlButton_DPadRight, @ControlButton_Select, @ControlButton_Select
 
.align 4
	
@ControllerLayouts_UITextLocations_AlignLeft		equ	0x0
@ControllerLayouts_UITextLocations_AlignRight		equ	0x1
Front_ControllerLayouts_UITextLocations:
; {X, Y, text ID, directionFlag, 0x0x0}
	.dh		 335, 29, 571, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 335, 85, 544, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 365, 29, 570, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 365, 85, 569, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 335, 29, 570, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 365, 29, 569, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 365, 85, 571, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 150, 140, 559, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 150, 148, 560, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 150, 160, 556, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 150, 200, 557, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 232, 210, 555, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 277, 210, 553, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 140, 548, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 148, 549, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 160, 551, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 200, 565, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 180, 558, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 140, 558, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 208, 549, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 160, 565, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 200, 548, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 180, 551, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 180, 565, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 354, 200, 558, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 335, 85, 568, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 375, 29, 544, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 226, 212, 555, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 283, 212, 553, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 228, 127, 555, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 281, 127, 553, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 210, 212, 573, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 210, 204, 575, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 210, 212, 574, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 210, 220, 565, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 210, 206, 577, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 301, 212, 573, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 301, 212, 576, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 301, 220, 568, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 147, 140, 558, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 147, 180, 566, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 147, 188, 546, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 357, 190, 559, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 357, 198, 560, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 330, 33, 544, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 370, 33, 572, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 370, 33, 554, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 148, 143, 567, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 148, 183, 568, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 148, 163, 559, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 148, 171, 560, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 148, 203, 555, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 148, 203, 571, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 353, 183, 558, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 353, 203, 565, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 353, 203, 558, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 353, 183, 565, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 353, 143, 548, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 353, 151, 549, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 353, 163, 551, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 195, 217, 553, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 352, 20, 571, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 352, 20, 555, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 326, 20, 544, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 326, 54, 566, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 326, 54, 558, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 326, 68, 546, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 352, 54, 548, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 352, 68, 549, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 326, 90, 558, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 326, 90, 545, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 326, 104, 546, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 352, 90, 551, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
	.dh		 156, 146, 567, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 156, 159, 568, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 156, 170, 559, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 156, 178, 560, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 156, 189, 555, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 156, 189, 571, @ControllerLayouts_UITextLocations_AlignRight, 0x0
	.dh		 162, 207, 553, @ControllerLayouts_UITextLocations_AlignRight, 0x0
; Config D specific text locs
ControllerLayouts_Text_LookBehind_Type1_D: 
	.dh		 354, 140, 571, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
ControllerLayouts_Text_PoliceMenu_Type3_D: 
	.dh		 335, 85, 544, @ControllerLayouts_UITextLocations_AlignRight, 0x0
ControllerLayouts_Text_ShiftDown_Type3_D: 
	.dh		 354, 180, 570, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
ControllerLayouts_Text_ShiftUp_Type3_D: 
	.dh		 354, 200, 569, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
ControllerLayouts_Text_Horn_Type3_D: 
	.dh		 150, 140, 559, @ControllerLayouts_UITextLocations_AlignRight, 0x0
ControllerLayouts_Text_HighBeams_Type3_D: 
	.dh		 150, 148, 560, @ControllerLayouts_UITextLocations_AlignRight, 0x0
ControllerLayouts_Text_SteerLeft_Type3_D: 
	.dh		 150, 160, 556, @ControllerLayouts_UITextLocations_AlignRight, 0x0
ControllerLayouts_Text_SteerRight_Type3_D: 
	.dh		 150, 200, 557, @ControllerLayouts_UITextLocations_AlignRight, 0x0
ControllerLayouts_Text_Reset_Type3_D: 
	.dh		 232, 210, 555, @ControllerLayouts_UITextLocations_AlignRight, 0x0
ControllerLayouts_Text_Pause_Type3_D: 
	.dh		 277, 210, 553, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
ControllerLayouts_Text_Cameras_Type3_D: 
	.dh		 365, 85, 548, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
ControllerLayouts_Text_DisplayOff_Type3_D: 
	.dh		 365, 94, 549, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
ControllerLayouts_Text_HandBrake_Type3_D: 
	.dh		 354, 160, 551, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
ControllerLayouts_Text_BrakeReverse_Type3_D: 
	.dh		 335, 29, 565, @ControllerLayouts_UITextLocations_AlignRight, 0x0
ControllerLayouts_Text_Accelerate_Type3_D: 
	.dh		 365, 29, 558, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
ControllerLayouts_Text_Reset_Type4_D: ; extra
	.dh		 226, 212, 555, @ControllerLayouts_UITextLocations_AlignRight, 0x0
ControllerLayouts_Text_Reset_Type5_D: 
	.dh		 228, 127, 555, @ControllerLayouts_UITextLocations_AlignRight, 0x0
ControllerLayouts_Text_Pause_Type5_D: 
	.dh		 281, 127, 553, @ControllerLayouts_UITextLocations_AlignLeft, 0x0
ControllerLayouts_Text_Steer_Type5_D: 
	.dh		 210, 212, 573, @ControllerLayouts_UITextLocations_AlignRight, 0x0

.align 	 4

; GameSetup_gCarNames - a list of car model names in slot order. 4 chars separated by a zero byte.
Exe_CarSlots_ModelNames:
; Player cars
	.ascii "MSLK",0
	.ascii "BMWZ",0
	.ascii "HSVT",0
	.ascii "FORD",0
	.ascii "CMRO",0
	.ascii "TRAM",0
	.ascii "ADB7",0
	.ascii "JXKR",0
	.ascii "BMWM",0
	.ascii "CORV",0
	.ascii "F550",0
	.ascii "P993",0
	.ascii "F375",0
	.ascii "DIAB",0
	.ascii "MCLK",0
	.ascii "MCF1",0

	.ascii "NSKY",0
	.ascii "BNS3",0
	.ascii "BNS3",0
	.ascii "BNS3",0
	.ascii "BNS3",0
	.ascii "BNS3",0
	.ascii "BNS3",0
	.ascii "BNS3",0
; Player bonus cars
	.ascii "X993",0
	.ascii "X375",0
	.ascii "XCF1",0

	.ascii "PSKY",0
	.ascii "PSKY",0

	.ascii "BNS1",0
	.ascii "BNS2",0
	.ascii "BNS2",0

	.ascii "BNS2",0
; Cop cars
	.ascii "CCPR",0
	.ascii "CHSV",0
	.ascii "CBMW",0
	.ascii "CCOV",0
	.ascii "CCMR",0
	.ascii "CDBL",0

	.ascii "CCPR",0
; Helicopter
	.ascii "CHOP",0
; Traffic cars
	.ascii "GUAT",0
	.ascii "BMW5",0
	.ascii "MERC",0
	.ascii "WOLW",0
	.ascii "SBUS",0
	.ascii "SAND",0
	.ascii "RIAT",0
	.ascii "ARMY",0
	.ascii "COMC",0
	.ascii "TON1",0
	.ascii "TON2",0
	.ascii "VAN" ,0,0
	.ascii "BEEP",0
	.ascii "PKUP",0
	.ascii "PKUP",0
	.ascii "F500",0
	.ascii "CUCA",0
	.ascii "TAXI",0
	.ascii "TBUS",0
	.ascii "LOGT",0
	.ascii "CBUS",0
; End of the list
	.ascii "BAD!",0
	
.align	4
	
; R3DCar_SignalBrakeFlare - byte values for each car slot by ID. Traffic cars are not included here.
Exe_CarSlots_SignalBrakeFlare:
	.db	00 ; MSLK
	.db	00 ; BMWZ
	.db	00 ; HSVT
	.db	00 ; FORD
	.db	00 ; CMRO
	.db	03 ; TRAM
	.db	00 ; ADB7
	.db	00 ; JXKR
	.db	00 ; BMWM
	.db	03 ; CORV
	.db	01 ; F550
	.db	00 ; P993
	.db	01 ; F375
	.db	00 ; DIAB
	.db	00 ; MCLK
	.db	00 ; MCF1
	
	.db	00 ; NSKY
	.db	00 ; BNS3
	.db	00 ; BNS3
	.db	00 ; BNS3
	.db	00 ; BNS3
	.db	00 ; BNS3
	.db	00 ; BNS3
	.db	00 ; BNS3

	.db	00 ; X993
	.db	00 ; X375
	.db	03 ; XCF1
	
	.db	00 ; PSKY
	.db	00 ; PSKY
	
	.db	03 ; BNS1
	.db	02 ; BNS2
	.db	00 ; BNS2
	
	.db	00 ; BNS2
	
	.db	00 ; CCPR
	.db	00 ; CHSV
	.db	00 ; CBMW
	.db	00 ; CCOV
	.db	00 ; CCMR
	.db	00 ; CDBL
	
	.db	00 ; CCPR
	
.align	4
	
; R3DCar_RecessedLight - byte values for each car slot by ID. Traffic cars are not included here.
Exe_CarSlots_RecessedLight:
	.db	00 ; MSLK
	.db	00 ; BMWZ
	.db	00 ; HSVT
	.db	00 ; FORD
	.db	00 ; CMRO
	.db	00 ; TRAM
	.db	01 ; ADB7
	.db	00 ; JXKR
	.db	00 ; BMWM
	.db	00 ; CORV
	.db	01 ; F550
	.db	00 ; P993
	.db	01 ; F375
	.db	00 ; DIAB
	.db	00 ; MCLK
	.db	01 ; MCF1
	
	.db	00 ; NSKY
	.db	00 ; BNS3
	.db	00 ; BNS3
	.db	00 ; BNS3
	.db	00 ; BNS3
	.db	00 ; BNS3
	.db	00 ; BNS3
	.db	00 ; BNS3
	
	.db	00 ; X993
	.db	00 ; X375
	.db	00 ; XCF1
	
	.db	00 ; PSKY
	.db	00 ; PSKY
	
	.db	00 ; BNS1
	.db	00 ; BNS2
	.db	00 ; BNS2
	
	.db	00 ; BNS2
	
	.db	00 ; CCPR
	.db	00 ; CHSV
	.db	00 ; CBMW
	.db	00 ; CCOV
	.db	00 ; CCMR
	.db	00 ; CDBL
	
	.db	00 ; CCPR
	
.align	4
	
; R3DCar_ForceDriveSide - byte values for each car slot by ID. Traffic cars are not included here.
; 0x00 for a left-side, 0x01 is for a right-side and 0xFF keeps the track slot value.
@DriveSide_TrackDef		equ		0xFF
@DriveSide_Left			equ		0x00
@DriveSide_Right		equ		0x01
Exe_CarSlots_ForceDriveSide:
	.db	@DriveSide_TrackDef 	; MSLK
	.db	@DriveSide_TrackDef 	; BMWZ
	.db	@DriveSide_Right 	; HSVT
	.db	@DriveSide_Right 	; FORD
	.db	@DriveSide_TrackDef 	; CMRO
	.db	@DriveSide_TrackDef 	; TRAM
	.db	@DriveSide_TrackDef 	; ADB7
	.db	@DriveSide_TrackDef 	; JXKR
	.db	@DriveSide_TrackDef 	; BMWM
	.db	@DriveSide_TrackDef 	; CORV
	.db	@DriveSide_TrackDef 	; F550
	.db	@DriveSide_TrackDef 	; P993
	.db	@DriveSide_Left 		; F375
	.db	@DriveSide_TrackDef 	; DIAB
	.db	@DriveSide_TrackDef 	; MCLK
	.db	@DriveSide_TrackDef 	; MCF1
	
	.db	@DriveSide_Right 	; NSKY
	.db	@DriveSide_TrackDef 	; BNS3
	.db	@DriveSide_TrackDef 	; BNS3
	.db	@DriveSide_TrackDef 	; BNS3
	.db	@DriveSide_TrackDef 	; BNS3
	.db	@DriveSide_TrackDef 	; BNS3
	.db	@DriveSide_TrackDef 	; BNS3
	.db	@DriveSide_TrackDef 	; BNS3
	
	.db	@DriveSide_TrackDef 	; X993
	.db	@DriveSide_Right 	; X375
	.db	@DriveSide_TrackDef 	; XCF1
	
	.db	@DriveSide_Right 	; PSKY
	.db	@DriveSide_TrackDef 	; PSKY
	
	.db	@DriveSide_TrackDef 	; BNS1
	.db	@DriveSide_TrackDef 	; BNS2
	.db	@DriveSide_TrackDef 	; BNS2
	
	.db	@DriveSide_TrackDef 	; BNS2
	
	.db	@DriveSide_TrackDef 	; CCPR
	.db	@DriveSide_Right 	; CHSV
	.db	@DriveSide_TrackDef 	; CBMW
	.db	@DriveSide_TrackDef 	; CCOV
	.db	@DriveSide_TrackDef 	; CCMR
	.db	@DriveSide_TrackDef 	; CDBL
	
	.db	@DriveSide_TrackDef 	; CCPR

.align	4
	
; R3DCar_DamageSpoiler - byte values for each car slot by ID. Traffic cars are not included here.
Exe_CarSlots_DamageSpoiler:
	.db	0x00 ; MSLK
	.db	0x00 ; BMWZ
	.db	0x00 ; HSVT
	.db	0x00 ; FORD
	.db	0x80 ; CMRO
	.db	0x80 ; TRAM
	.db	0x00 ; ADB7
	.db	0x00 ; JXKR
	.db	0x00 ; BMWM
	.db	0x00 ; CORV
	.db	0x00 ; F550
	.db	0x81 ; P993
	.db	0x00 ; F375
	.db	0x00 ; DIAB
	.db	0x00 ; MCLK
	.db	0x00 ; MCF1
	
	.db	0x00 ; NSKY
	.db	0x00 ; BNS3
	.db	0x00 ; BNS3
	.db	0x00 ; BNS3
	.db	0x00 ; BNS3
	.db	0x00 ; BNS3
	.db	0x00 ; BNS3
	.db	0x00 ; BNS3
	
	.db	0x81 ; X993
	.db	0x00 ; X375
	.db	0x00 ; XCF1
	
	.db	0x00 ; PSKY
	.db	0x00 ; PSKY
	
	.db	0x00 ; BNS1
	.db	0x00 ; BNS2
	.db	0x00 ; BNS2
	
	.db	0x00 ; BNS2
	
	.db	0x00 ; CCPR
	.db	0x00 ; CHSV
	.db	0x00 ; CBMW
	.db	0x00 ; CCOV
	.db	0x81 ; CCMR
	.db	0x00 ; CDBL
	
	.db	0x00 ; CCPR

.align	4
	
; R3DCar_EnvMap -
; eScaleX + eScaleY + rideHeight + upgradeHeight = 0x10 per car slot
@Exe_CarSlots_EnvMap_Size	equ		CSlots_Count_Total * 0x10
Exe_CarSlots_EnvMap:
	.fill	@Exe_CarSlots_EnvMap_Size

.align	4
	
; CopTuningInfo - 4 int values (fp q16.16) for each cop car slot by ID.
; Always the same for all car slots in the original game.
; mph values
@CSlots_CopTuningInfo_Def_RoundVal					equ		(65536.0)
@CSlots_CopTuningInfo_Def_RegularCopAccMultiplier	equ		(int(round(1.0 		* @CSlots_CopTuningInfo_Def_RoundVal)))
@CSlots_CopTuningInfo_Def_SuperCopAccMultiplier		equ		(int(round(1.2 		* @CSlots_CopTuningInfo_Def_RoundVal)))
@CSlots_CopTuningInfo_Def_RegularCopTopSpeedCap		equ		(int(round(97.77777 * @CSlots_CopTuningInfo_Def_RoundVal)))
@CSlots_CopTuningInfo_Def_SuperCopTopSpeedCap		equ		(int(round(97.77777 * @CSlots_CopTuningInfo_Def_RoundVal)))
Exe_CarSlots_CopTuningInfo:
; CCPR
	.dw	@CSlots_CopTuningInfo_Def_RegularCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_SuperCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_RegularCopTopSpeedCap
	.dw	@CSlots_CopTuningInfo_Def_SuperCopTopSpeedCap
; CHSV
	.dw	@CSlots_CopTuningInfo_Def_RegularCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_SuperCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_RegularCopTopSpeedCap
	.dw	@CSlots_CopTuningInfo_Def_SuperCopTopSpeedCap
; CBMW
	.dw	@CSlots_CopTuningInfo_Def_RegularCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_SuperCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_RegularCopTopSpeedCap
	.dw	@CSlots_CopTuningInfo_Def_SuperCopTopSpeedCap
; CCOV
	.dw	@CSlots_CopTuningInfo_Def_RegularCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_SuperCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_RegularCopTopSpeedCap
	.dw	@CSlots_CopTuningInfo_Def_SuperCopTopSpeedCap
; CCMR
	.dw	@CSlots_CopTuningInfo_Def_RegularCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_SuperCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_RegularCopTopSpeedCap
	.dw	@CSlots_CopTuningInfo_Def_SuperCopTopSpeedCap
; CDBL
	.dw	@CSlots_CopTuningInfo_Def_RegularCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_SuperCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_RegularCopTopSpeedCap
	.dw	@CSlots_CopTuningInfo_Def_SuperCopTopSpeedCap

; CCPR
	.dw	@CSlots_CopTuningInfo_Def_RegularCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_SuperCopAccMultiplier
	.dw	@CSlots_CopTuningInfo_Def_RegularCopTopSpeedCap
	.dw	@CSlots_CopTuningInfo_Def_SuperCopTopSpeedCap
	
.align	4
	
; CopCarTypeLights - 1 byte value for each cop car slot by ID, related to Night_gCopCountryLightTbl.
; 0 = red/blue for any country, 1 = by track country: 0 blue/blue, 1 red/red, 2 blue/blue, 3 red/blue, 4 red/blue
Exe_CarSlots_CopModelLights:
	.db 0x00 ; CCPR
	.db 0x00 ; CHSV
	.db 0x01 ; CBMW
	.db 0x00 ; CCOV
	.db 0x01 ; CCMR
	.db 0x01 ; CDBL
	.db 0x00 ; 0x27

.align	4
	
; R3DCar_CopIndex - 5 byte values for each cop car slot by ID. 
; ID is related to the Track country ID (not the R3DCar_CopCountry).
; Also must be tied to the R3DCar_FlareCopSirenType.
Exe_CarSlots_CopSkinIndex:
; CCPR
	.db 0x00	
	.db 0x00	
	.db 0x00	
	.db 0x00	
	.db 0x00	
; CHSV
	.db 0x01	
	.db 0x01	
	.db 0x01	
	.db 0x01	
	.db 0x01	
; CBMW
	.db 0x02	
	.db 0x03	
	.db 0x04	
	.db 0x05	
	.db 0x05
; CCOV
	.db 0x06	
	.db 0x06	
	.db 0x06	
	.db 0x06	
	.db 0x06
; CCMR
	.db 0x07	
	.db 0x08	
	.db 0x09	
	.db 0x09	
	.db 0x09
; CDBL
	.db 0x0A	
	.db 0x0B	
	.db 0x0C	
	.db 0x0D	
	.db 0x0E

; CCPR
	.db 0x00	
	.db 0x00	
	.db 0x00	
	.db 0x00	
	.db 0x00		
	
.align	4
	
; R3DCar_FlareCopSirenType - byte values tied to R3DCar_CopIndex, track country ID (by 6 shorts each) and Flare_gType.
; Not sure if it's necessary to include it here for a car slot expansion
@CSlots_FlareCopSirenType_Red	equ		0x07
@CSlots_FlareCopSirenType_Blue	equ		0x09
Exe_CarSlots_FlareCopSirenType:
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Red
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Blue
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Blue
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Blue
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Blue
	.dh 0000
;
	.dh 0000
	.dh 0000
	.dh 0000
	.db @CSlots_FlareCopSirenType_Red
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Blue
	.db @CSlots_FlareCopSirenType_Red
	.dh 0000
	
.align	4

; R3DCar_CopCountry - char value represents the country skin prefix in the game files folder.
; Each entry ID is related to the Track country ID.
Exe_CarSlots_CopCountry:
	.ascii "c"
	.ascii "c"
	.ascii "b"
	.ascii "f"
	.ascii "g"
	.ascii "a"
	.ascii "c"
	.ascii "b"
	.ascii "f"
	.ascii "g"
	.ascii "b"
	.ascii "f"
	.ascii "g"
	.ascii "a"
	.ascii "u"
	
.align	4
	
; Cars_topSpeedCap - int values for each car slot by ID. Cop and Traffic is cars are not included here.
; Used by AI drivers.
Exe_CarSlots_TopSpeedCap:
	.dw	0x003EAB85 ; MSLK 
	.dw	0x003C0000 ; BMWZ
	.dw	0x00470000 ; HSVT
	.dw	0x00460000 ; FORD
	.dw	0x00471C28 ; CMRO 
	.dw	0x0046AB85 ; TRAM 
	.dw	0x0049547A ; ADB7 
	.dw	0x0044E3D7 ; JXKR 
	.dw	0x0045547A ; BMWM 
	.dw	0x004DC7AE ; CORV 
	.dw	0x00523851 ; F550
	.dw	0x0052AB85 ; P993 
	.dw	0x005870A3 ; F375 
	.dw	0x005CE3D7 ; DIAB 
	.dw	0x0058E3D7 ; MCLK 
	.dw	0x0063FD70 ; MCF1 
	
	.dw	0x00523851 ; NSKY
	.dw	0x00523851 ; BNS3
	.dw	0x00523851 ; BNS3
	.dw	0x00523851 ; BNS3
	.dw	0x00523851 ; BNS3
	.dw	0x00523851 ; BNS3
	.dw	0x00523851 ; BNS3
	.dw	0x00523851 ; BNS3
	
	.dw	0x006F0000 ; X993 
	.dw	0x006F0000 ; X375
	.dw	0x006F0000 ; XCF1
	
	.dw	0x006F0000 ; PSKY
	.dw	0x006F0000 ; PSKY
	
	.dw	0x006F0000 ; BNS1
	.dw	0x006F0000 ; BNS2
	.dw	0x006F0000 ; BNS2
	
	.dw	0x006F0000 ; BNS2
	
.align	4
	
; AITune_AccelerationScale - int values for each car slot by ID. These are always the same in the original game. It doesn't include cop cars or traffic.
@Exe_CarSlots_AccelerationScale_Def		equ		0x00010000
Exe_CarSlots_AccelerationScale:
	.dw	@Exe_CarSlots_AccelerationScale_Def ; MSLK 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BMWZ
	.dw	@Exe_CarSlots_AccelerationScale_Def ; HSVT
	.dw	@Exe_CarSlots_AccelerationScale_Def ; FORD
	.dw	@Exe_CarSlots_AccelerationScale_Def ; CMRO 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; TRAM 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; ADB7 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; JXKR 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BMWM 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; CORV 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; F550
	.dw	@Exe_CarSlots_AccelerationScale_Def ; P993 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; F375 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; DIAB 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; MCLK 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; MCF1 
	
	.dw	@Exe_CarSlots_AccelerationScale_Def ; NSKY
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BNS3
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BNS3
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BNS3
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BNS3
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BNS3
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BNS3
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BNS3
	
	.dw	@Exe_CarSlots_AccelerationScale_Def ; X993 
	.dw	@Exe_CarSlots_AccelerationScale_Def ; X375
	.dw	@Exe_CarSlots_AccelerationScale_Def ; XCF1
	
	.dw	@Exe_CarSlots_AccelerationScale_Def ; PSKY
	.dw	@Exe_CarSlots_AccelerationScale_Def ; PSKY
	
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BNS1
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BNS2
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BNS2
	
	.dw	@Exe_CarSlots_AccelerationScale_Def ; BNS2
	
.align	4
	
; Tachometer textures map, day / night variations.
; Part 1 - the texture names itself
; Day
@Exe_CSlots_Tach_MSLK_Day:
	.ascii "tslk"
	.fill	4
@Exe_CSlots_Tach_BMWZ_Day:
	.ascii "tbz3"
	.fill	4
@Exe_CSlots_Tach_HSVT_Day:
	.ascii "thsv"
	.fill	4
@Exe_CSlots_Tach_FORD_Day:
	.ascii "tfor"
	.fill	4
@Exe_CSlots_Tach_CMRO_Day:
	.ascii "tz28"
	.fill	4
@Exe_CSlots_Tach_TRAM_Day:
	.ascii "ttra"
	.fill	4
@Exe_CSlots_Tach_ADB7_Day:
	.ascii "tdb7"
	.fill	4
@Exe_CSlots_Tach_JXKR_Day:
	.ascii "txkr"
	.fill	4
@Exe_CSlots_Tach_BMWM_Day:
	.ascii "ttm5"
	.fill	4
@Exe_CSlots_Tach_CORV_Day:
	.ascii "tvet"
	.fill	4
@Exe_CSlots_Tach_F550_Day:
	.ascii "t550"
	.fill	4
@Exe_CSlots_Tach_P993_Day:
	.ascii "t911"
	.fill	4
@Exe_CSlots_Tach_F375_Day:
	.ascii "tf50"
	.fill	4
@Exe_CSlots_Tach_DIAB_Day:
	.ascii "tdsv"
	.fill	4
@Exe_CSlots_Tach_MCLK_Day:
	.ascii "tclk"
	.fill	4
@Exe_CSlots_Tach_MCF1_Day:
	.ascii "tmcf"
	.fill	4
@Exe_CSlots_Tach_BonusNFS_Day:
	.ascii "tbon"
	.fill	4
@Exe_CSlots_Tach_CCPR_Day:
	.ascii "tcap"
	.fill	4
; New
@Exe_CSlots_Tach_NSKY_Day:
	.ascii "tsky"
	.fill	4
@Exe_CSlots_Tach_MHRT_Day:
	.ascii "tmhr"
	.fill	4
; Night
; DIAB and MCLK re-using their Day variants
@Exe_CSlots_Tach_MSLK_Night:
	.ascii "nslk"
	.fill	4
@Exe_CSlots_Tach_BMWZ_Night:
	.ascii "nbz3"
	.fill	4
@Exe_CSlots_Tach_HSVT_Night:
	.ascii "nhsv"
	.fill	4
@Exe_CSlots_Tach_FORD_Night:
	.ascii "nfor"
	.fill	4
@Exe_CSlots_Tach_CMRO_Night:
	.ascii "nz28"
	.fill	4
@Exe_CSlots_Tach_TRAM_Night:
	.ascii "ntra"
	.fill	4
@Exe_CSlots_Tach_ADB7_Night:
	.ascii "ndb7"
	.fill	4
@Exe_CSlots_Tach_JXKR_Night:
	.ascii "nxkr"
	.fill	4
@Exe_CSlots_Tach_BMWM_Night:
	.ascii "nnm5"
	.fill	4
@Exe_CSlots_Tach_CORV_Night:
	.ascii "nvet"
	.fill	4
@Exe_CSlots_Tach_F550_Night:
	.ascii "n550"
	.fill	4
@Exe_CSlots_Tach_P993_Night:
	.ascii "n911"
	.fill	4
@Exe_CSlots_Tach_F375_Night:
	.ascii "nf50"
	.fill	4
@Exe_CSlots_Tach_MCF1_Night:
	.ascii "nmcf"
	.fill	4
@Exe_CSlots_Tach_BonusNFS_Night:
	.ascii "nbon"
	.fill	4
@Exe_CSlots_Tach_CCPR_Night:
	.ascii "ncap"
	.fill	4
; New
@Exe_CSlots_Tach_NSKY_Night:
	.ascii "tsky"
	.fill	4
@Exe_CSlots_Tach_MHRT_Night:
	.ascii "tmhr"
	.fill	4
; Part 2 - address map. Follows the car slot order. Day and Night entry count must be equal
; Day
Exe_CSlots_Tach_DayStart:
	.dw		@Exe_CSlots_Tach_MSLK_Day
	.dw		@Exe_CSlots_Tach_BMWZ_Day
	.dw		@Exe_CSlots_Tach_HSVT_Day
	.dw		@Exe_CSlots_Tach_FORD_Day
	.dw		@Exe_CSlots_Tach_CMRO_Day
	.dw		@Exe_CSlots_Tach_TRAM_Day
	.dw		@Exe_CSlots_Tach_ADB7_Day
	.dw		@Exe_CSlots_Tach_JXKR_Day
	.dw		@Exe_CSlots_Tach_BMWM_Day
	.dw		@Exe_CSlots_Tach_CORV_Day
	.dw		@Exe_CSlots_Tach_F550_Day
	.dw		@Exe_CSlots_Tach_P993_Day
	.dw		@Exe_CSlots_Tach_F375_Day
	.dw		@Exe_CSlots_Tach_DIAB_Day
	.dw		@Exe_CSlots_Tach_MCLK_Day
	.dw		@Exe_CSlots_Tach_MCF1_Day
	
	.dw		@Exe_CSlots_Tach_NSKY_Day
	.dw		@Exe_CSlots_Tach_NSKY_Day
	.dw		@Exe_CSlots_Tach_NSKY_Day
	.dw		@Exe_CSlots_Tach_NSKY_Day
	.dw		@Exe_CSlots_Tach_NSKY_Day
	.dw		@Exe_CSlots_Tach_NSKY_Day
	.dw		@Exe_CSlots_Tach_NSKY_Day
	.dw		@Exe_CSlots_Tach_NSKY_Day
	
	.dw		@Exe_CSlots_Tach_P993_Day
	.dw		@Exe_CSlots_Tach_MHRT_Day
	.dw		@Exe_CSlots_Tach_CORV_Day
	
	.dw		@Exe_CSlots_Tach_NSKY_Day
	.dw		@Exe_CSlots_Tach_NSKY_Day
	
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	
	.dw		@Exe_CSlots_Tach_CCPR_Day
	.dw		@Exe_CSlots_Tach_HSVT_Day
	.dw		@Exe_CSlots_Tach_BMWM_Day
	.dw		@Exe_CSlots_Tach_CORV_Day
	.dw		@Exe_CSlots_Tach_P993_Day
	.dw		@Exe_CSlots_Tach_DIAB_Day
	
	.dw		@Exe_CSlots_Tach_CCPR_Day
	
	.dw		@Exe_CSlots_Tach_BonusNFS_Day ; Helicopter
	.dw		@Exe_CSlots_Tach_BonusNFS_Day ; traffic
	.dw		@Exe_CSlots_Tach_BonusNFS_Day 
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	.dw		@Exe_CSlots_Tach_BonusNFS_Day 
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	.dw		@Exe_CSlots_Tach_BonusNFS_Day 
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	.dw		@Exe_CSlots_Tach_BonusNFS_Day 
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	.dw		@Exe_CSlots_Tach_BonusNFS_Day 
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	.dw		@Exe_CSlots_Tach_BonusNFS_Day 
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	.dw		@Exe_CSlots_Tach_BonusNFS_Day 
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	.dw		@Exe_CSlots_Tach_BonusNFS_Day 
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	.dw		@Exe_CSlots_Tach_BonusNFS_Day 
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
	.dw		@Exe_CSlots_Tach_BonusNFS_Day 
	.dw		@Exe_CSlots_Tach_BonusNFS_Day
;
	
; Night
; DIAB and MCLK re-using their Day variants
Exe_CSlots_Tach_NightStart:
	.dw		@Exe_CSlots_Tach_MSLK_Night
	.dw		@Exe_CSlots_Tach_BMWZ_Night
	.dw		@Exe_CSlots_Tach_HSVT_Night
	.dw		@Exe_CSlots_Tach_FORD_Night
	.dw		@Exe_CSlots_Tach_CMRO_Night
	.dw		@Exe_CSlots_Tach_TRAM_Night
	.dw		@Exe_CSlots_Tach_ADB7_Night
	.dw		@Exe_CSlots_Tach_JXKR_Night
	.dw		@Exe_CSlots_Tach_BMWM_Night
	.dw		@Exe_CSlots_Tach_CORV_Night
	.dw		@Exe_CSlots_Tach_F550_Night
	.dw		@Exe_CSlots_Tach_P993_Night
	.dw		@Exe_CSlots_Tach_F375_Night
	.dw		@Exe_CSlots_Tach_DIAB_Day
	.dw		@Exe_CSlots_Tach_MCLK_Day
	.dw		@Exe_CSlots_Tach_MCF1_Night
	
	.dw		@Exe_CSlots_Tach_NSKY_Night
	.dw		@Exe_CSlots_Tach_NSKY_Night
	.dw		@Exe_CSlots_Tach_NSKY_Night
	.dw		@Exe_CSlots_Tach_NSKY_Night
	.dw		@Exe_CSlots_Tach_NSKY_Night
	.dw		@Exe_CSlots_Tach_NSKY_Night
	.dw		@Exe_CSlots_Tach_NSKY_Night
	.dw		@Exe_CSlots_Tach_NSKY_Night
	
	.dw		@Exe_CSlots_Tach_P993_Night
	.dw		@Exe_CSlots_Tach_MHRT_Night
	.dw		@Exe_CSlots_Tach_CORV_Night
	
	.dw		@Exe_CSlots_Tach_NSKY_Night
	.dw		@Exe_CSlots_Tach_NSKY_Night
	
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	
	.dw		@Exe_CSlots_Tach_CCPR_Night
	.dw		@Exe_CSlots_Tach_HSVT_Night
	.dw		@Exe_CSlots_Tach_BMWM_Night
	.dw		@Exe_CSlots_Tach_CORV_Night
	.dw		@Exe_CSlots_Tach_P993_Night
	.dw		@Exe_CSlots_Tach_DIAB_Day
	
	.dw		@Exe_CSlots_Tach_CCPR_Night
	
	.dw		@Exe_CSlots_Tach_BonusNFS_Night ; Helicopter
	.dw		@Exe_CSlots_Tach_BonusNFS_Night ; Traffic
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
	.dw		@Exe_CSlots_Tach_BonusNFS_Night
;
Exe_CSlots_Tach_MemListEnd:
	
.align	4
	
; CarIO_LicensePlate, various car license plate texture coords.
; 1 - texture ID in the car texture atlas, 2 - X coord, 3 - Y coord
; 3 shorts for the left side, 3 for the right side
Exe_CSlots_LicensePlateCoords:
; MSLK
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; BMWZ
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001A
	.dh 0x003A
	.dh 0x0000
; HSVT
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; FORD
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E 
	.dh 0x0012
	.dh 0x003A
	.dh 0x00EA
; CMRO
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; TRAM
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; ADB7
	.dh 0x0012
	.dh 0x003A
	.dh 0x00EA
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; JXKR
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; BMWM
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; CORV
	.dh 0x001A
	.dh 0x003A
	.dh 0x0000
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; F550
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; P993
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; F375
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x0011
	.dh 0x003A
	.dh 0x00D4
; DIAB
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x0012
	.dh 0x003A
	.dh 0x00EA
; MCLK
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; MCF1
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001A
	.dh 0x003A
	.dh 0x0000

; NSKY
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001C
	.dh 0x003A
	.dh 0x002C
; BNS3
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001C
	.dh 0x003A
	.dh 0x002C
; BNS3
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001C
	.dh 0x003A
	.dh 0x002C
; BNS3
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001C
	.dh 0x003A
	.dh 0x002C
; BNS3
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001C
	.dh 0x003A
	.dh 0x002C
; BNS3
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001C
	.dh 0x003A
	.dh 0x002C
; BNS3
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001C
	.dh 0x003A
	.dh 0x002C
; BNS3
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001C
	.dh 0x003A
	.dh 0x002C

; X993
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; X375
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; XCF1
	.dh 0x001A
	.dh 0x003A
	.dh 0x0000
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E

; PSKY
	.dh 0xFFFF ; no plate, mapping on empty space
	.dh 0x003A
	.dh 0x002C
	.dh 0xFFFF
	.dh 0x003A
	.dh 0x002C
; PSKY
	.dh 0xFFFF 
	.dh 0x0000
	.dh 0x0000
	.dh 0x0000
	.dh 0x0000
	.dh 0x0000

; BNS1
	.dh 0x001B
	.dh 0x003A
	.dh 0x0016
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
; BNS2
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001A
	.dh 0x003A
	.dh 0x0000
; BNS2
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001A
	.dh 0x003A
	.dh 0x0000
	
; BNS2
	.dh 0x0021
	.dh 0x003A
	.dh 0x006E
	.dh 0x001A
	.dh 0x003A
	.dh 0x0000

.align	4

; QDAFileRefTable, 1 int for each car slot by ID. Probably loads some car values with .qda files, when the parameter is set to 1.
; 
@Exe_CarSlots_QDAFileRefTable_Use		equ	0x1
@Exe_CarSlots_QDAFileRefTable_Default	equ	0x0
Exe_CarSlots_QDAFileRefTable:
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; MSLK 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BMWZ
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; HSVT
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; FORD
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; CMRO 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; TRAM 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; ADB7 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; JXKR 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BMWM 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; CORV 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; F550
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; P993 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; F375 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; DIAB 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; MCLK 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; MCF1 
	
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; NSKY
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BNS3
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BNS3
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BNS3
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BNS3
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BNS3
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BNS3
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BNS3
	
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; X993 
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; X375
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; XCF1
	
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; PSKY
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; PSKY
	
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BNS1
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BNS2
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BNS2
	
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; BNS2
	
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; CCPR
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; CHSV
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; CBMW
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; CCOV
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; CCMR
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; CDBL
	
	.dw	@Exe_CarSlots_QDAFileRefTable_Use ; CCPR
	
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; CHOP
	
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	.dw	@Exe_CarSlots_QDAFileRefTable_Default ; Traffic
	
.align	4
	
; TrafficFreqs, 1 char for each car slot by ID. Related to the opponent & traffic car horns.
Exe_CarSlots_TrafficFreqs:
	.db 0x58 ; MSLK 
	.db 0x50 ; BMWZ
	.db 0x46 ; HSVT
	.db 0x41 ; FORD
	.db 0x3C ; CMRO 
	.db 0x32 ; TRAM 
	.db 0x55 ; ADB7
	.db 0x5A ; JXKR 
	.db 0x3C ; BMWM
	.db 0x2D ; CORV 
	.db 0x5A ; F550
	.db 0x32 ; P993 
	.db 0x55 ; F375 
	.db 0x4B ; DIAB 
	.db 0x54 ; MCLK 
	.db 0x4A ; MCF1 
	
	.db 0x46 ; NSKY
	.db 0x3C ; BNS3
	.db 0x3C ; BNS3
	.db 0x3C ; BNS3
	.db 0x3C ; BNS3
	.db 0x3C ; BNS3
	.db 0x3C ; BNS3
	.db 0x3C ; BNS3
	
	.db 0x32 ; X993 
	.db 0x46 ; X375
	.db 0x2D ; XCF1
	
	.db 0x46 ; PSKY
	.db 0x46 ; PSKY
	
	.db 0x48 ; BNS1
	.db 0x3C ; BNS2
	.db 0x3C ; BNS2
	
	.db 0x3C ; BNS2
	
	.db 0x37 ; CCPR
	.db 0x46 ; CHSV
	.db 0x3C ; CBMW
	.db 0x2D ; CCOV
	.db 0x32 ; CCMR
	.db 0x4B ; CDBL
	
	.db 0x37 ; CCPR
	
	.db 0x41 ; CHOP
	.db 0x52 ; Traffic
	.db 0x48 ; Traffic
	.db 0x3C ; Traffic
	.db 0x56 ; Traffic
	.db 0x22 ; Traffic
	.db 0x2F ; Traffic
	.db 0x52 ; Traffic
	.db 0x2F ; Traffic
	.db 0x50 ; Traffic
	.db 0x1E ; Traffic
	.db 0x1E ; Traffic
	.db 0x40 ; Traffic
	.db 0x4A ; Traffic
	.db 0x37 ; Traffic
	.db 0x32 ; Traffic
	.db 0x34 ; Traffic
	.db 0x34 ; Traffic
	.db 0x3E ; Traffic
	.db 0x15 ; Traffic
	.db 0x40 ; Traffic
	.db 0x15 ; Traffic

.align	4
	
; R3DCar_LoadedScenePointer, 1 int for each car slot by ID including traffic. Each half is for 2 players.
Exe_CSlots_R3DCar_LoadedScenePointer:
	.fill	(CSlots_Count_AbsoluteCount * 2 * 4)

; R3DCar_LoadedSceneCounter, 1 byte for each car slot by ID including traffic. Each half is for 2 players.
Exe_CSlots_R3DCar_LoadedSceneCounter:
	.fill	(CSlots_Count_AbsoluteCount * 2)
	
; R3DCar_LoadedSceneCountry, 1 char for each car slot by ID including traffic.
Exe_CSlots_R3DCar_LoadedSceneCountry:
	.fill	CSlots_Count_AbsoluteCount
	
.align	4
	
; R3DCar_LoadedSceneColor, 1 short for each car slot by ID including traffic. Each half is for 2 players.
Exe_CSlots_R3DCar_LoadedSceneColor:
	.fill	(CSlots_Count_AbsoluteCount * 2 * 2)
	
; R3DCar_LoadedSceneVRam, 2 shorts for each car slot by ID including traffic. Each half is for 2 players.
Exe_CSlots_R3DCar_LoadedSceneVRam:
	.fill	(CSlots_Count_AbsoluteCount * 2 * 4)

.align	4
	
; Speech_gCarDescription - cop speech attributes for each of supported car slot.
; fields: car model file name, full car name, manufacturer, model
; Last is the default choice for any non-included car
Exe_CSlots_SpeechCarDescriptions:
	.dw		0x8013E080 ; BMWZ
	.dw		0x8013E088 ; bmwz3.
	.dw		0x8013E090 ; bmw.
	.dw		0x8013E098 ; z3.
;
	.dw		0x8013E09C ; HSVT
	.dw		0x8013E0A4 ; sedan.
	.dw		0x8013E0A4 ; sedan.
	.dw		0x8013E0A4 ; sedan.
;
	.dw		0x8013E0AC ; FORD
	.dw		0x8013E0A4 ; sedan.
	.dw		0x8013E0A4 ; sedan.
	.dw		0x8013E0A4 ; sedan.
;
	.dw		0x8013E0B4 ; CMRO
	.dw		0x8013E0BC ; chvcam.
	.dw		0x8013E0C4 ; chevro.
	.dw		0x8013E0CC ; cam.
;
	.dw		0x8013E0D4 ; TRAM
	.dw		0x8013E0DC ; pont.
	.dw		0x8013E0DC ; pont.
	.dw		0x8013E0DC ; pont.
;
	.dw		0x8013E0E4 ; ADB7
	.dw		0x8013E0EC ; aston.
	.dw		0x8013E0EC ; aston.
	.dw		0x8013E0EC ; aston.
;
	.dw		0x8013E0F4 ; JXKR
	.dw		0x8013E0FC ; jag.
	.dw		0x8013E0FC ; jag.
	.dw		0x8013E0FC ; jag.
;
	.dw		0x8013E104 ; BMWM
	.dw		0x8013E10C ; bmwm5.
	.dw		0x8013E090 ; bmw.
	.dw		0x8013E114 ; m5.
;
	.dw		0x8013E118 ; CORV
	.dw		0x8013E120 ; chvcor.
	.dw		0x8013E0C4 ; chevro.
	.dw		0x8013E128 ; corv.
;
	.dw		0x8013E130 ; P993
	.dw		0x8013E138 ; por911.
	.dw		0x8013E140 ; porsc.
	.dw		0x8013E140 ; porsc.
;
	.dw		0x8013E148 ; DIAB
	.dw		0x8013E150 ; lamdia.
	.dw		0x8013E158 ; lamb.
	.dw		0x8013E160 ; dia.
;
	.dw		0x8013E168 ; MCF1
	.dw		0x8013E170 ; mclar.
	.dw		0x8013E170 ; mclar.
	.dw		0x8013E170 ; mclar.
;
	.dw		0x8013E178 ; X993
	.dw		0x8013E138 ; por911.
	.dw		0x8013E140 ; porsc.
	.dw		0x8013E140 ; porsc.
;
	.dw		0x8013E180 ; XCF1
	.dw		0x8013E120 ; chvcor.
	.dw		0x8013E0C4 ; chevro.
	.dw		0x8013E128 ; corv.
; Default
	.dw		0x00000000 ; 
	.dw		0x8013E188 ; sport.
	.dw		0x8013E188 ; sport.
	.dw		0x8013E188 ; sport.
	
.align	4
	
; gDriverCam - X, Y and Z coords for a hidden interior camera.
Exe_CSlots_DriverCam:
; MSLK
	.dw		-23592 ; X
	.dw		26869  ; Y
	.dw		-17039 ; Z
; BMWZ
	.dw		-23592
	.dw		26869
	.dw		-17039
; HSVT
	.dw		25559
	.dw		30801
	.dw		15728
; FORD
	.dw		23592
	.dw		26869
	.dw		11796
; CMRO
	.dw		-23592
	.dw		26869
	.dw		0
; TRAM
	.dw		-23592
	.dw		26869
	.dw		0
; ADB7
	.dw		-23592
	.dw		26869
	.dw		0
; JXKR
	.dw		-23592
	.dw		26869
	.dw		0
; BMWM
	.dw		-23592
	.dw		26869
	.dw		15728
; CORV
	.dw		-19660
	.dw		26869
	.dw		-4587
; F550
	.dw		-23592
	.dw		22937
	.dw		-8519
; P993
	.dw		-19660
	.dw		26869
	.dw		-8519
; F375
	.dw		-23592
	.dw		22937
	.dw		11796
; DIAB
	.dw		-23592
	.dw		26869
	.dw		28180
; MCLK
	.dw		-19660
	.dw		22937
	.dw		-3276
; MCF1
	.dw		0
	.dw		19005
	.dw		32112
;
; NSKY
	.dw		24023
	.dw		31801
	.dw		0
; 0x11
	.dw		24023
	.dw		30801
	.dw		0
; 0x12
	.dw		24023
	.dw		30801
	.dw		0
; 0x13
	.dw		24023
	.dw		30801
	.dw		0
; 0x14
	.dw		24023
	.dw		30801
	.dw		0
; 0x15
	.dw		24023
	.dw		30801
	.dw		0
; 0x16
	.dw		24023
	.dw		30801
	.dw		0
; 0x17
	.dw		24023
	.dw		30801
	.dw		0
;
; X993
	.dw		-19660
	.dw		26869
	.dw		-8519
; X375
	.dw		25559
	.dw		30801
	.dw		15728
; XCF1
	.dw		-19660
	.dw		26869
	.dw		-4587
;
; PSKY
	.dw		24023
	.dw		31801
	.dw		0
; 0x1C
	.dw		24023
	.dw		30801
	.dw		0
;
; BNS1
	.dw		-23592
	.dw		26869
	.dw		11796
; BNS2
	.dw		-15728
	.dw		22937
	.dw		0
; BNS2
	.dw		24023
	.dw		30801
	.dw		0
;
; 0x20
	.dw		24023
	.dw		30801
	.dw		0
;
; CCPR
	.dw		-23592
	.dw		26869
	.dw		28180
; CHSV
	.dw		25559
	.dw		30801
	.dw		15728
; CBMW
	.dw		-23592
	.dw		26869
	.dw		15728
; CCOV
	.dw		-19660
	.dw		26869
	.dw		-4587
; CCMR
	.dw		-19660
	.dw		26869
	.dw		-8519
; CDBL
	.dw		-23592
	.dw		26869
	.dw		28180
;
; 0x27
	.dw		-23592
	.dw		26869
	.dw		28180

.align	4
	
; It is the same as gDriverCam, but for the new hood camera.
Exe_CSlots_HoodCam:
; MSLK
	.dw		-552  ; X
	.dw		41717 ; Y
	.dw		18688 ; Z
; BMWZ
	.dw		-552
	.dw		43765
	.dw		18688
; HSVT
	.dw		-257
	.dw		47349
	.dw		35072
; FORD
	.dw		0
	.dw		44277
	.dw		48896
; CMRO
	.dw		0
	.dw		45045
	.dw		38912
; TRAM
	.dw		-256
	.dw		47349
	.dw		40192
; ADB7
	.dw		768
	.dw		47349
	.dw		23808
; JXKR
	.dw		0
	.dw		47861
	.dw		23808
; BMWM
	.dw		0
	.dw		48373
	.dw		33536
; CORV
	.dw		0
	.dw		48885
	.dw		6912
; F550
	.dw		0
	.dw		46837
	.dw		8192
; P993
	.dw		-257
	.dw		43509
	.dw		12032
; F375
	.dw		0
	.dw		42997
	.dw		37888
; DIAB
	.dw		0
	.dw		43253
	.dw		44800
; MCLK
	.dw		0
	.dw		39925
	.dw		42496
; MCF1
	.dw		0
	.dw		43765
	.dw		21944
;
; NSKY
	.dw		0
	.dw		46837
	.dw		24576
; 0x11
	.dw		-551
	.dw		41717
	.dw		18688
; 0x12
	.dw		-551
	.dw		41717
	.dw		18688
; 0x13
	.dw		-551
	.dw		41717
	.dw		18688
; 0x14
	.dw		-551
	.dw		41717
	.dw		18688
; 0x15
	.dw		-551
	.dw		41717
	.dw		18688
; 0x16
	.dw		-551
	.dw		41717
	.dw		18688
; 0x17
	.dw		-551
	.dw		41717
	.dw		18688
;
; X993
	.dw		-257
	.dw		43509
	.dw		12032
; X375
	.dw		-257
	.dw		47349
	.dw		35072
; XCF1
	.dw		0
	.dw		48885
	.dw		6912
;
; PSKY
	.dw		0
	.dw		46837
	.dw		24576
; 0x1C
	.dw		-551
	.dw		41717
	.dw		18688
;
; BNS1
	.dw		0
	.dw		47861
	.dw		39168
; BNS2
	.dw		0
	.dw		49397
	.dw		-3841
; BNS2
	.dw		-551
	.dw		41717
	.dw		18688
;
; 0x20
	.dw		-551
	.dw		41717
	.dw		18688
;
; CCPR
	.dw		0
	.dw		43253
	.dw		61440
; CHSV
	.dw		-257
	.dw		47349
	.dw		35072
; CBMW
	.dw		-257
	.dw		48373
	.dw		33536
; CCOV
	.dw		0
	.dw		48885
	.dw		6912
; CCMR
	.dw		0
	.dw		43509
	.dw		12032
; CDBL
	.dw		0
	.dw		43253
	.dw		44800
;
; 0x27
	.dw		-551
	.dw		41717
	.dw		18688

.align	4

; gCarActivation - the unlock map for a cop cars after a successful Be The Cop race. [7][5] integers, 7 means 7 cop cars to be driven, and 5 means country IDs.
Exe_CSlots_HPCarActivation:
; CCPR
	.dw		CSlots_CarID_CCOV
	.dw		CSlots_CarID_CCOV
	.dw		CSlots_CarID_CCOV
	.dw		CSlots_CarID_CCOV
	.dw		CSlots_CarID_CCOV
; CHSV
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
; CBMW
	.dw		CSlots_CarID_CCMR
	.dw		CSlots_CarID_CCMR
	.dw		CSlots_CarID_CCMR
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CCMR
; CCOV
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
; CCMR (aka 911)
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
	.dw		CSlots_CarID_CDBL
; CDBL
	.dw		CSlots_Count_HelicopterSlotId
	.dw		CSlots_Count_HelicopterSlotId
	.dw		CSlots_Count_HelicopterSlotId
	.dw		CSlots_Count_HelicopterSlotId
	.dw		CSlots_Count_HelicopterSlotId
; CCPR (addon here)
	.dw		CSlots_CarID_CCOV
	.dw		CSlots_CarID_CCOV
	.dw		CSlots_CarID_CCOV
	.dw		CSlots_CarID_CCOV
	.dw		CSlots_CarID_CCOV

.align	4

; NFS3 Country Woods cop location callouts
Exe_Track16_CopLocations:
; frm (Farm)
	.dw		 0x8013E1C0 ; sound name addr
	.dh		 0			; first track slice
	.dh		 130      	; last track slice
; wtun (Wood Tunnel)
	.dw		 Exe_CopLocations_WoodTunnel
	.dh		 169
	.dh		 224
; htou (Highway to Overpass)
	.dw		 0x8013E238
	.dh		 235
	.dh		 280
; vill (Village) ; doesn't fit that much
	.dw		 0x8013E288
	.dh		 348
	.dh		 413
; hpin (Hairpin)
	.dw		 0x8013E2A0
	.dh		 441
	.dh		 525
; tun (Tunnel)
	.dw		 0x8013E2A8
	.dh		 591
	.dh		 612
; camp (Camp Ground) ; not really but...
	.dw		 Exe_CopLocations_CampGround
	.dh		 651
	.dh		 777
; tun (Cabin)
	.dw		 0x8013E190
	.dh		 829
	.dh		 862
; ltun (Large Tunnel)
	.dw		 0x8013E1D0
	.dh		 1017
	.dh		 1062
; arch (Stone Arches) - interstate brickwall arches
	.dw		 0x8013E2A8
	.dh		 1092
	.dh		 1150
; over (Overpass) - single overpass before farms
	.dw		 0x8013E220
	.dh		 1227
	.dh		 1267
; farm (Farm House)
	.dw		 0x8013E2B8
	.dh		 1306
	.dh		 1384
; Group end, must be empty
	.dw		 0x0
	.dh		 0 
	.dh		 0
	
.align	4


.endarea ; 0x8011EE00
; -----

; -----
; Clear the data on old address of R3DCar_FlareCopSirenType
.org 0x80117A10
	.fill	180
; gCarSelected, 1 byte for each car slot by ID including traffic. Each half is for 2 players.
.org 0x80117A10
Exe_CSlots_gCarSelectedTbl:
	.fill	(CSlots_Count_AbsoluteCount * 2)
; -----
