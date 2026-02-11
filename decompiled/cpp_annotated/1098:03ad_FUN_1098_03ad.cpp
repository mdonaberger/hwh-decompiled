//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:03ad_FUN_1098_03ad.c
// Function: 1098:03ad_FUN_1098_03ad
// Address: 1098:03ad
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

/* Function: FUN_1098_03ad at 1098:03ad */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_03ad(undefined2 param_1,undefined2 param_2,undefined2 param_3,long param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char cVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_4 != 0) {
    FUN_10a8_06c8();
  }
  *(undefined2 *)0x14a0 = param_3;
  if (*(long *)0x14a2 != 0) {
    FUN_1120_162f();
  }
  *(long *)0x14a2 = param_4;
  if (param_4 != 0) {
    FUN_1098_015b();
    cVar3 = '\x04';
    uVar1 = GETDC();
    // Get DC - Retrieves device context for window
    if (cVar3 == '\0') {
      FUN_1050_19ba((char *)s_AdjustColorTable_indicates_ctbl_a_1150_14b0);
      // String constant reference
    }
    FUN_10f8_05e4((undefined2)param_4,param_4._2_2_,0x6358);
    *(undefined1 *)0x6358 = 0xff;
    *(undefined1 *)0x6457 = 0;
    uVar2 = FUN_1120_1f68((undefined2)param_4,param_4._2_2_,1,0);
    DELETEOBJECT((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8,uVar2);
    // String constant reference
    RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,uVar1);
    // Release DC - Releases device context
    // String constant reference
  }
  return;
}



