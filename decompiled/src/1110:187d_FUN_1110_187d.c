/* Function: FUN_1110_187d at 1110:187d */

undefined2 __cdecl16far FUN_1110_187d(long param_1,long param_2,long param_3)

{
  long lVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  lVar1 = *(long *)0x3786;
  *(long *)0x3786 = param_1;
  *(long *)0x378a = *(long *)0x378a + (param_1 - lVar1) * param_2;
  lVar1 = *(long *)0x378a;
  *(long *)0x3782 = *(long *)0x3782 + lVar1 / param_3;
  *(long *)0x378a = *(long *)0x378a - (lVar1 / param_3) * param_3;
  return *(undefined2 *)0x3782;
}


