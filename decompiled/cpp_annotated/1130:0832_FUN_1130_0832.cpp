//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1130:0832_FUN_1130_0832.c
// Function: 1130:0832_FUN_1130_0832
// Address: 1130:0832
// Segment: 1130 - Unknown segment
//
// Description:
//   Segment function - Function in additional code segment
//
// Architecture Notes:
//   - 16-bit Windows 3.10 NE format (New Executable)
//   - Protected mode with segment:offset addressing
//   - Windows 3.1 API (WINPROCS near/far calling conventions)
//   - DAT_<seg>_<off> = Global data variables
//   - s_<name>_<seg>_<off> = String constants
//
// Refinement:
//   - Added Windows API documentation
//   - Added inline comments for data references
//   - Preserved original logic and structure
//   - Annotated calling conventions
//
// ========================================================================
//

/* Function: FUN_1130_0832 at 1130:0832 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1130_0832(undefined2 param_1,uint param_2,int param_3,undefined4 param_4)

{
  undefined1 uVar1;
  uint uVar2;
  ulong uVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_9;
  undefined4 uVar4;
  
  uVar2 = FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (ulong)uVar2;
  uVar4 = CONCAT22(unaff_SI,unaff_DI);
  local_9 = 1;
  uVar1 = local_9;
  local_9 = 1;
  if (param_2 == *(uint *)0x3c4c) {
    switch(param_3) {
    case 999:
      FUN_1130_0079();
      uVar2 = FUN_1080_04e9(uVar4);
      uVar3 = (ulong)uVar2;
      *(undefined2 *)0x3c4a = 0;
      *(undefined2 *)0x3c72 = 0;
      *(undefined2 *)0x3c74 = 0;
      *(undefined4 *)0x3c78 = 0;
      break;
    default:
      break;
    case 0x3e9:
      uVar2 = POSTMESSAGE((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x18,param_4,999,
      // Post message - Places message in queue (asynchronous)
      // String constant reference
                          param_2);
      uVar3 = (ulong)uVar2;
      break;
    case 0x3ef:
      uVar2 = FUN_1080_0545();
      uVar3 = (ulong)uVar2;
      break;
    case 0x3f0:
      FUN_1130_0814();
      FUN_1080_0487();
      uVar2 = UPDATEWINDOW();
      // Update window - Forces immediate repainting
      uVar3 = (ulong)uVar2;
    }
    local_9 = 0;
    goto LAB_1130_0967;
  }
  uVar3 = (ulong)param_2;
  if (param_2 != 0x10) {
    if (0x10 < param_2) {
      if ((param_2 == 0x1c) && (local_9 = uVar1, param_3 == 0)) {
        local_9 = 0x10;
        uVar2 = FUN_1130_0079();
        uVar3 = (ulong)uVar2;
      }
      goto LAB_1130_0967;
    }
    if (param_2 == 1) {
      local_9 = (undefined1)((uint)param_1 >> 8);
      uVar2 = FUN_1130_020e();
      uVar3 = (ulong)uVar2;
      goto LAB_1130_0967;
    }
    if (param_2 != 2) goto LAB_1130_0967;
  }
  FUN_1130_0079();
  local_9 = 0x10;
  uVar2 = FUN_1130_0449();
  uVar3 = (ulong)uVar2;
LAB_1130_0967:
  return (int)CONCAT31((int3)(uVar3 >> 8),local_9);
}



