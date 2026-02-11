//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:0dda_FUN_10f0_0dda.c
// Function: 10f0:0dda_FUN_10f0_0dda
// Address: 10f0:0dda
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

/* Function: FUN_10f0_0dda at 10f0:0dda */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10f0_0dda(undefined4 param_1,int *param_2,uint param_3,int param_4,undefined4 param_5)

{
  undefined4 uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  char *pcVar7;
  undefined1 local_24 [8];
  uint local_1c;
  int local_1a;
  int local_18;
  int local_16;
  undefined4 local_14;
  int local_10;
  int local_e;
  undefined4 local_c;
  int *local_8;
  
  pcVar7 = (char *)0x1000;
  local_8 = (int *)0xdec;
  FUN_1000_41cb();
  if (*(char *)((int)*(undefined4 *)param_2 + 10) == '\0') {
    iVar4 = ((int *)param_2)[1];
    local_1c = *param_2 + 0xc;
  }
  else {
    iVar4 = ((int *)param_2)[1];
    local_1c = *param_2 + *(int *)((int)*(undefined4 *)param_2 + 0x1c);
  }
  local_1a = iVar4;
  if (*(char *)((int)*(undefined4 *)param_2 + 10) == '\0') {
    local_8 = (int *)param_2;
    pcVar7 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
    // String constant reference
    local_c = 0x10000e3a;
    uVar2 = FUN_1120_0e33();
    uVar3 = uVar2 - 0xc;
    iVar4 = iVar4 - (uint)(uVar2 < 0xc);
  }
  else {
    uVar6 = (undefined2)((ulong)*(undefined4 *)param_2 >> 0x10);
    iVar5 = (int)*(undefined4 *)param_2;
    iVar4 = *(int *)(iVar5 + 0x22);
    uVar3 = *(uint *)(iVar5 + 0x20);
  }
  local_18 = uVar3 + local_1c;
  local_16 = (iVar4 + (uint)CARRY2(uVar3,local_1c)) * 0x100 + local_1a;
  local_14 = param_5;
  uVar1 = local_14;
  local_14._0_2_ = (uint)param_5;
  uVar3 = (uint)local_14;
  local_10 = param_3 + (uint)local_14;
  local_14._2_2_ = (int)((ulong)param_5 >> 0x10);
  local_e = (param_4 + (uint)CARRY2(param_3,(uint)local_14)) * 0x100 + local_14._2_2_;
  local_8 = (int *)local_24;
  local_c = CONCAT22(pcVar7,0xeba);
  local_14 = uVar1;
  FUN_10b0_103e();
  local_8 = (int *)uVar3;
  local_c = param_1;
  local_e = 0x10b0;
  local_10 = 0xecd;
  FUN_10f0_0d55();
  return;
}



