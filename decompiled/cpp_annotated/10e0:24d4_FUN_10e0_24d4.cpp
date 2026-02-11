//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:24d4_FUN_10e0_24d4.c
// Function: 10e0:24d4_FUN_10e0_24d4
// Address: 10e0:24d4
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

/* Function: FUN_10e0_24d4 at 10e0:24d4 */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_24d4(void)

{
  char cVar1;
  uint uVar2;
  int iVar3;
  undefined4 *puVar4;
  byte extraout_AH;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if ((*(int *)0x758e != 0) ||
     (uVar2 = FUN_10e0_237f(0x56ee,0,*(undefined2 *)0x202a,0), (char)uVar2 != '\0')) {
    iVar3 = *(int *)0x7582 * 0x20;
    puVar4 = (undefined4 *)(iVar3 + 0x7664);
    if ((undefined4 *)CONCAT22(unaff_SS,puVar4) == (undefined4 *)0x0) {
      FUN_10e0_0814();
      *(undefined2 *)0x2026 = 0x3f5;
      return (uint)extraout_AH << 8;
    }
    *(undefined4 *)CONCAT22(unaff_SS,puVar4) = *(undefined4 *)0x757a;
    *(undefined4 *)(iVar3 + 0x7668) = *(undefined4 *)0x757e;
    *(undefined4 *)(iVar3 + 0x7674) = 0;
    *(undefined4 *)(iVar3 + 0x7678) = 0;
    *(long *)(iVar3 + 0x7670) = (long)*(int *)0x7582;
    *(undefined2 *)0x2028 = 1;
    WAVEOUTPREPAREHEADER(0x1000,0x20,puVar4,unaff_SS);
    // Register variable - x86 register passed by caller
    uVar5 = *(undefined2 *)0x2024;
    iVar3 = WAVEOUTWRITE((char *)s_AppEventMessage_1150_11da + 6,0x20,uVar5,uVar5);
    // String constant reference
    if (iVar3 == 0) {
      *(int *)0x203a = *(int *)0x203a + 1;
      cVar1 = *(char *)(*(int *)0x7582 + 0x7724);
      *(undefined1 *)(*(int *)0x7582 + 0x7724) = 0x50;
      return (uint)CONCAT31((uint3)(byte)(cVar1 >> 7),1);
    }
    FUN_1120_0833(uVar5);
    uVar2 = FUN_10e0_0814();
    *(undefined2 *)0x2026 = 0x3f5;
  }
  return uVar2 & 0xff00;
}



