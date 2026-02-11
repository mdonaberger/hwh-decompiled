/* Function: FUN_1058_0134 at 1058:0134 */

void __cdecl16far FUN_1058_0134(undefined2 param_1,undefined2 param_2,undefined1 param_3)

{
  undefined2 *puVar1;
  undefined1 extraout_AH;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar1 = (undefined2 *)((int)*(undefined4 *)((int)*(undefined4 *)0x6350 + 1) + 0xc);
  (*(code *)*puVar1)(0x1000,*(undefined2 *)0x6350,*(undefined2 *)0x6352,param_1,param_2,
                     CONCAT11(extraout_AH,param_3));
  FUN_1058_0000();
  return;
}


