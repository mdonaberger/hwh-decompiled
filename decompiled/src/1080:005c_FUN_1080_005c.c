/* Function: FUN_1080_005c at 1080:005c */

undefined2 __cdecl16far FUN_1080_005c(undefined4 param_1)

{
  undefined2 *puVar1;
  undefined2 uVar2;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = 0;
  if (*(long *)((int)*(undefined4 *)0x1938 + 0x14) != 0) {
    if (((char *)s_Call_to_null_engine_api__1150_1355)[0x19] != '\0') {
      FUN_1080_03cc(*(undefined2 *)0x6164,*(undefined2 *)0x6166);
      ((char *)s_Call_to_null_engine_api__1150_1355)[0x19] = '\0';
    }
    puVar1 = (undefined2 *)((int)*(undefined4 *)0x1938 + 0x14);
    uVar2 = (*(code *)*puVar1)(0x1000,param_1);
  }
  return uVar2;
}


