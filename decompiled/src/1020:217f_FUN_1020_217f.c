/* Function: FUN_1020_217f at 1020:217f */

void __cdecl16far FUN_1020_217f(void)

{
  char *pcVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined4 local_c;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  pcVar1 = (char *)s_SetIdle_1_1150_0fd7 + 0xb;
  pcVar1[0] = '\0';
  pcVar1[1] = '\0';
  pcVar1[2] = '\0';
  pcVar1[3] = '\0';
  if (*(long *)0x5648 != 0) {
    local_c = *(undefined4 *)0x5648;
    do {
      uVar2 = (undefined2)local_c;
      local_c = 0x100021bf;
      FUN_1020_201e(uVar2);
    } while (*(long *)0x5648 != 0x100021bf);
  }
  *(undefined4 *)0x5648 = 0;
  return;
}


