//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:0452_FUN_1120_0452.c
// Function: 1120:0452_FUN_1120_0452
// Address: 1120:0452
// Segment: 1120 - Code segment - Additional system functions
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

/* Function: FUN_1120_0452 at 1120:0452 */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_0452(undefined4 param_1)

{
  uint uVar1;
  uint uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 uVar3;
  
  uVar1 = FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x3be8 != 0) {
    uVar3 = (*(code *)*(undefined2 *)0x3be8)(0x1000,param_1);
    uVar2 = (uint)uVar3 | (uint)((ulong)uVar3 >> 0x10);
    uVar1 = 0;
    if (uVar2 != 0) {
      return CONCAT11((char)(uVar2 >> 8),1);
    }
  }
  return uVar1 & 0xff00;
}



