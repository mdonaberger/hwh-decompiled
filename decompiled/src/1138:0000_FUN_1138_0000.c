/* Function: FUN_1138_0000 at 1138:0000 */

void __cdecl16far FUN_1138_0000(void)

{
  undefined2 in_AX;
  undefined2 uVar1;
  int in_BX;
  undefined2 *puVar2;
  int unaff_BP;
  undefined2 unaff_SI;
  undefined2 unaff_SS;
  
                    /* Segment:    40
                       Offset:     0006ae00
                       Length:     3d64
                       Min Alloc:  3d64
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  puVar2 = (undefined2 *)(*(int *)(in_BX + 4) + unaff_BP);
  puVar2[3] = in_BX;
  puVar2[4] = in_AX;
  puVar2[5] = &stack0x0004;
  uVar1 = FUN_1000_011b();
  puVar2[7] = uVar1;
  puVar2[8] = unaff_SI;
  puVar2[1] = (char *)s_PlayMoviSndBufferWin_flag____d__l_1150_282d + 0xc;
  puVar2[2] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
  puVar2[6] = 0;
  puVar2[9] = 0;
  puVar2[0xd] = *(undefined2 *)0x10;
  puVar2[0xe] = *(undefined2 *)0x12;
  *puVar2 = *(undefined2 *)0x14;
  *(undefined2 *)0x14 = puVar2;
  return;
}


