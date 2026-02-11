/* Function: FUN_10f0_3748 at 10f0:3748 */

void __cdecl16far FUN_10f0_3748(void)

{
  long *plVar1;
  uint uVar2;
  ulong uVar3;
  int unaff_BP;
  undefined2 unaff_SS;
  long *local_c;
  uint local_a;
  long *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_10f0_08a0();
  if (*(int *)0x884a != 0 || *(int *)0x884c != 0) {
    local_c = (long *)(*(uint *)0x884a + 0xe45c);
    local_a = (((char *)s_Engine_has_no_active_script__Qui_1150_1b9b + 8 < (char *)*(uint *)0x884a)
              + 1) * 0x100 + *(int *)0x884c;
    _local_8 = (long *)*(undefined4 *)0x884a;
    do {
      if (*_local_8 != 0) {
        local_a = 0x1000;
        local_c = (long *)((char *)s_stopMask_not_implemented_1150_378e + 0x11);
        FUN_10f0_36b8();
      }
      plVar1 = local_8 + 1;
      uVar3 = (ulong)_local_8 >> 0x10;
      uVar2 = (int)uVar3 + (uint)((long *)0xfffb < local_8) * 0x100;
      _local_8 = (long *)CONCAT22(uVar2,plVar1);
    } while ((uVar2 < local_a) || ((uVar2 == local_a && (plVar1 < local_c))));
  }
  return;
}


