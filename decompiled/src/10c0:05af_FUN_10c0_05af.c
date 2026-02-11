/* Function: FUN_10c0_05af at 10c0:05af */

void __cdecl16far FUN_10c0_05af(char *param_1)

{
  char *pcVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar1 = (char *)param_1;
  if ((pcVar1[0x10c] != '\0') && (*param_1 != '\0')) {
    (**(code **)(pcVar1 + 0x10d))
              (0x1000,*(undefined2 *)(pcVar1 + 0x111),*(undefined2 *)(pcVar1 + 0x113),
               *(undefined4 *)(pcVar1 + 0x115),0x21,pcVar1,uVar2,pcVar1 + 0x100,uVar2);
  }
  return;
}


