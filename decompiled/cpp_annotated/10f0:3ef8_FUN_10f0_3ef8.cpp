//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:3ef8_FUN_10f0_3ef8.c
// Function: 10f0:3ef8_FUN_10f0_3ef8
// Address: 10f0:3ef8
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_3ef8 at 10f0:3ef8 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_3ef8(undefined4 param_1,undefined4 param_2,int *param_3)

{
  uint uVar1;
  ulong uVar2;
  long lVar3;
  long lVar4;
  ulong uVar5;
  long lVar6;
  long in_EDX;
  // Register variable - x86 register passed by caller
  int iVar7;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar8;
  int local_16;
  int local_12;
  int local_e;
  int iStackY_c;
  int local_a;
  undefined2 uVar9;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1020_0000();
  uVar2 = (ulong)uVar1 | in_EDX << 0x10;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  iVar7 = (int)param_1;
  uVar9 = 0x1000;
  if (uVar2 == *(ulong *)(iVar7 + 0x2c)) {
    iStackY_c = (int)param_2;
    local_a = (int)((ulong)param_2 >> 0x10);
    FUN_10f0_3e52();
    lVar3 = ((long)iStackY_c + *(long *)(iVar7 + 0x30)) - *(long *)(iVar7 + 0x1c);
    lVar4 = ((long)local_a + *(long *)(iVar7 + 0x34)) - *(long *)(iVar7 + 0x20);
    uVar5 = ((long)iStackY_c + *(long *)(iVar7 + 0x38)) - *(long *)(iVar7 + 0x1c);
    local_e = (int)uVar5;
    lVar6 = ((long)local_a + *(long *)(iVar7 + 0x3c)) - *(long *)(iVar7 + 0x20);
    local_a = (int)lVar6;
    uVar2 = (ulong)((int *)param_3)[2];
    uVar9 = param_3._2_2_;
    if ((((lVar3 < (long)uVar2) && (uVar2 = (ulong)((int *)param_3)[3], lVar4 < (long)uVar2)) &&
        (uVar2 = (ulong)((int *)param_3)[1], (long)uVar2 < lVar6)) &&
       (uVar2 = (ulong)*param_3, (long)uVar2 < (long)uVar5)) {
      if (((int *)param_3)[1] < lVar4) {
        local_12 = (int)lVar4;
        ((int *)param_3)[1] = local_12;
      }
      if (*param_3 < lVar3) {
        local_16 = (int)lVar3;
        *param_3 = local_16;
      }
      if (lVar6 < ((int *)param_3)[3]) {
        ((int *)param_3)[3] = local_a;
      }
      uVar2 = (ulong)((int *)param_3)[2];
      if ((long)uVar5 < (long)uVar2) {
        uVar2 = uVar5 & 0xffff;
        ((int *)param_3)[2] = local_e;
      }
      uVar9 = 0x100;
    }
  }
  return (int)CONCAT31((int3)(uVar2 >> 8),(char)((uint)uVar9 >> 8));
}



