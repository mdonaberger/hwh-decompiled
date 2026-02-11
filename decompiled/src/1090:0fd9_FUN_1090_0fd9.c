/* Function: FUN_1090_0fd9 at 1090:0fd9 */

void __cdecl16far FUN_1090_0fd9(undefined4 *param_1)

{
  undefined4 *puVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined4 *)param_1;
  puVar1[4] = 0xffff8001;
  puVar1[3] = 0xffff8001;
  puVar1[2] = 0xffff8001;
  puVar1[1] = 0xffff8001;
  *param_1 = 0xffff8001;
  return;
}


