/* Function: FUN_1120_153d at 1120:153d */

undefined2 __cdecl16far FUN_1120_153d(byte *param_1)

{
  undefined2 *puVar1;
  long lVar2;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  lVar2 = (long)(int)(*param_1 + 1);
  puVar1 = (undefined2 *)FUN_10a8_03dd(lVar2);
  uVar3 = 0;
  if ((undefined2 *)CONCAT22(in_DX,puVar1) != (undefined2 *)0x0) {
    uVar3 = *(undefined2 *)CONCAT22(in_DX,puVar1);
    FUN_1120_103c((byte *)param_1,param_1._2_2_,uVar3,puVar1[1],lVar2);
  }
  return uVar3;
}


