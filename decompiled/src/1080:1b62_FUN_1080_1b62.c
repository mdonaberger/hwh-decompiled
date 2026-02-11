/* Function: FUN_1080_1b62 at 1080:1b62 */

void __cdecl16far
FUN_1080_1b62(int param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (((-1 < param_1) && (param_1 < 8)) &&
     (*(int *)(param_1 * 7 + 0x6286) != 0 || *(int *)(param_1 * 7 + 0x6288) != 0)) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)(param_1 * 7 + 0x6286) + 0x20);
    (*(code *)*puVar1)(0x1000,*(undefined2 *)(param_1 * 7 + 0x6286),
                       *(undefined2 *)(param_1 * 7 + 0x6288),param_2,param_3,param_4);
  }
  return;
}


