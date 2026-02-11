/* Function: FUN_1128_0a19 at 1128:0a19 */

void __cdecl16far FUN_1128_0a19(undefined2 *param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  *(undefined4 *)(puVar1 + 4) = 0xcf0000;
  puVar1[3] = 0x8000;
  puVar1[2] = 0x8000;
  puVar1[1] = 0x8000;
  *param_1 = 0x8000;
  return;
}


