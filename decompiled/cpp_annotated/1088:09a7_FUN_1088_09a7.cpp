//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1088:09a7_FUN_1088_09a7.c
// Function: 1088:09a7_FUN_1088_09a7
// Address: 1088:09a7
// Segment: 1088 - Unknown segment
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

/* Function: FUN_1088_09a7 at 1088:09a7 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1088_09a7(undefined4 param_1,undefined2 param_2)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(char *)((int)param_1 + 0xc) == '\0') {
    uVar2 = 2;
  }
  else {
    uVar2 = 0;
  }
  FUN_1088_07d9((int)param_1,uVar1,uVar2,param_2);
  return;
}



