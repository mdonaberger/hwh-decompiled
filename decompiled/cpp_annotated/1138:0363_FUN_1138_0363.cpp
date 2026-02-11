//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:0363_FUN_1138_0363.c
// Function: 1138:0363_FUN_1138_0363
// Address: 1138:0363
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Runtime data setup - Initializes runtime data structures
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

/* Function: FUN_1138_0363 at 1138:0363 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1138_0363(void)

{
  int iVar1;
  int *piVar2;
  int iVar3;
  int iVar4;
  char *pcVar5;
  int iVar6;
  undefined2 uVar7;
  char *unaff_SS;
  // Register variable - x86 register passed by caller
  
  pcVar5 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  DAT_1150_4126 = unaff_SS;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  if (unaff_SS == (char *)s_AnimateIdle_____a_>things__1150_114b + 5) {
    DAT_1150_4128 = FUN_1000_1c22();
    // Data reference: segment 1150 (Data segment - Global data and strings)
  }
  else {
    if (DAT_1150_4108 == 0 && DAT_1150_410a == (char *)0x0) {
    // Data reference: segment 1150 (Data segment - Global data and strings)
      DAT_1150_4108 = FUN_1000_1827();
      // Data reference: segment 1150 (Data segment - Global data and strings)
      DAT_1150_410a = pcVar5;
      // Data reference: segment 1150 (Data segment - Global data and strings)
    }
    DAT_1150_4128 = FUN_1000_1b2b();
    // Data reference: segment 1150 (Data segment - Global data and strings)
  }
  DAT_1150_412a = pcVar5;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  iVar3 = FUN_1000_1b2b();
  piVar2 = (int *)*(undefined4 *)(iVar3 + 8);
  iVar3 = ((int *)piVar2)[1];
  iVar1 = *piVar2;
  iVar6 = iVar3;
  iVar4 = FUN_1000_1b2b();
  uVar7 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)(iVar4 + 8) >> 0x10);
  iVar6 = (int)*(undefined4 *)*(undefined4 *)(iVar4 + 8);
  *(int *)(iVar6 + 0x22) = iVar3;
  *(int *)(iVar6 + 0x20) = iVar1 + 0xa8;
  DAT_1150_3fe2 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  DAT_1150_3fe0 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  return;
}



