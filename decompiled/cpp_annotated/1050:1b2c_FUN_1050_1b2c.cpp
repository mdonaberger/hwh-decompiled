//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1050:1b2c_FUN_1050_1b2c.c
// Function: 1050:1b2c_FUN_1050_1b2c
// Address: 1050:1b2c
// Segment: 1050 - Code segment - Additional application functions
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

/* Function: FUN_1050_1b2c at 1050:1b2c */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1050_1b2c(int *param_1,code *param_2,undefined2 param_3,undefined4 param_4,undefined2 *param_5,
             int param_6)

{
  int iVar1;
  int iVar2;
  char cVar3;
  int iVar4;
  undefined2 uVar5;
  int *piVar6;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  bool bVar7;
  int local_24;
  int local_1a;
  undefined4 local_14;
  int *piVar8;
  int *local_10;
  undefined2 uStack_e;
  int *piVar9;
  int *piVar10;
  int *piVar11;
  undefined2 uVar12;
  
  FUN_1000_41cb();
  iVar4 = param_6 / 2;
  local_1a = 0;
  *param_5 = 0x7fff;
  if (**(int **)param_1 == 10) {
    FUN_1000_480f();
    uVar5 = (*param_2)();
    return uVar5;
  }
  local_24 = *(int *)CONCAT22(((int *)param_1)[1],(int *)(*param_1 + 10));
  piVar11 = (int *)CONCAT22(((int *)param_1)[1],(int *)(*param_1 + 0xc));
  while( true ) {
    if (local_24 == 0x7fff) {
      return 0;
    }
    piVar9 = (int *)CONCAT22(param_5._2_2_,(undefined2 *)param_5 + local_1a);
    bVar7 = local_1a != 0;
    local_1a = iVar4;
    if (bVar7) {
      local_1a = 0;
    }
    piVar6 = (undefined2 *)param_5 + local_1a;
    local_10 = (int *)CONCAT22(param_5._2_2_,piVar6);
    local_14 = (int *)CONCAT22(param_5._2_2_,piVar6);
    piVar6 = piVar6 + iVar4;
    do {
      while( true ) {
        iVar1 = *piVar11;
        iVar2 = *piVar9;
        piVar10 = (int *)piVar11;
        uVar12 = (undefined2)((ulong)piVar11 >> 0x10);
        uVar5 = (undefined2)((ulong)piVar9 >> 0x10);
        if (iVar1 == iVar2) break;
        if (iVar1 < iVar2) {
          if (piVar6 <= piVar8) goto LAB_1050_1d7e;
          *local_10 = iVar1;
          local_10 = (int *)CONCAT22(uStack_e,piVar8 + 1);
          piVar11 = (int *)CONCAT22(uVar12,piVar10 + 1);
          if (iVar1 == 0x7fff) {
            FUN_1050_19ba();
            return 0;
          }
        }
        else {
          if (piVar6 <= piVar8) goto LAB_1050_1d7e;
          *local_10 = iVar2;
          local_10 = (int *)CONCAT22(uStack_e,piVar8 + 1);
          piVar9 = (int *)CONCAT22(uVar5,(int *)piVar9 + 1);
          if (iVar2 == 0x7fff) {
            FUN_1050_19ba();
            return 0;
          }
        }
      }
      piVar11 = (int *)CONCAT22(uVar12,piVar10 + 1);
      piVar9 = (int *)CONCAT22(uVar5,(int *)piVar9 + 1);
    } while (iVar1 != 0x7fff);
    if (piVar6 <= piVar8) break;
    *local_10 = 0x7fff;
    local_24 = *piVar11;
    piVar11 = (int *)CONCAT22(uVar12,piVar10 + 2);
    if (local_24 == 0x7fff) {
      if (*local_14 == 0x7fff) {
        return 0;
      }
      FUN_1050_19ba();
      return 0;
    }
    while( true ) {
      piVar9 = local_14;
      local_14 = (int *)CONCAT22(local_14._2_2_,(int *)local_14 + 1);
      if (*piVar9 == 0x7fff) break;
      if (*local_14 == 0x7fff) {
        FUN_1050_19ba();
        return 0;
      }
      local_14 = &DAT_1000_1d40;
      // Data reference: segment 1000 (Main code segment - Core application logic)
      cVar3 = (*param_2)();
      if (cVar3 != '\0') {
        return 1;
      }
    }
  }
LAB_1050_1d7e:
  FUN_1050_19ba();
  return 0;
}



