/* Function: FUN_1098_015b at 1098:015b */

bool __cdecl16far FUN_1098_015b(int *param_1)

{
  char **ppcVar1;
  undefined2 *puVar2;
  undefined4 uVar3;
  int iVar4;
  int in_DX;
  char **ppcVar5;
  undefined2 *puVar6;
  int unaff_SS;
  bool bVar7;
  int local_12;
  undefined2 local_10;
  char *local_e;
  char **local_c;
  int iVar8;
  int iVar9;
  
  FUN_1000_41cb();
  bVar7 = *(int *)((int)*(undefined4 *)param_1 + 4) == -1;
  local_10 = (uint)bVar7 << 8;
  if (!bVar7) {
    iVar4 = *(int *)((int)*(undefined4 *)param_1 + 6) + 1;
    *(undefined2 *)((int)*(undefined4 *)param_1 + 4) = 0xffff;
    for (iVar8 = 0; iVar8 < iVar4; iVar8 = iVar8 + 1) {
      local_c = &local_e;
      local_10 = *param_1 + iVar8 * 8 + 10;
      local_e = (char *)((int *)param_1)[1];
      local_12 = 0x1000;
      FUN_1000_480f();
      if (((local_e == (char *)0xfffe) && (local_c == (char **)0xfffe)) && (unaff_SS == -2)) {
        local_c = (char **)0xfe00;
        local_e = (char *)0xfe00;
      }
      else if (((local_e == (char *)0x0) && (local_c == (char **)0x0)) && (unaff_SS == 0)) {
        local_c = (char **)0x100;
        local_e = (char *)0x100;
      }
      ppcVar5 = &local_e;
      uVar3 = *(undefined4 *)param_1;
      in_DX = iVar8 * 8;
      puVar6 = (undefined2 *)((int)uVar3 + in_DX + 10);
      for (iVar9 = 3; iVar9 != 0; iVar9 = iVar9 + -1) {
        puVar2 = puVar6;
        puVar6 = puVar6 + 1;
        ppcVar1 = ppcVar5;
        ppcVar5 = ppcVar5 + 1;
        *puVar2 = *ppcVar1;
      }
    }
    local_c = (char **)&local_12;
    local_e = (char *)0x1000;
    local_10 = 0x24c;
    local_c = (char **)FUN_1120_1c90();
    iVar8 = local_12 / 2;
    if (iVar4 < local_12 / 2) {
      iVar8 = iVar4;
    }
    if (0x100 < iVar4) {
      iVar4 = 0x100;
    }
    for (iVar9 = 0; iVar9 < iVar8; iVar9 = iVar9 + 1) {
      *(int *)((int)*(undefined4 *)param_1 + iVar9 * 8 + 10) =
           (uint)*(byte *)((int)local_c + iVar9 * 4 + 4) << 8;
      *(int *)((int)*(undefined4 *)param_1 + iVar9 * 8 + 0xc) =
           (uint)*(byte *)((int)local_c + iVar9 * 4 + 5) << 8;
      *(int *)((int)*(undefined4 *)param_1 + iVar9 * 8 + 0xe) =
           (uint)*(byte *)((int)local_c + iVar9 * 4 + 6) << 8;
    }
    for (iVar8 = 0x100 - iVar8; iVar8 < iVar4; iVar8 = iVar8 + 1) {
      *(int *)((int)*(undefined4 *)param_1 + iVar8 * 8 + 10) =
           (uint)*(byte *)((int)local_c + iVar8 * 4 + 4) << 8;
      *(int *)((int)*(undefined4 *)param_1 + iVar8 * 8 + 0xc) =
           (uint)*(byte *)((int)local_c + iVar8 * 4 + 5) << 8;
      *(int *)((int)*(undefined4 *)param_1 + iVar8 * 8 + 0xe) =
           (uint)*(byte *)((int)local_c + iVar8 * 4 + 6) << 8;
    }
    local_e = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
    local_10 = 0x394;
    FUN_1120_1a7a();
  }
  return local_10._1_1_ == '\0';
}


