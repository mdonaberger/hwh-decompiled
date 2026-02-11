/* Function: FUN_1110_088a at 1110:088a */

undefined2 __cdecl16far FUN_1110_088a(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((*(int *)0x8b4c != 0) && (*(long *)0x62ce != 0)) {
    iVar1 = FUN_1128_0f01(*(undefined2 *)0x62ce,*(undefined2 *)0x62d0);
    if (iVar1 != 0) {
      iVar1 = TRANSLATEACCELERATOR
                        ((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10,param_1,param_2
                         ,*(undefined2 *)0x8b4c);
      if (iVar1 != 0) {
        return 1;
      }
    }
  }
  return 0;
}


