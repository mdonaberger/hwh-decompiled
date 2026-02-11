//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:16c4_FUN_10e0_16c4.c
// Function: 10e0:16c4_FUN_10e0_16c4
// Address: 10e0:16c4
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

/* Function: FUN_10e0_16c4 at 10e0:16c4 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_16c4(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  uVar1 = FUN_10e0_04c6(*(undefined2 *)(iVar2 + 0xc));
  if (CONCAT22(in_DX,uVar1) == 0) {
    FUN_1120_0833(iVar2,uVar3);
    *(undefined2 *)0x2026 = 0x44d;
    return 0;
  }
  uVar1 = FUN_10e0_12f2(iVar2,uVar3);
  return uVar1;
}



