//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:2358_FUN_1098_2358.c
// Function: 1098:2358_FUN_1098_2358
// Address: 1098:2358
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_2358 at 1098:2358 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_2358(int *param_1,uint param_2,int param_3,undefined2 param_4,undefined1 param_5,
             int param_6,int param_7,undefined4 param_8,int *param_9)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  long lVar4;
  bool bVar5;
  int iVar6;
  
  FUN_1000_41cb();
  iVar1 = (param_6 * 8 + 0x1f) / 0x20 << 2;
  lVar4 = (long)iVar1 * (long)param_7;
  if ((lVar4 < 0x10001) || (*param_1 == 2)) {
    FUN_1098_21f7((int *)param_1,param_1._2_2_,param_2,param_3,param_4,
                  (int)CONCAT31((int3)((ulong)lVar4 >> 8),param_5),param_6,param_7,(int)param_8);
  }
  else {
    iVar6 = 0x1000;
    FUN_1000_480f();
    iVar2 = (int)(0x10000 / (sqword)(long)iVar1);
    iVar1 = *(int *)((int)param_8 + 4);
    if (param_9 != (int *)0x0) {
      if (0x1000 < *param_9) {
        iVar6 = *param_9 + -0x1000 >> 0xf;
        uVar3 = FUN_1000_395c();
        bVar5 = CARRY2(uVar3,param_2);
        param_2 = uVar3 + param_2;
        param_3 = (iVar6 + (uint)bVar5) * 0x100 + param_3;
        iVar6 = *param_9;
      }
      if (((int *)param_9)[2] < iVar1) {
        iVar1 = ((int *)param_9)[2];
      }
    }
    while (iVar6 < iVar1) {
      FUN_1098_21f7((int *)param_1,param_1._2_2_,param_2,param_3,param_4,
                    CONCAT11((char)((uint)&stack0xffee >> 8),param_5),param_6,iVar2);
      iVar6 = iVar2 >> 0xf;
      uVar3 = FUN_1000_395c();
      bVar5 = CARRY2(uVar3,param_2);
      param_2 = uVar3 + param_2;
      param_3 = (iVar6 + (uint)bVar5) * 0x100 + param_3;
      iVar6 = param_9._2_2_;
    }
  }
  return;
}



