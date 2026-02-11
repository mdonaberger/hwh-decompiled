//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:10c5_FUN_10a8_10c5.c
// Function: 10a8:10c5_FUN_10a8_10c5
// Address: 10a8:10c5
// Segment: 10a8 - Unknown segment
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

/* Function: FUN_10a8_10c5 at 10a8:10c5 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_10c5(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(char *)(iVar1 + 0x1c) != '\0') {
    if (*(long *)(iVar1 + 0x1f) == 0) {
      FUN_10a8_0fff();
    }
    else {
      FUN_10a8_0faf(*(undefined4 *)(iVar1 + 0x1f));
    }
  }
  return;
}



