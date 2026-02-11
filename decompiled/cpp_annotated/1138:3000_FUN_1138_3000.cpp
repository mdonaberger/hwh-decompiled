//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:3000_FUN_1138_3000.c
// Function: 1138:3000_FUN_1138_3000
// Address: 1138:3000
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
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

/* Function: FUN_1138_3000 at 1138:3000 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1138_3000(int param_1,undefined2 param_2,int param_3,undefined2 param_4,uint param_5,int param_6
             ,undefined2 param_7)

{
  undefined2 uVar1;
  int *piVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  long lVar6;
  int iVar7;
  int iVar8;
  int local_10;
  int local_e;
  undefined4 local_6;
  
  uVar1 = *(undefined2 *)(param_3 + 8);
  piVar2 = (int *)*(int *)(param_3 + 6);
  local_6 = (int *)CONCAT22(uVar1,piVar2);
  iVar3 = piVar2[0xd];
  if (param_5 == 0 && param_6 == 0) {
    param_6 = 0;
    param_5 = FUN_1000_395c();
  }
  lVar6 = FUN_1000_397d(param_5,param_6,iVar3,0);
  iVar8 = 0;
  uVar4 = FUN_1000_395c();
  iVar7 = param_5 - uVar4;
  iVar8 = (param_6 - iVar8) - (uint)(param_5 < uVar4);
  iVar5 = FUN_1000_395c();
  param_1 = iVar5 + param_1;
  if (iVar7 == 0 && iVar8 == 0) goto LAB_1138_30ef;
  while( true ) {
    FUN_1138_2d42(param_1,param_2,piVar2,uVar1,iVar7,iVar8,1,param_7);
LAB_1138_30ef:
    local_e = (int)((ulong)lVar6 >> 0x10);
    local_10 = (int)lVar6;
    if (lVar6 == 0) break;
    param_1 = param_1 - *local_6;
    iVar8 = 0;
    iVar7 = iVar3;
    lVar6 = CONCAT22(local_e - (uint)(local_10 == 0),local_10 + -1);
  }
  return;
}



