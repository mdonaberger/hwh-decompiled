/* Function: FUN_10f8_0521 at 10f8:0521 */

void __cdecl16far FUN_10f8_0521(undefined4 param_1,undefined4 param_2)

{
  int iVar1;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  for (iVar1 = 0; iVar1 < 0x100; iVar1 = iVar1 + 1) {
    *(undefined1 *)((int)param_2 + (uint)*(byte *)((int)param_1 + iVar1)) = (char)iVar1;
  }
  return;
}


