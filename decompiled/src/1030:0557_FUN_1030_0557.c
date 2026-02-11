/* Function: FUN_1030_0557 at 1030:0557 */

undefined2 * __cdecl16far FUN_1030_0557(undefined2 *param_1,undefined4 param_2)

{
  undefined2 *puVar1;
  int in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 == (undefined2 *)0x0) {
    puVar1 = (undefined2 *)FUN_1000_415e(0x59);
    param_1 = (undefined2 *)CONCAT22(in_DX,puVar1);
    if (puVar1 == (undefined2 *)0x0 && in_DX == 0) goto LAB_1030_063d;
  }
  FUN_1030_007a((undefined2 *)param_1,param_1._2_2_);
  ((undefined2 *)param_1)[1] = 0x1030;
  *param_1 = 0x1fc9;
  FUN_1000_480f((int)param_2 + 0x1a,param_2._2_2_,(undefined2 *)param_1 + 0xd,param_1._2_2_);
  *(undefined4 *)((undefined2 *)param_1 + 0x1e) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 0x20) = *(undefined4 *)((int)param_2 + 0x40);
  *(undefined4 *)((undefined2 *)param_1 + 6) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 4) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 9) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 0xb) = 0;
  ((undefined2 *)param_1)[8] = *(undefined2 *)((int)param_2 + 0x10);
  *(undefined4 *)((undefined2 *)param_1 + 0x22) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 0x24) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 0x26) = 0;
  *(undefined1 *)((undefined2 *)param_1 + 0x2c) = 0;
LAB_1030_063d:
  *(long *)0x10 = *(long *)0x10 + 1;
  return (undefined2 *)param_1;
}


