/* Function: FUN_10c8_0000 at 10c8:0000 */

void __cdecl16far FUN_10c8_0000(undefined1 *param_1,long param_2)

{
  undefined1 uVar1;
  undefined1 *puVar2;
  int unaff_BP;
  long local_e;
  undefined1 *local_8;
  int iVar3;
  
                    /* Segment:    26
                       Offset:     0004ae00
                       Length:     1bac
                       Min Alloc:  1bac
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  _local_8 = param_1;
  local_e = param_2;
  while (puVar2 = _local_8, local_e != 0) {
    uVar1 = *_local_8;
    iVar3 = (int)((ulong)_local_8 >> 0x10);
    *puVar2 = local_8[1];
    local_8[1] = uVar1;
    _local_8 = (undefined1 *)
               CONCAT22(iVar3 + (uint)((undefined1 *)0xfffd < local_8) * 0x100,local_8 + 2);
    local_e = local_e + -1;
  }
  return;
}


