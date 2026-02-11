//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a0:1ce1_FUN_10a0_1ce1.c
// Function: 10a0:1ce1_FUN_10a0_1ce1
// Address: 10a0:1ce1
// Segment: 10a0 - Code segment - Additional application functions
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

/* Function: FUN_10a0_1ce1 at 10a0:1ce1 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a0_1ce1(void)

{
  undefined2 *puVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(long *)0x6c64 != 0) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)0x6c64 + 0x2c);
    (*(code *)*puVar1)(0x1000,*(undefined2 *)0x6c64,*(undefined2 *)0x6c66);
    FUN_1000_40be(*(undefined2 *)0x6c64,*(undefined2 *)0x6c66);
    *(undefined4 *)0x6c64 = 0;
  }
  return;
}



