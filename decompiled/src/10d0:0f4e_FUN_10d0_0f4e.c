/* Function: FUN_10d0_0f4e at 10d0:0f4e */

undefined2 * __cdecl16far FUN_10d0_0f4e(undefined2 *param_1,undefined4 *param_2)

{
  undefined2 *puVar1;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 *puVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar1 = (undefined2 *)FUN_10d0_0f03((undefined4 *)param_2);
  puVar3 = (undefined2 *)CONCAT22(in_DX,puVar1);
  if ((param_2 != (undefined4 *)0x0) && (puVar3 == (undefined2 *)0x0)) {
    *param_1 = *(undefined2 *)((int)*param_2 + 2);
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    puVar1 = (undefined2 *)param_1;
    puVar1[1] = *(undefined2 *)((int)*param_2 + 4);
    puVar1[2] = *(undefined2 *)((int)*param_2 + 8);
    puVar1[3] = 0x7fff;
    puVar1[4] = *(undefined2 *)((int)*param_2 + 6);
    puVar1[5] = *(undefined2 *)((int)*param_2 + 4);
    puVar1[6] = *(undefined2 *)((int)*param_2 + 8);
    puVar1[7] = 0x7fff;
    puVar1[8] = 0x7fff;
    puVar3 = param_1;
  }
  return (undefined2 *)puVar3;
}


