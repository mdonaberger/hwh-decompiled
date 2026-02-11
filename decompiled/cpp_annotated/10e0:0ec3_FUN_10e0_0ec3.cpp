//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:0ec3_FUN_10e0_0ec3.c
// Function: 10e0:0ec3_FUN_10e0_0ec3
// Address: 10e0:0ec3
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

/* Function: FUN_10e0_0ec3 at 10e0:0ec3 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_0ec3(int param_1)

{
  int iVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 uVar5;
  uint in_stack_0000fff6;
  ulong uVar6;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar6 = (ulong)in_stack_0000fff6;
  iVar1 = param_1 * 0x20 + 0x7664;
  uVar5 = unaff_SS;
  for (iVar3 = 1; iVar3 < 5; iVar3 = iVar3 + 1) {
    iVar2 = param_1 * 0x14 + iVar3 * 4;
    uVar4 = *(undefined2 *)(iVar2 + 0x75ee);
    uVar6 = 0;
    if (CONCAT22(uVar4,*(undefined2 *)(iVar2 + 0x75ec)) != 0) {
      iVar1 = *(int *)(param_1 * 10 + iVar3 * 2 + 0x75b0);
      uVar6 = CONCAT22(uVar4,iVar1);
      FUN_10e0_077e(iVar3,iVar1,uVar4);
      uVar5 = uVar4;
    }
  }
  if (*(int *)0x2024 != 0) {
    uVar6 = (ulong)*(uint *)0x2024;
    WAVEOUTUNPREPAREHEADER(0x1000,0x20,iVar1,uVar5);
  }
  *(undefined1 *)(param_1 + 0x7724) = 0x44;
  *(int *)0x203a = *(int *)0x203a + -1;
  if (*(int *)0x203a == 0) {
    *(undefined2 *)0x2028 = 0;
  }
  FUN_10e0_09be(uVar6);
  return 1;
}



