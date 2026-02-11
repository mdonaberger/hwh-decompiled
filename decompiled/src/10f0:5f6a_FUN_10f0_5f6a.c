/* Function: FUN_10f0_5f6a at 10f0:5f6a */

undefined2 __cdecl16far FUN_10f0_5f6a(undefined2 param_1,undefined4 param_2)

{
  undefined4 *puVar1;
  undefined2 in_DX;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined4 *puVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar1 = (undefined4 *)FUN_10a8_060b(0x1d);
  puVar4 = (undefined4 *)CONCAT22(in_DX,puVar1);
  uVar3 = 0;
  if (puVar4 != (undefined4 *)0x0) {
    puVar1[1] = *(undefined4 *)0x88a2;
    *puVar4 = *(undefined4 *)*(undefined4 *)0x88a2;
    uVar3 = (undefined2)((ulong)*(undefined4 *)*(undefined4 *)0x88a2 >> 0x10);
    iVar2 = (int)*(undefined4 *)*(undefined4 *)0x88a2;
    *(undefined2 *)(iVar2 + 6) = in_DX;
    *(undefined2 *)(iVar2 + 4) = puVar1;
    *(undefined4 **)*(undefined4 *)0x88a2 = puVar4;
    *(undefined4 *)((int)puVar1 + 0x19) = 0;
    *(int *)0x88a6 = *(int *)0x88a6 + 1;
    *(undefined2 *)(puVar1 + 2) = *(undefined2 *)0x88a6;
    *(undefined2 *)((int)puVar1 + 10) = 0;
    iVar2 = 0x10a8;
    uVar3 = FUN_10f0_2a0f();
    *(undefined2 *)(iVar2 + 0xe) = puVar1;
    *(undefined2 *)(iVar2 + 0xc) = uVar3;
    *(undefined4 *)(iVar2 + 0x14) = param_2;
    *(undefined1 *)(iVar2 + 0x18) = *(undefined1 *)0x2b5e;
    *(undefined4 *)(iVar2 + 0x10) = 0;
    FUN_1088_0aa8();
    uVar3 = 0;
    FUN_10f0_6824(0);
  }
  return uVar3;
}


