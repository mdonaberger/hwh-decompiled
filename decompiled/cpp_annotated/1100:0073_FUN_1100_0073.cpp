//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1100:0073_FUN_1100_0073.c
// Function: 1100:0073_FUN_1100_0073
// Address: 1100:0073
// Segment: 1100 - Unknown segment
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1100_0073 at 1100:0073 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1100_0073(int *param_1,int *param_2,int *param_3)

{
  int iVar1;
  int *piVar2;
  int *piVar3;
  int *piVar4;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  bool bVar8;
  bool bVar9;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  piVar2 = (int *)param_1;
  bVar8 = piVar2[1] + piVar2[3] + *param_1 + piVar2[2] == 0;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  piVar3 = (int *)param_2;
  bVar9 = piVar3[1] + piVar3[3] + *param_2 + piVar3[2] != 0;
  piVar4 = (int *)param_3;
  uVar7 = (undefined2)((ulong)param_3 >> 0x10);
  if ((bVar8) || (!bVar9)) {
    if (bVar8) {
      if (bVar9) {
        FUN_1000_480f(piVar3,uVar6,piVar4,uVar7);
      }
    }
    else {
      FUN_1000_480f(piVar2,uVar5,piVar4,uVar7);
    }
  }
  else {
    if (piVar2[1] < piVar3[1]) {
      iVar1 = piVar2[1];
    }
    else {
      iVar1 = piVar3[1];
    }
    piVar4[1] = iVar1;
    if (*param_1 < *param_2) {
      iVar1 = *param_1;
    }
    else {
      iVar1 = *param_2;
    }
    *param_3 = iVar1;
    if (piVar3[3] < piVar2[3]) {
      iVar1 = piVar2[3];
    }
    else {
      iVar1 = piVar3[3];
    }
    piVar4[3] = iVar1;
    if (piVar3[2] < piVar2[2]) {
      iVar1 = piVar2[2];
    }
    else {
      iVar1 = piVar3[2];
    }
    piVar4[2] = iVar1;
  }
  return;
}



