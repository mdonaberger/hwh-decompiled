/* Function: FUN_1050_1d9c at 1050:1d9c */

int __cdecl16far FUN_1050_1d9c(int *param_1,int *param_2)

{
  byte bVar1;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  bVar1 = (byte)((uint)*param_1 >> 8);
  if (*param_1 != *param_2) {
    return (uint)bVar1 << 8;
  }
  return CONCAT11(bVar1,1);
}


