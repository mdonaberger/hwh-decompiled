//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:0187_FUN_10d0_0187.c
// Function: 10d0:0187_FUN_10d0_0187
// Address: 10d0:0187
// Segment: 10d0 - Code segment - Additional application functions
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

/* Function: FUN_10d0_0187 at 10d0:0187 */

uint __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10d0_0187(int *param_1,int *param_2,undefined2 param_3,undefined2 param_4,undefined2 param_5,
             int param_6,undefined4 param_7,long param_8)

{
  int *piVar1;
  int iVar2;
  int *piVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar8;
  undefined4 local_2c;
  int local_24;
  undefined4 local_16;
  undefined2 uVar9;
  undefined2 uVar10;
  int iVar11;
  int iVar12;
  
  iVar8 = 0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar11 = (int)((ulong)param_7 >> 0x10);
  param_8._0_2_ = (int)(param_8 / 6);
  iVar2 = (int)param_7 + (int)param_8 * 4;
  iVar6 = iVar2 + (int)param_8 * 2;
  param_7 = CONCAT22(iVar11,iVar6);
  local_16 = param_7;
  iVar6 = iVar6 + (int)param_8 * 2;
  iVar7 = iVar6 + (int)param_8 * 2;
  uVar10 = 0x1000;
  iVar12 = iVar11;
  FUN_10d0_0000(iVar11);
  uVar9 = 0x21d;
  FUN_10d0_0000(uVar10,iVar11);
  iVar2 = FUN_10d0_0000(iVar2,uVar9);
  local_24 = 1;
  do {
    iVar11 = *param_1;
    iVar4 = *param_2;
    iVar5 = (int)((ulong)local_16 >> 0x10);
    if (iVar11 == iVar4) {
      if (iVar11 == 0x7fff) {
        return (uint)CONCAT31((uint3)(byte)((uint)iVar2 >> 8),1);
      }
      iVar2 = (int)local_16 + (int)param_8 * 2;
      iVar6 = iVar5;
      piVar3 = (int *)FUN_10d0_001d();
      param_1 = (int *)CONCAT22(iVar2,piVar3);
      iVar5 = iVar5 + (int)param_8 * 2;
      piVar3 = (int *)FUN_10d0_001d();
      param_2 = (int *)CONCAT22(iVar5,piVar3);
      if ((param_1 == (int *)0x0) || (param_2 == (int *)0x0)) {
        return (uint)piVar3 & 0xff00;
      }
    }
    else {
      if (iVar11 < iVar4) {
        iVar2 = (int)local_16 + (int)param_8 * 2;
        piVar3 = (int *)FUN_10d0_001d();
        param_1 = (int *)CONCAT22(iVar2,piVar3);
        iVar6 = iVar5;
        piVar1 = param_1;
      }
      else {
        iVar6 = iVar6 + (int)param_8 * 2;
        piVar3 = (int *)FUN_10d0_001d();
        param_2 = (int *)CONCAT22(iVar6,piVar3);
        iVar6 = iVar12;
        iVar11 = iVar4;
        piVar1 = param_2;
      }
      if (piVar1 == (int *)0x0) {
        return (uint)piVar3 & 0xff00;
      }
    }
    iVar7 = iVar7 + (int)param_8 * 2;
    iVar12 = iVar6;
    iVar4 = FUN_10d0_00a9();
    iVar5 = iVar4 + local_24 + -1;
    local_16 = CONCAT22(iVar8,0x424);
    iVar2 = FUN_10d0_0c56(param_3,param_4,iVar11,iVar5,iVar5 >> 0xf);
    local_2c = CONCAT22(iVar7,iVar2);
    iVar7 = iVar8;
    if (local_2c != 0) {
      iVar7 = 0x10d0;
      FUN_10d0_00a9();
      local_16 = CONCAT22(0x47d,iVar2 + iVar5 * 2);
      iVar2 = FUN_10d0_0cc4();
      iVar6 = param_6;
    }
    iVar8 = 0x10d0;
    local_24 = iVar4;
  } while( true );
}



