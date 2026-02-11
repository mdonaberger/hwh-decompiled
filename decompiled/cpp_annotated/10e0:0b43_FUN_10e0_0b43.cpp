//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:0b43_FUN_10e0_0b43.c
// Function: 10e0:0b43_FUN_10e0_0b43
// Address: 10e0:0b43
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

/* Function: FUN_10e0_0b43 at 10e0:0b43 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_0b43(void)

{
  char *pcVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar2;
  int iVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar3 = *(int *)0x7582;
  while (iVar2 = iVar3 + 1, iVar2 < 6) {
    pcVar1 = (char *)(iVar3 + 0x7725);
    iVar3 = iVar2;
    if ((*pcVar1 == 'P') && ((*(ulong *)(iVar2 * 0x20 + 0x7674) & 1) != 0)) {
      FUN_10e0_0ec3(iVar2);
    }
  }
  for (iVar3 = 0; iVar3 <= *(int *)0x7582; iVar3 = iVar3 + 1) {
    if ((*(char *)(iVar3 + 0x7724) == 'P') && ((*(ulong *)(iVar3 * 0x20 + 0x7674) & 1) != 0)) {
      FUN_10e0_0ec3(iVar3);
    }
  }
  return;
}



