/* Function: FUN_1020_211d at 1020:211d */

void __cdecl16far FUN_1020_211d(void)

{
  int unaff_BP;
  undefined2 unaff_SS;
  undefined4 *local_c;
  undefined4 *puVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x5648 != 0) {
    puVar1 = (undefined4 *)*(undefined4 *)0x5648;
    do {
      local_c = (undefined4 *)*puVar1;
      if (*(char *)((int)(undefined4 *)puVar1 + 0x2d) != '\0') {
        local_c = (undefined4 *)0x1000215e;
        FUN_1020_206c((undefined4 *)puVar1);
      }
      puVar1 = local_c;
    } while (local_c != (undefined4 *)*(long *)0x5648);
  }
  return;
}


