//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1088:12f7_FUN_1088_12f7.c
// Function: 1088:12f7_FUN_1088_12f7
// Address: 1088:12f7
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

/* Function: FUN_1088_12f7 at 1088:12f7 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1088_12f7(undefined4 param_1,long param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *(undefined1 *)(iVar2 + 5) = 0;
  *(undefined4 *)(iVar2 + 6) = 0;
  *(undefined4 *)(iVar2 + 10) = 0;
  *(undefined2 *)(iVar2 + 0xe) = param_3;
  *(long *)(iVar2 + 0x10) = param_2;
  if (param_2 != 0) {
    FUN_1128_0fbb((undefined2)param_2,param_2._2_2_,param_1);
  }
  FUN_1088_148b((undefined2)param_2,param_2._2_2_);
  if (param_2 != 0) {
    uVar1 = FUN_1098_0ae1((undefined2)param_2,param_2._2_2_);
    *(undefined2 *)(iVar2 + 0x16) = in_DX;
    *(undefined2 *)(iVar2 + 0x14) = uVar1;
  }
  return;
}



