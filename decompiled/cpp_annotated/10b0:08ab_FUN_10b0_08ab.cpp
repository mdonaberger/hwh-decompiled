//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:08ab_FUN_10b0_08ab.c
// Function: 10b0:08ab_FUN_10b0_08ab
// Address: 10b0:08ab
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_08ab at 10b0:08ab */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_08ab(char *param_1,char param_2,char param_3)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  bool local_d;
  char *local_c;
  undefined4 local_a;
  
  local_a = CONCAT22(0x8bd,(int)local_a);
  FUN_1000_41cb();
  if ((param_1 == (char *)0x0) || (*param_1 == '\0')) {
    return 0;
  }
  if (*(long *)0x193c != 0) {
    local_a = CONCAT22(*(undefined2 *)0x193c,param_1._2_2_);
    local_c = (char *)param_1;
    iVar1 = FUN_1000_153a();
    if (iVar1 == 0) {
      if (param_2 == '\0') {
        local_c = (char *)0x1;
      }
      else {
        local_c = (char *)0x2;
      }
      goto LAB_10b0_0913;
    }
  }
  local_c = (char *)0x3;
LAB_10b0_0913:
  local_a = 0;
  if (local_c == (char *)0x2) {
    local_a = 0x92b0000;
    FUN_10e0_0cc1();
    local_a = 0x10e00931;
    FUN_10b0_07b5();
    local_a = CONCAT22(0x939,(int)local_a);
    FUN_10e0_0cc1();
    local_a = CONCAT22(0x93d,(int)local_a);
    FUN_10b0_080e();
    local_a = CONCAT22(0x942,(int)local_a);
    FUN_10e0_0cc1();
    local_a = CONCAT22(0x946,(int)local_a);
    FUN_10b0_0707();
    local_a = CONCAT22(0x94b,(int)local_a);
    FUN_10e0_0cc1();
  }
  if (local_c == (char *)0x1) {
    local_a = CONCAT22(0x956,(int)local_a);
    FUN_10e0_0cc1();
    local_a = 0x10e0095c;
    FUN_10b0_07b5();
    local_a = CONCAT22(0x964,(int)local_a);
    FUN_10e0_0cc1();
    if (*(long *)0x193c != 0) {
      local_a = CONCAT22(*(int *)0x193c + 0x22,0x10e0);
      local_c = (char *)0x97c;
      FUN_1080_0035();
    }
    local_a = CONCAT22(0x984,(int)local_a);
    FUN_10e0_0cc1();
    local_a._0_2_ = (int)*(undefined4 *)0x193c;
    local_a = CONCAT22(0x991,(int)local_a);
    FUN_1018_0e30();
    local_a._2_2_ = (undefined4 *)(*(int *)0x193c + 0x22);
    local_a._0_2_ = 0x1018;
    uVar3 = 0x1080;
    local_c = (char *)0x9a4;
    local_d = (bool)FUN_1080_0000();
  }
  else {
    local_a = CONCAT22(0x9b1,(int)local_a);
    FUN_10b0_0730();
    local_a = CONCAT22(0x9b6,(int)local_a);
    FUN_10e0_0cc1();
    local_a = CONCAT22((char *)param_1,0x10e0);
    local_c = (char *)0x9c0;
    uVar3 = FUN_10b0_05e4();
    local_a = CONCAT22(in_DX,uVar3);
    local_d = local_a != 0;
    if (local_d) {
      local_a = CONCAT22((char *)param_1,0x10e0);
      local_c = (char *)0x9ea;
      iVar1 = FUN_10b0_001b();
      local_d = iVar1 != -1;
      local_a = CONCAT22(0xa05,(int)local_a);
      FUN_10e0_0cc1();
    }
    if (local_d != false) {
      local_a = CONCAT22((int)local_a + 0x22,0x10e0);
      local_c = (char *)0xa1a;
      local_d = (bool)FUN_1080_0000();
    }
    uVar3 = 0x10e0;
    local_a._2_2_ = (undefined4 *)0xa25;
    FUN_10e0_0cc1();
    if (local_d == false) {
      local_a = CONCAT22(&stack0xfffa,0x10e0);
      local_c = (char *)0xa53;
      FUN_10b0_0078();
      local_a._2_2_ = &local_a;
      local_a._0_2_ = 0x10e0;
      local_c = (char *)0xa5f;
      FUN_10b0_06cc();
    }
    else if (*(long *)0x193c != 0) {
      local_a._2_2_ = (undefined4 *)(int)local_a;
      local_c = (char *)*(undefined2 *)0x193c;
      local_d = true;
      local_a._0_2_ = *(undefined2 *)0x193e;
      FUN_10b0_0758();
    }
  }
  local_a._2_2_ = (undefined4 *)0xa67;
  FUN_10e0_0cc1();
  if (local_d == false) {
    uVar2 = 0;
  }
  else if (param_3 == '\0') {
    local_a = CONCAT22(&local_c,0x10e0);
    local_c = (char *)0xa9e;
    uVar2 = FUN_10b0_0842();
  }
  else {
    uVar2 = 0xffff;
    *(undefined2 *)0x1940 = local_c;
    *(undefined2 *)0x1942 = (int)local_a;
    *(undefined2 *)0x1944 = local_a._2_2_;
    *(undefined2 *)0x1946 = uVar3;
  }
  return uVar2;
}



