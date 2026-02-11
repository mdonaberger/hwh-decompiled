/* Function: FUN_1060_486b at 1060:486b */

void __cdecl16far FUN_1060_486b(undefined4 param_1,undefined4 param_2)

{
  undefined2 uVar1;
  int iVar2;
  char *pcVar3;
  undefined2 in_DX;
  undefined2 extraout_DX;
  int iVar4;
  int unaff_BP;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  int iVar8;
  undefined2 uVar9;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  if (((*(byte *)(iVar4 + 0x27) & 2) == 0) ||
     (*(long *)((int)param_2 + 0xc) - *(long *)((int)param_2 + 4) == *(long *)(iVar4 + 0x1b))) {
    FUN_1000_480f((int)param_2,param_2._2_2_,iVar4 + 0xb,uVar5);
  }
  else {
    uVar1 = FUN_1068_14ba();
    FUN_1068_0bad(uVar1,in_DX);
    iVar2 = iVar4 + 0xb;
    uVar6 = 0x1068;
    pcVar3 = (char *)s_Invalid_access_code_1150_4900 + 2;
    uVar7 = uVar5;
    FUN_1000_480f((int)param_2,param_2._2_2_,iVar2,uVar5);
    uVar1 = extraout_DX;
    while ((char *)CONCAT22(uVar6,pcVar3) != (char *)0x0) {
      iVar2 = 0;
      uVar7 = 0;
      iVar8 = (int)param_2;
      uVar9 = param_2._2_2_;
      FUN_1068_2499(0,0,0,0,0,0,0,0,(int)param_2,param_2._2_2_);
      if (*(long *)(iVar2 + 0x10) == 0) {
        pcVar3 = (char *)FUN_1068_0c92(iVar2,uVar7);
        uVar6 = uVar1;
      }
      else {
        uVar1 = *(undefined2 *)(iVar2 + 0x12);
        pcVar3 = (char *)*(undefined2 *)(iVar2 + 0x10);
        uVar6 = uVar1;
        iVar2 = iVar8;
        uVar7 = uVar9;
      }
    }
    *(long *)(iVar4 + 0x1b) = *(long *)((int)param_2 + 0xc) - *(long *)((int)param_2 + 4);
    FUN_1060_67dd(iVar4,uVar5,iVar2,uVar7);
    FUN_1060_67a1(iVar4,uVar5,0,0);
  }
  return;
}


