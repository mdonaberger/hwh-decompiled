/* Function: FUN_1030_007a at 1030:007a */

undefined2 * __cdecl16far FUN_1030_007a(undefined2 *param_1)

{
  undefined2 *puVar1;
  int in_DX;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 == (undefined2 *)0x0) {
    puVar1 = (undefined2 *)FUN_1000_415e(8);
    param_1 = (undefined2 *)CONCAT22(in_DX,puVar1);
    if (puVar1 == (undefined2 *)0x0 && in_DX == 0) goto LAB_1030_00c0;
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  ((undefined2 *)param_1)[1] = 0x1030;
  *param_1 = 0x1fd5;
  *(undefined4 *)((undefined2 *)param_1 + 2) = 0;
LAB_1030_00c0:
  *(long *)0x10 = *(long *)0x10 + 1;
  return (undefined2 *)param_1;
}


