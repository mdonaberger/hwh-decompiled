/* Function: FUN_1128_0000 at 1128:0000 */

undefined2 __cdecl16far FUN_1128_0000(void)

{
  undefined4 *puVar1;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 uVar2;
  
                    /* Segment:    38
                       Offset:     00068400
                       Length:     1674
                       Min Alloc:  1674
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar1 = (undefined4 *)FUN_1120_0d03(10);
  uVar2 = 0;
  if ((undefined4 *)CONCAT22(in_DX,puVar1) != (undefined4 *)0x0) {
    **(undefined2 **)CONCAT22(in_DX,puVar1) = 10;
    uVar2 = 0;
    FUN_1118_0c32(iRam00000000 + 2,uRam00000002,0,0);
  }
  return uVar2;
}


