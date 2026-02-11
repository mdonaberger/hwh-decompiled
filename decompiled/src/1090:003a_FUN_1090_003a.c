/* Function: FUN_1090_003a at 1090:003a */

void __cdecl16far FUN_1090_003a(char *param_1)

{
  int unaff_BP;
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*param_1 != '\0') {
    uVar1 = (undefined2)((ulong)param_1 >> 0x10);
    FUN_1098_0f74(*(undefined2 *)((char *)param_1 + 1),*(undefined2 *)((char *)param_1 + 3));
  }
  return;
}


