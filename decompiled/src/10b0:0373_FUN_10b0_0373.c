/* Function: FUN_10b0_0373 at 10b0:0373 */

undefined2 __cdecl16far FUN_10b0_0373(void)

{
  int unaff_BP;
  undefined2 unaff_SS;
  long lVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  lVar1 = GETPROCADDRESS(0x1000,(char *)s__SCRIPTMAIN_1150_19fd,unaff_SS);
  if (lVar1 == 0) {
    lVar1 = 0;
    FUN_1050_19ba((char *)s_GetProcAddress_failed_1150_1a09);
  }
  return (int)lVar1;
}


