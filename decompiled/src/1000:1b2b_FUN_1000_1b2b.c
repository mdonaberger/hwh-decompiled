/* Function: FUN_1000_1b2b at 1000:1b2b */

int __cdecl16far FUN_1000_1b2b(int param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 in_DX;
  uint uVar4;
  int *piVar5;
  undefined2 unaff_SS;
  undefined4 local_e;
  
  uVar1 = FUN_1000_011b();
  *(undefined2 *)&DAT_1150_4126 = unaff_SS;
  if (*(int *)&DAT_1150_4108 == 0 && *(int *)&DAT_1150_410a == 0) {
    uVar2 = FUN_1000_1827();
    *(undefined2 *)&DAT_1150_410a = in_DX;
    *(undefined2 *)&DAT_1150_4108 = uVar2;
  }
  local_e = (int *)CONCAT22(*(undefined2 *)&DAT_1150_410a,(int *)*(undefined2 *)&DAT_1150_4108);
  while( true ) {
    piVar5 = (int *)(*(int *)&DAT_1150_4108 + *(int *)&DAT_1150_4124 * 6);
    if (piVar5 <= (int *)local_e) {
      iVar3 = FUN_1000_18cd();
      *(undefined2 *)&DAT_1150_412a = piVar5;
      *(int *)&DAT_1150_4128 = iVar3;
      FUN_1000_1a11(param_1,iVar3,piVar5);
      return iVar3;
    }
    if (*local_e == param_1) break;
    local_e = (int *)CONCAT22(local_e._2_2_,(int *)local_e + 3);
  }
  uVar4 = ((int *)local_e)[2];
  iVar3 = ((int *)local_e)[1];
  if (((uVar4 & 0x800) == 0) && (*(int *)(iVar3 + 0x16) == -0x113)) {
    *(uint *)&DAT_1150_412a = uVar4;
    *(int *)&DAT_1150_4128 = iVar3;
    return iVar3;
  }
  iVar3 = FUN_1000_18cd();
  *(uint *)&DAT_1150_412a = uVar4;
  *(int *)&DAT_1150_4128 = iVar3;
  ((int *)local_e)[2] = uVar4;
  ((int *)local_e)[1] = iVar3;
  return iVar3;
}


