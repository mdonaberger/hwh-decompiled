/* Function: FUN_1130_0000 at 1130:0000 */

void __cdecl16far
FUN_1130_0000(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 unaff_SS;
  undefined1 local_104 [230];
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined1 *puStack_14;
  
                    /* Segment:    39
                       Offset:     0006a000
                       Length:     0b3f
                       Min Alloc:  0b3f
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb();
  (*(code *)*(undefined2 *)0x8ddc)();
  puStack_14 = local_104;
  uStack_16 = param_4;
  uStack_18 = param_3;
  uStack_1a = 0;
  uStack_1c = 0x1000;
  uStack_1e = 0x3a;
  MESSAGEBOX();
  return;
}


