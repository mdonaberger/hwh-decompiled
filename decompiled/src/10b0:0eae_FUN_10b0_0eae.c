/* Function: FUN_10b0_0eae at 10b0:0eae */

void __cdecl16far FUN_10b0_0eae(undefined4 param_1)

{
  int iVar1;
  long *plVar2;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = 8;
  plVar2 = (long *)s_windows_1150_0f5e;
  do {
    if (*plVar2 == *(long *)((int)param_1 + 0x18)) {
                    /* WARNING: Could not recover jumptable at 0x10b00ee7. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (*(code *)*(undefined2 *)((int)plVar2 + iVar1 * 2 + 0x10))();
      return;
    }
    plVar2 = plVar2 + 1;
    iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
  return;
}


