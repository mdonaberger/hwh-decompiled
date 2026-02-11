/* Function: FUN_1080_0000 at 1080:0000 */

undefined1 __cdecl16far FUN_1080_0000(undefined4 param_1)

{
  undefined2 *puVar1;
  undefined1 uVar2;
  int unaff_BP;
  undefined2 unaff_SS;
  
                    /* Segment:    17
                       Offset:     00035800
                       Length:     1d32
                       Min Alloc:  1d32
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = 1;
  if (*(long *)((int)param_1 + 0xc) != 0) {
    puVar1 = (undefined2 *)((int)param_1 + 0xc);
    uVar2 = (*(code *)*puVar1)();
  }
  return uVar2;
}


