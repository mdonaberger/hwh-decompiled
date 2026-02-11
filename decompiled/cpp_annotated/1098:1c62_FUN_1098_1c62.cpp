//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:1c62_FUN_1098_1c62.c
// Function: 1098:1c62_FUN_1098_1c62
// Address: 1098:1c62
// Segment: 1098 - Unknown segment
//
// Description:
//   Segment function - Function in secondary code segment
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

/* Function: FUN_1098_1c62 at 1098:1c62 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_1c62(int *param_1,undefined2 param_2)

{
  int iVar1;
  undefined2 uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = FUN_1128_078b((int *)param_1,param_1._2_2_);
  uVar2 = GETSTOCKOBJECT((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10,4);
  // String constant reference
  if (iVar1 == 0) {
    FUN_1098_183d(*param_1 + 2,((int *)param_1)[1],uVar2,param_2);
  }
  else {
    FRAMERGN((char *)s_AppEventMessage_1150_11da + 6,param_2,param_2,uVar2,iVar1);
    // String constant reference
  }
  return;
}



