/* Function: FUN_10b0_0152 at 10b0:0152 */

undefined2 __cdecl16far FUN_10b0_0152(void)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  long lVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_1080_005c((long)*(char *)0x62e2);
  lVar2 = CONCAT22(in_DX,uVar1);
  *(undefined1 *)0x62e2 = 0;
  if (lVar2 == 0) {
    FUN_1050_19ba((char *)s_Play_function_returned_kStatusEr_1150_1986);
    lVar2 = -1;
  }
  return (int)lVar2;
}


