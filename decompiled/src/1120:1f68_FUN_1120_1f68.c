/* Function: FUN_1120_1f68 at 1120:1f68 */

undefined2 __cdecl16far
FUN_1120_1f68(undefined2 param_1,undefined2 param_2,undefined1 param_3,undefined2 param_4)

{
  undefined1 extraout_AH;
  undefined2 uVar1;
  undefined2 in_DX;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_1120_1cd9(param_1,param_2,CONCAT11(extraout_AH,param_3),param_4);
  if (CONCAT22(in_DX,uVar1) != 0) {
    CREATEPALETTE(0x1000,uVar1);
    FUN_1120_1a7a();
    return in_DX;
  }
  return 0;
}


