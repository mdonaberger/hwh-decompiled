/* Function: FUN_10e0_0d68 at 10e0:0d68 */

void __cdecl16far FUN_10e0_0d68(int param_1)

{
  int unaff_BP;
  undefined2 unaff_SS;
  undefined4 *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  for (_local_8 = (undefined4 *)
                  CONCAT22(*(undefined2 *)(param_1 * 4 + 0x7594),
                           (undefined4 *)*(undefined2 *)(param_1 * 4 + 0x7592));
      _local_8 != (undefined4 *)0x0; _local_8 = (undefined4 *)*_local_8) {
    *(byte *)((undefined4 *)_local_8 + 0xe) = *(byte *)((undefined4 *)_local_8 + 0xe) | 0x10;
  }
  return;
}


