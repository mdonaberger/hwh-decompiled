/* Function: FUN_1138_35cc at 1138:35cc */

undefined2 __cdecl16far FUN_1138_35cc(int param_1)

{
  int iVar1;
  undefined2 unaff_SS;
  
  if ((param_1 != -1) &&
     (iVar1 = FUN_1000_1398(*(int *)(param_1 + 2) + -8,*(undefined2 *)(param_1 + 4),0x40ff,
                            (char *)s_AnimateIdle_____a_>things__1150_114b + 5,8), iVar1 == 0)) {
    return *(undefined2 *)(param_1 + 0xc);
  }
  return 0xffff;
}


