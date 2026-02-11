/* Function: FUN_10e0_22f6 at 10e0:22f6 */

undefined2 __cdecl16far FUN_10e0_22f6(void)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  int unaff_BP;
  undefined2 *puVar4;
  undefined2 *puVar5;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(int *)0x7584 == 0 && *(int *)0x7586 == 0) {
    FUN_10e0_22dd();
  }
  if (*(int *)0x7584 == 0 && *(int *)0x7586 == 0) {
    if (*(int *)0x204a < 6) {
      FUN_10e0_1bb4();
    }
    *(int *)0x204a = *(int *)0x204a + 1;
  }
  else {
    *(undefined2 *)0x204a = 0;
  }
  if (*(int *)0x7584 == 0 && *(int *)0x7586 == 0) {
    return 0;
  }
  puVar4 = (undefined2 *)0x7584;
  puVar5 = (undefined2 *)0x757a;
  for (iVar3 = 5; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar2 = *puVar1;
  }
  *(undefined4 *)0x7584 = 0;
  *(undefined4 *)0x7588 = 0;
  FUN_10e0_0000((char *)s_GetNextWaveBuf___ld_bytes_1150_26bb);
  return 1;
}


