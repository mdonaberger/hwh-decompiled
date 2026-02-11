//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:0da8_FUN_10b0_0da8.c
// Function: 10b0:0da8_FUN_10b0_0da8
// Address: 10b0:0da8
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_0da8 at 10b0:0da8 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_0da8(void)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar2;
  int in_stack_0000000c;
  undefined2 in_stack_0000000e;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = in_stack_0000000c;
  for (iVar2 = 0; iVar2 < iVar1; iVar2 = iVar2 + 1) {
    FUN_1120_16ba(&stack0x0004);
  }
  return;
}



