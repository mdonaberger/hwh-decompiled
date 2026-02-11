/* Function: FUN_1000_360b at 1000:360b */

int __cdecl16far FUN_1000_360b(undefined2 param_1,undefined2 param_2,uint param_3,uint param_4)

{
  undefined2 uVar1;
  byte bVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint local_4;
  
  uVar1 = DAT_1150_0030;
  if ((param_3 & 0xc000) == 0) {
    param_3 = param_3 | DAT_1150_4610 & 0xc000;
  }
  local_4 = FUN_1000_357a(param_1,param_2,0);
  if ((local_4 == 0xffff) && (iVar3 = DAT_1150_4614, DAT_1150_4614 != 2)) {
LAB_1000_36a8:
    iVar3 = FUN_1000_1e9a(iVar3);
    return iVar3;
  }
  DAT_1150_0030 = uVar1;
  if ((param_3 & 0x100) != 0) {
    param_4 = param_4 & DAT_1150_4612;
    if ((param_4 & 0x180) == 0) {
      FUN_1000_1e9a(1);
    }
    if (local_4 == 0xffff) {
      local_4 = (uint)((param_4 & 0x80) == 0);
      if ((param_3 & 0xf0) == 0) {
        iVar3 = FUN_1000_35d6(local_4,param_1,param_2);
        if (iVar3 < 0) {
          return iVar3;
        }
        goto LAB_1000_3750;
      }
      iVar3 = FUN_1000_35d6(0,param_1,param_2);
      if (iVar3 < 0) {
        return iVar3;
      }
      FUN_1000_359e(iVar3);
    }
    else if ((param_3 & 0x400) != 0) {
      iVar3 = 0x50;
      goto LAB_1000_36a8;
    }
  }
  iVar3 = FUN_1000_379a(param_1,param_2,param_3);
  if (-1 < iVar3) {
    bVar2 = FUN_1000_3890(iVar3,0);
    if ((bVar2 & 0x80) == 0) {
      if ((param_3 & 0x200) != 0) {
        FUN_1000_35f5(iVar3);
      }
    }
    else {
      uVar4 = param_3 | 0x2000;
      uVar5 = param_3 & 0x8000;
      param_3 = uVar4;
      if (uVar5 != 0) {
        FUN_1000_3890(iVar3,1,bVar2 | 0x20,0);
      }
    }
    if ((((local_4 & 1) != 0) && ((param_3 & 0x100) != 0)) && ((param_3 & 0xf0) != 0)) {
      FUN_1000_357a(param_1,param_2,1,1);
    }
  }
LAB_1000_3750:
  if (-1 < iVar3) {
    DAT_1150_4c3c = 0x1000;
    DAT_1150_4c3a = (char *)s_Sorry__a_file_needed_for_the_ope_1150_1dcc + 0x96;
    if ((param_3 & 0x300) == 0) {
      uVar4 = 0;
    }
    else {
      uVar4 = 0x1000;
    }
    if ((local_4 & 1) == 0) {
      uVar5 = 0x100;
    }
    else {
      uVar5 = 0;
    }
    *(uint *)(iVar3 * 2 + 0x45ac) = uVar4 | param_3 & 0xf8ff | uVar5;
  }
  return iVar3;
}


