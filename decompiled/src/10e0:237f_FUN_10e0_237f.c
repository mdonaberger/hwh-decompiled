/* Function: FUN_10e0_237f at 10e0:237f */

uint __cdecl16far FUN_10e0_237f(undefined4 param_1,int param_2,int param_3)

{
  undefined2 *puVar1;
  int iVar2;
  byte extraout_AH;
  byte extraout_AH_00;
  undefined2 uVar3;
  byte extraout_AH_01;
  byte extraout_AH_02;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  undefined2 uVar8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar1 = (undefined2 *)FUN_1000_4598(0x10);
  if ((undefined2 *)CONCAT22(in_DX,puVar1) == (undefined2 *)0x0) {
    *(undefined2 *)0x2026 = 0x3ec;
    return (uint)puVar1 & 0xff00;
  }
  *(undefined2 *)CONCAT22(in_DX,puVar1) = 1;
  puVar1[1] = 1;
  *(undefined4 *)(puVar1 + 2) = param_1;
  puVar1[6] = param_2 / 8;
  puVar1[7] = param_2;
  *(ulong *)(puVar1 + 4) = (ulong)(uint)puVar1[6] * *(long *)(puVar1 + 2);
  uVar4 = unaff_SS;
  iVar2 = WAVEOUTOPEN(0x1000,1,0,0,0,0,0,unaff_SS,in_DX,0xffff,0x2024);
  if (iVar2 != 0) {
    FUN_1000_45f7(uVar4,in_DX);
    *(undefined2 *)0x2026 = 0x3ef;
    return (uint)extraout_AH << 8;
  }
  if (param_3 != 0) {
    FUN_1000_45f7(uVar4,in_DX);
    return (uint)CONCAT31((uint3)extraout_AH_00,1);
  }
  uVar6 = 0x2024;
  uVar5 = 0xffff;
  uVar7 = uVar4;
  uVar8 = in_DX;
  uVar3 = FUN_10a0_1241(uVar4,in_DX,0xffff,0x2024);
  iVar2 = WAVEOUTOPEN(0x10a0,0,1,0,0,uVar3,0,uVar4,in_DX,uVar5,uVar6);
  if (iVar2 != 0) {
    FUN_1000_45f7(uVar7,uVar8);
    FUN_10e0_0814();
    *(undefined2 *)0x2026 = 0x3f1;
    return (uint)extraout_AH_01 << 8;
  }
  FUN_1000_45f7(uVar7,uVar8);
  *(undefined2 *)0x758e = 1;
  *(undefined2 *)0x203a = 0;
  return (uint)CONCAT31((uint3)extraout_AH_02,1);
}


