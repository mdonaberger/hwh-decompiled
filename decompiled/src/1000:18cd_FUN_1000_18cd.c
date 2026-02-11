/* Function: FUN_1000_18cd at 1000:18cd */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 * __cdecl16far FUN_1000_18cd(void)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  undefined2 in_DX;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  
  DAT_1150_4126 = unaff_SS;
  puVar2 = (undefined2 *)FUN_1000_1808(0x18);
  _DAT_1150_4128 = (undefined2 *)CONCAT22(in_DX,puVar2);
  puVar2[0xb] = 0xfeed;
  puVar1 = _DAT_1150_4128;
  if (*(int *)0x1a == -0x113) {
    DAT_1150_4128[1] = unaff_SS;
    *puVar1 = 0x10;
    uVar4 = (undefined2)((ulong)_DAT_1150_4128 >> 0x10);
    puVar2 = (undefined2 *)_DAT_1150_4128;
    puVar2[5] = unaff_SS;
    puVar2[4] = 0x16;
    uVar4 = (undefined2)((ulong)_DAT_1150_4128 >> 0x10);
    puVar2 = (undefined2 *)_DAT_1150_4128;
    puVar2[3] = unaff_SS;
    puVar2[2] = 0x14;
  }
  else {
    puVar2 = DAT_1150_4128 + 6;
    DAT_1150_4128[1] = DAT_1150_412a;
    *puVar1 = puVar2;
    uVar4 = DAT_1150_412a;
    puVar2 = DAT_1150_4128;
    puVar3 = DAT_1150_4128 + 8;
    DAT_1150_4128[3] = DAT_1150_412a;
    puVar2[2] = puVar3;
    uVar4 = DAT_1150_412a;
    puVar2 = DAT_1150_4128;
    puVar3 = DAT_1150_4128 + 9;
    DAT_1150_4128[5] = DAT_1150_412a;
    puVar2[4] = puVar3;
    uVar5 = (undefined2)((ulong)_DAT_1150_4128 >> 0x10);
    puVar2 = (undefined2 *)_DAT_1150_4128;
    puVar2[7] = 0;
    puVar2[6] = 0;
    ((undefined2 *)_DAT_1150_4128)[8] = 0xffff;
    uVar5 = FUN_1000_185a();
    uVar6 = (undefined2)((ulong)_DAT_1150_4128 >> 0x10);
    puVar2 = (undefined2 *)_DAT_1150_4128;
    puVar2[10] = uVar4;
    puVar2[9] = uVar5;
  }
  puVar2 = DAT_1150_4128;
  return puVar2;
}


