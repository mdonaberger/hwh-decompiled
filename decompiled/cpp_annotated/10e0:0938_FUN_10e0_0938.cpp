//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:0938_FUN_10e0_0938.c
// Function: 10e0:0938_FUN_10e0_0938
// Address: 10e0:0938
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_0938 at 10e0:0938 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_0938(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10e0_05d6(0);
  *(undefined2 *)0x203a = 0;
  FUN_10e0_0814();
  if (*(long *)0x203c != 0) {
    FUN_1120_0833(*(undefined2 *)0x203c,*(undefined2 *)0x203e);
  }
  *(undefined4 *)0x203c = 0;
  if (*(int *)0x2032 != 0 || *(int *)0x2034 != 0) {
    for (iVar1 = 0; iVar1 < 6; iVar1 = iVar1 + 1) {
      FUN_1120_0833(*(undefined2 *)(iVar1 * 4 + 0x772c),*(undefined2 *)(iVar1 * 4 + 0x772e));
      *(undefined2 *)(iVar1 * 4 + 0x772e) = 0;
      *(undefined2 *)(iVar1 * 4 + 0x772c) = 0;
    }
  }
  return;
}



