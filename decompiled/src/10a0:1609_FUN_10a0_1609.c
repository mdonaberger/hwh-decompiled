/* Function: FUN_10a0_1609 at 10a0:1609 */

void __cdecl16far FUN_10a0_1609(undefined2 param_1,undefined2 param_2,undefined1 param_3)

{
  undefined2 *puVar1;
  undefined1 extraout_AH;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)0x6c64 + 0x1c);
  (*(code *)*puVar1)(0x1000,*(undefined2 *)0x6c64,*(undefined2 *)0x6c66,param_1,param_2,
                     CONCAT11(extraout_AH,param_3));
  return;
}


