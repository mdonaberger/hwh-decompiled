/* Function: FUN_10f0_63a6 at 10f0:63a6 */

void __cdecl16far FUN_10f0_63a6(void)

{
  undefined4 uVar1;
  int unaff_BP;
  undefined2 uVar2;
  char *pcVar3;
  char *pcVar4;
  undefined2 unaff_SS;
  undefined4 local_c;
  
  pcVar3 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x88a2 != 0) {
    local_c = *(long *)((int)*(undefined4 *)0x88a2 + 4);
    while (local_c != *(long *)0x88a2) {
      uVar2 = (undefined2)((ulong)local_c >> 0x10);
      pcVar4 = pcVar3;
      if (*(long *)((int)local_c + 0x10) != 0) {
        local_c = *(long *)((int)local_c + 0x10);
        pcVar4 = (char *)0x1098;
        FUN_1098_202b(local_c);
      }
      uVar2 = (undefined2)local_c;
      pcVar3 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8;
      local_c = CONCAT22(pcVar4,0x6401);
      FUN_1120_0833(uVar2);
    }
    *(undefined2 *)0x88a6 = 0;
    uVar1 = *(undefined4 *)0x88a2;
    *(undefined4 *)*(undefined4 *)0x88a2 = uVar1;
    *(undefined4 *)((int)*(undefined4 *)0x88a2 + 4) = uVar1;
  }
  return;
}


