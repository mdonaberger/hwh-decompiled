/* Function: FUN_1120_1349 at 1120:1349 */

undefined2 __cdecl16far FUN_1120_1349(undefined4 *param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  uint uVar3;
  undefined2 *puVar4;
  ulong uVar5;
  undefined2 uVar6;
  long in_EDX;
  int unaff_BP;
  undefined4 uVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = FUN_1120_0e33(*(undefined2 *)param_1,*(undefined2 *)((int)(undefined4 *)param_1 + 2));
  uVar6 = (undefined2)in_EDX;
  uVar5 = (ulong)uVar3 | in_EDX << 0x10;
  puVar4 = (undefined2 *)FUN_1120_0d03(uVar5);
  if ((undefined2 *)CONCAT22(uVar6,puVar4) != (undefined2 *)0x0) {
    uVar1 = *(undefined2 *)CONCAT22(uVar6,puVar4);
    uVar7 = CONCAT22(puVar4[1],uVar1);
    puVar2 = (undefined2 *)*param_1;
    FUN_1120_103c(*puVar2,((undefined2 *)puVar2)[1],uVar1,puVar4[1],uVar5);
    *param_1 = uVar7;
    return 0;
  }
  return 0xff94;
}


