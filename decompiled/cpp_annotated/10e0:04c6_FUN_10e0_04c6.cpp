//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:04c6_FUN_10e0_04c6.c
// Function: 10e0:04c6_FUN_10e0_04c6
// Address: 10e0:04c6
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

/* Function: FUN_10e0_04c6 at 10e0:04c6 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_04c6(undefined2 param_1,undefined2 param_2)

{
  undefined2 *puVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  long lVar2;
  undefined4 uVar3;
  int *piVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = 0x100004e9;
  puVar1 = (undefined2 *)FUN_10a8_03dd(0x54);
  if ((undefined2 *)CONCAT22(in_DX,puVar1) == (undefined2 *)0x0) {
    return 0;
  }
  lVar2 = 0;
  FUN_10a0_1c3d(param_1,param_2,0,*(undefined2 *)CONCAT22(in_DX,puVar1),puVar1[1],uVar3);
  // Register variable - x86 register passed by caller
  uVar3 = 0;
  if (lVar2 != 0) {
    piVar4 = (int *)0x1;
    uVar3 = 0x10a0053b;
    FUN_10c8_022d((int)lVar2,(int)((ulong)lVar2 >> 0x10));
    if ((*piVar4 != 1) && (*piVar4 != 2)) {
      FUN_1120_0ddd((int)uVar3,(int)((ulong)uVar3 >> 0x10));
      return 0;
    }
  }
  return (int)uVar3;
}



