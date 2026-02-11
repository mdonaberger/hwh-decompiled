//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:15d9_FUN_1120_15d9.c
// Function: 1120:15d9_FUN_1120_15d9
// Address: 1120:15d9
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

/* Function: FUN_1120_15d9 at 1120:15d9 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_15d9(void)

{
  uint *puVar1;
  uint uVar2;
  undefined2 uVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  puVar1 = (uint *)0x3bf4;
  uVar2 = *puVar1;
  *puVar1 = *puVar1 + 1;
  uVar3 = *(undefined2 *)0x3bf4;
  *(int *)0x3bf6 = *(int *)0x3bf6 + (uint)(0xfffe < uVar2);
  return uVar3;
}



