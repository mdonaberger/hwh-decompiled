//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:02ed_FUN_1120_02ed.c
// Function: 1120:02ed_FUN_1120_02ed
// Address: 1120:02ed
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

/* Function: FUN_1120_02ed at 1120:02ed */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_02ed(void)

{
  long lVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  lVar1 = *(long *)0x8db4;
  while (*(uint *)0x8db4 < *(uint *)0x8db0) {
    if (*(long *)*(undefined4 *)0x8db4 == -1) goto LAB_1120_0339;
    *(int *)0x8db4 = *(int *)0x8db4 + 8;
  }
  *(undefined4 *)0x8db4 = *(undefined4 *)0x3bf0;
  while( true ) {
    if (*(long *)0x8db4 == lVar1) {
      FUN_1120_02cf();
      return 0;
    }
    if (*(long *)*(undefined4 *)0x8db4 == -1) break;
    *(int *)0x8db4 = *(int *)0x8db4 + 8;
  }
LAB_1120_0339:
  return *(undefined2 *)0x8db4;
}



