//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:1a01_FUN_1098_1a01.c
// Function: 1098:1a01_FUN_1098_1a01
// Address: 1098:1a01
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

/* Function: FUN_1098_1a01 at 1098:1a01 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_1a01(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  uint uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = *(uint *)((int)param_3 + 4) >> 8 | 0x200;
  uVar1 = CREATESOLIDBRUSH(0x1000);
  FUN_1098_17c2(param_1,param_2,uVar1,uVar2);
  DELETEOBJECT((char *)s_AppEventMessage_1150_11da + 6,uVar1);
  // String constant reference
  return;
}



