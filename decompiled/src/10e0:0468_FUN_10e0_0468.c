/* Function: FUN_10e0_0468 at 10e0:0468 */

undefined4 * __cdecl16far FUN_10e0_0468(void)

{
  undefined4 *puVar1;
  undefined2 in_DX;
  int unaff_BP;
  undefined4 *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar1 = (undefined4 *)FUN_10e0_039d();
  _local_8 = (undefined4 *)CONCAT22(in_DX,puVar1);
  if (((_local_8 != (undefined4 *)0x0) && (*(int *)*_local_8 != 1)) && (*(int *)*_local_8 != 2)) {
    return (undefined4 *)0x0;
  }
  return puVar1;
}


