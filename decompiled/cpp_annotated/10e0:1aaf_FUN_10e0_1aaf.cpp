//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:1aaf_FUN_10e0_1aaf.c
// Function: 10e0:1aaf_FUN_10e0_1aaf
// Address: 10e0:1aaf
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

/* Function: FUN_10e0_1aaf at 10e0:1aaf */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_1aaf(void)

{
  undefined2 uVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10e0_1a6a();
  *(undefined2 *)0x758c = *(undefined2 *)0x2036;
  uVar1 = *(undefined2 *)(*(int *)0x758c * 4 + 0x772c);
  *(undefined2 *)0x2034 = *(undefined2 *)(*(int *)0x758c * 4 + 0x772e);
  *(undefined2 *)0x2032 = uVar1;
  *(undefined4 *)0x7584 = 0;
  *(undefined4 *)0x7588 = 0;
  for (iVar3 = 1; iVar3 < 5; iVar3 = iVar3 + 1) {
    *(undefined2 *)(*(int *)0x758c * 10 + iVar3 * 2 + 0x75b0) = 0;
    iVar2 = *(int *)0x758c * 0x14 + iVar3 * 4;
    *(undefined2 *)(iVar2 + 0x75ee) = 0;
    *(undefined2 *)(iVar2 + 0x75ec) = 0;
  }
  return;
}



