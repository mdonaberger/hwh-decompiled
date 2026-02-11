/* Function: FUN_1030_0000 at 1030:0000 */

void __cdecl16far FUN_1030_0000(undefined4 *param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined4 *puVar3;
  
                    /* Segment:    7
                       Offset:     00013200
                       Length:     201b
                       Min Alloc:  201b
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined4 *)((undefined4 *)param_1)[1];
  ((undefined4 *)param_1)[1] = 0;
  while (puVar3 != (undefined4 *)0x0) {
    uVar2 = (undefined2)((ulong)puVar3 >> 0x10);
    *(undefined4 *)((int)(undefined4 *)puVar3 + 0x1b) = 0;
    *(undefined4 *)((int)(undefined4 *)puVar3 + 0x17) = 0;
    puVar1 = (undefined2 *)((int)*param_1 + 0x1c);
    (*(code *)*puVar1)(0x1000);
    puVar3 = param_1;
  }
  return;
}


