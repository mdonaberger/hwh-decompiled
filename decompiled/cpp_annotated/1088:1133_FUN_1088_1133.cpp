//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1088:1133_FUN_1088_1133.c
// Function: 1088:1133_FUN_1088_1133
// Address: 1088:1133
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

/* Function: FUN_1088_1133 at 1088:1133 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1088_1133(undefined4 *param_1)

{
  undefined2 uVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1088_0fa6((undefined4 *)param_1,param_1._2_2_,(char *)s_BEGIN_DISPOSE_1150_144e);
  // String constant reference
  if (*(char *)((int)(undefined4 *)param_1 + 0xd) != '\0') {
    *(undefined1 *)((int)(undefined4 *)param_1 + 0xd) = 0;
    FUN_1088_09e0((undefined4 *)param_1,param_1._2_2_);
  }
  FUN_1088_0fa6((undefined4 *)param_1,param_1._2_2_,(char *)s_END_DISPOSE_1150_145c);
  // String constant reference
  if (param_1 == (undefined4 *)*(long *)0x13d2) {
    if (*(long *)*(undefined4 *)0x13d2 == *(long *)0x13d2) {
      *(undefined4 *)0x13d2 = 0;
    }
    else {
      *(undefined4 *)0x13d2 = *(undefined4 *)*(undefined4 *)0x13d2;
    }
  }
  *(undefined4 *)((undefined4 *)param_1)[1] = *param_1;
  uVar1 = *(undefined2 *)((undefined4 *)param_1 + 1);
  uVar3 = (undefined2)((ulong)*param_1 >> 0x10);
  iVar2 = (int)*param_1;
  *(undefined2 *)(iVar2 + 6) = *(undefined2 *)((int)(undefined4 *)param_1 + 6);
  *(undefined2 *)(iVar2 + 4) = uVar1;
  for (iVar2 = 0; iVar2 < 3; iVar2 = iVar2 + 1) {
    if (*(int *)((undefined4 *)param_1 + iVar2 + 4) != 0 ||
        *(int *)((int)(undefined4 *)param_1 + iVar2 * 4 + 0x12) != 0) {
      FUN_1120_0ddd(*(undefined2 *)((undefined4 *)param_1 + iVar2 + 4),
                    *(undefined2 *)((int)(undefined4 *)param_1 + iVar2 * 4 + 0x12));
    }
  }
  if (*(long *)((int)(undefined4 *)param_1 + 0x46) != 0) {
    FUN_1098_202b(*(undefined4 *)((int)(undefined4 *)param_1 + 0x46));
  }
  FUN_1120_0833((undefined4 *)param_1,param_1._2_2_);
  return;
}



