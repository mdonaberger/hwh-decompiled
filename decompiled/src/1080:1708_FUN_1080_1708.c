/* Function: FUN_1080_1708 at 1080:1708 */

void __cdecl16far FUN_1080_1708(int param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(char *)(param_1 * 7 + 0x628b) != '\0') {
    puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(param_1 * 7 + 0x6286) + 0x60);
    (*(code *)*puVar1)(0x1000,*(undefined2 *)(param_1 * 7 + 0x6286),
                       *(undefined2 *)(param_1 * 7 + 0x6288));
    *(undefined1 *)(param_1 * 7 + 0x628b) = 0;
    FUN_1080_1117(param_1,0xffff);
  }
  return;
}


