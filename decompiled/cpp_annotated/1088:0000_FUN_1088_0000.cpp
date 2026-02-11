//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1088:0000_FUN_1088_0000.c
// Function: 1088:0000_FUN_1088_0000
// Address: 1088:0000
// Segment: 1088 - Unknown segment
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

/* Function: FUN_1088_0000 at 1088:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1088_0000(undefined2 param_1,undefined2 param_2,char param_3)

{
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
                    /* Segment:    18
                       Offset:     00037c00
                       Length:     19e4
                       Min Alloc:  19e4
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_3 == '\0') {
    uVar3 = 999;
    if (*(long *)((int)*(undefined4 *)0x6350 + 6) != 0) {
      uVar2 = (undefined2)((ulong)*(undefined4 *)0x6350 >> 0x10);
      iVar1 = (int)*(undefined4 *)0x6350;
      uVar3 = *(undefined2 *)(iVar1 + 8);
      FUN_1120_162f(*(undefined2 *)(iVar1 + 6),uVar3);
    }
    uVar3 = FUN_1100_0649(uVar3);
    uVar2 = (undefined2)((ulong)*(undefined4 *)0x6350 >> 0x10);
    iVar1 = (int)*(undefined4 *)0x6350;
    *(undefined2 *)(iVar1 + 8) = in_DX;
    *(undefined2 *)(iVar1 + 6) = uVar3;
    FUN_10c0_123d(param_1,param_2);
  }
  else if (*(long *)((int)*(undefined4 *)0x6350 + 6) != 0) {
    uVar3 = (undefined2)((ulong)*(undefined4 *)0x6350 >> 0x10);
    iVar1 = (int)*(undefined4 *)0x6350;
    FUN_1098_0e11(param_1,param_2,*(undefined2 *)(iVar1 + 6),*(undefined2 *)(iVar1 + 8));
  }
  return;
}



