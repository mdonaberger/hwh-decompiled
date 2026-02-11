/* Function: FUN_10f8_0021 at 10f8:0021 */

undefined4 * __cdecl16far FUN_10f8_0021(int param_1)

{
  undefined2 uVar1;
  undefined4 *puVar2;
  undefined2 in_DX;
  int iVar3;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_10f8_0000(param_1);
  puVar2 = (undefined4 *)FUN_10a8_04ae(uVar1,in_DX);
  *(int *)((int)*(undefined4 *)CONCAT22(in_DX,puVar2) + 2) = param_1;
  uVar1 = (undefined2)((ulong)*(undefined4 *)CONCAT22(in_DX,puVar2) >> 0x10);
  iVar3 = (int)*(undefined4 *)CONCAT22(in_DX,puVar2) + param_1 * 4;
  *(undefined2 *)(iVar3 + 6) = 0xffff;
  *(undefined2 *)(iVar3 + 4) = 0xffff;
  return puVar2;
}


