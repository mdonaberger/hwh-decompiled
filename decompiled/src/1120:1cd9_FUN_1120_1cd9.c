/* Function: FUN_1120_1cd9 at 1120:1cd9 */

int __cdecl16far FUN_1120_1cd9(undefined4 *param_1,char param_2,long param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined4 *puVar4;
  uint uVar5;
  undefined2 in_DX;
  undefined2 uVar6;
  int unaff_SS;
  char *local_14;
  char **ppcStack_12;
  undefined4 local_e;
  int iVar7;
  
  FUN_1000_41cb();
  iVar1 = *(int *)((int)*param_1 + 6) + 1;
  local_e = 0x10001d01;
  iVar2 = FUN_1120_1a24();
  if (CONCAT22(in_DX,iVar2) != 0) {
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    if (param_2 == '\0') {
      local_e = CONCAT22(iVar2,0x1000);
      iVar7 = FUN_1120_1bae();
      iVar7 = iVar7 / 2;
      for (iVar3 = 0; iVar3 < iVar7; iVar3 = iVar3 + 1) {
        *(undefined1 *)(iVar2 + iVar3 * 4 + 7) = 0;
      }
      if (0x100 - iVar7 < iVar1) {
        iVar1 = 0x100 - iVar7;
      }
      while (iVar3 < iVar1) {
        local_e = CONCAT22(&local_14,*(undefined2 *)((int)(undefined4 *)param_1 + 2));
        ppcStack_12 = (char **)0x1000;
        local_14 = (char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc + 0x50;
        FUN_1000_480f();
        local_e = CONCAT22(&local_e,4);
        ppcStack_12 = &local_14;
        local_14 = (char *)0x1000;
        FUN_1120_1a9d();
        *(undefined4 *)(iVar2 + unaff_SS * 4 + 4) = local_e;
        iVar3 = unaff_SS + 1;
      }
      for (; iVar3 < 0x100 - iVar7; iVar3 = iVar3 + 1) {
        *(undefined1 *)(iVar2 + iVar3 * 4 + 7) = 4;
      }
      for (; iVar3 < 0x100; iVar3 = iVar3 + 1) {
        *(undefined1 *)(iVar2 + iVar3 * 4 + 7) = 0;
      }
    }
    else {
      local_e = CONCAT22(iVar2,0x1000);
      iVar3 = FUN_1120_1bae();
      if (0x100 < iVar1) {
        iVar1 = 0x100;
      }
      iVar7 = 0;
      while (iVar7 < iVar1) {
        local_e = CONCAT22(&local_14,*(undefined2 *)((int)(undefined4 *)param_1 + 2));
        ppcStack_12 = (char **)0x1000;
        local_14 = (char *)s_prefs_ini_1150_1d68;
        FUN_1000_480f();
        puVar4 = &local_e;
        if ((unaff_SS < iVar3 / 2) ||
           (puVar4 = (undefined4 *)(0x100 - iVar3 / 2), (int)puVar4 <= unaff_SS)) {
          uVar5 = (uint)puVar4 & 0xff00;
        }
        else {
          uVar5 = (uint)CONCAT31((uint3)(byte)((uint)puVar4 >> 8),4);
        }
        local_e = CONCAT22(&local_e,uVar5);
        ppcStack_12 = &local_14;
        local_14 = (char *)0x1000;
        FUN_1120_1a9d();
        *(undefined4 *)(iVar2 + unaff_SS * 4 + 4) = local_e;
        iVar7 = unaff_SS + 1;
      }
    }
    if (param_3 != 0) {
      for (iVar3 = 0; iVar3 < iVar1; iVar3 = iVar3 + 1) {
        *(undefined1 *)((int)param_3 + iVar3) = (char)iVar3;
      }
    }
  }
  return iVar2;
}


