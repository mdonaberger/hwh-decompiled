//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:5b02_FUN_10f0_5b02.c
// Function: 10f0:5b02_FUN_10f0_5b02
// Address: 10f0:5b02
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

/* Function: FUN_10f0_5b02 at 10f0:5b02 */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_5b02(long param_1,int *param_2)

{
  uint uVar1;
  uint uVar2;
  int iVar3;
  ulong uVar4;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar5;
  undefined2 uVar6;
  undefined2 **ppuVar7;
  char unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_1c;
  undefined2 uStack_1a;
  undefined2 *local_18;
  char local_16;
  char local_15;
  undefined2 **local_14;
  int *local_c;
  int *piVar8;
  int *piVar9;
  
  FUN_1000_41cb();
  local_16 = '\0';
  local_14 = (undefined2 **)0x5b2b;
  uVar1 = FUN_1018_15f9();
  uVar4 = (ulong)uVar1;
  local_14 = (undefined2 **)0x1018;
  for (iVar5 = 1; iVar5 <= (int)uVar1; iVar5 = iVar5 + 1) {
    ppuVar7 = (undefined2 **)0x1018;
    local_16 = 'H';
    local_15 = 0x5b;
    uVar2 = FUN_1018_15a1();
    uVar4 = (ulong)uVar2;
    if (CONCAT22(in_DX,uVar2) != 0) {
      if ((param_2 == (int *)0x0) && (param_1 != 0)) {
        local_18 = &local_1c;
        local_14 = &local_18;
        uStack_1a = 0x1018;
        ppuVar7 = (undefined2 **)0x10a0;
        local_1c = 0x5b89;
        local_16 = unaff_SS;
        FUN_10a0_18a2();
        uVar6 = (undefined2)((ulong)param_1 >> 0x10);
        if (((int)local_18 < *(int *)((int)param_1 + 0x10)) ||
           (*(int *)((int)param_1 + 0x12) < (int)local_18)) {
          uVar4 = 0;
        }
        else {
          uVar4 = 1;
        }
        local_15 = (char)uVar4;
      }
      else {
        local_15 = '\x01';
      }
      if (local_15 != '\0') {
        FUN_1120_0fd1();
        iVar3 = FUN_1120_0e33();
        local_c = (int *)(iVar3 + (int)_DAT_1120_5bcf);
        // Data reference: segment 1120 (Code segment - Additional system functions)
        in_DX = _DAT_1120_5bd1;
        // Data reference: segment 1120 (Code segment - Additional system functions)
        piVar9 = _DAT_1120_5bcf;
        // Data reference: segment 1120 (Code segment - Additional system functions)
        while (piVar8 = (int *)piVar9, piVar8 < local_c) {
          uVar6 = (undefined2)((ulong)piVar9 >> 0x10);
          if (*piVar9 != 0) {
            if ((param_2 != (int *)0x0) && (*piVar9 == *param_2)) {
              *(undefined4 *)((int *)param_2 + 10) = *(undefined4 *)(piVar8 + 2);
              local_16 = '\x01';
              break;
            }
            local_c = (int *)((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8);
            // String constant reference
            local_14 = (undefined2 **)FUN_10f0_2a32();
            if ((undefined2 **)CONCAT22(in_DX,local_14) != (undefined2 **)0x0) {
              *(undefined4 *)(local_14 + 10) = *(undefined4 *)(piVar8 + 2);
            }
          }
          piVar9 = (int *)CONCAT22(uVar6,piVar8 + 4);
        }
        ppuVar7 = (undefined2 **)0x10c0;
        uVar2 = FUN_10c0_1450();
        uVar4 = (ulong)uVar2;
        if (local_16 != '\0') break;
      }
    }
    local_14 = ppuVar7;
  }
  return (int)CONCAT31((int3)(uVar4 >> 8),local_16);
}



