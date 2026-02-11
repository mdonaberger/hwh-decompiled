//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:0cc1_FUN_10e0_0cc1.c
// Function: 10e0:0cc1_FUN_10e0_0cc1
// Address: 10e0:0cc1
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

/* Function: FUN_10e0_0cc1 at 10e0:0cc1 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_0cc1(void)

{
  uint uVar1;
  long lVar2;
  long in_EDX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(char *)0x2044 == '\0') {
    *(undefined1 *)0x2044 = 1;
    uVar1 = TIMEGETTIME();
    lVar2 = ((ulong)uVar1 | in_EDX << 0x10) - *(long *)0x2040;
    if ((100 < lVar2) || (lVar2 < 0)) {
      uVar3 = 0x11e00d10;
      FUN_10e0_0a76();
      if (*(int *)0x2022 == 0) {
        uVar3 = 0x11e00d1b;
        FUN_10e0_0bb5();
      }
      *(undefined4 *)0x2040 = uVar3;
    }
    *(undefined1 *)0x2044 = 0;
  }
  return;
}



