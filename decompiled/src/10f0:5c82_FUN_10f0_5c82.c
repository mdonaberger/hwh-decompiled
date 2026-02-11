/* Function: FUN_10f0_5c82 at 10f0:5c82 */

/* WARNING: Removing unreachable block (ram,0x10f05d0e) */
/* WARNING: Removing unreachable block (ram,0x10f05d14) */

void __cdecl16far FUN_10f0_5c82(undefined2 *param_1)

{
  int unaff_BP;
  undefined2 uVar1;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  do {
    if (param_1 == (undefined2 *)0x0) {
      uVar2 = 0;
      uVar1 = 1;
    }
    else {
      uVar2 = *param_1;
      uVar1 = 5;
    }
    FUN_1018_11f7(uVar1,0,0,0x23746f48,uVar2,0);
    FUN_10f0_5b02((undefined2 *)param_1);
  } while (param_1 != (undefined2 *)0x0);
  return;
}


