/* Function: FUN_1078_0000 at 1078:0000 */

void __cdecl16far FUN_1078_0000(void)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  
                    /* Segment:    16
                       Offset:     00032200
                       Length:     1cda
                       Min Alloc:  1cda
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_10a8_060b(8);
  *(undefined2 *)0x615e = in_DX;
  *(undefined2 *)0x615c = uVar1;
  uVar1 = FUN_10a8_060b(0x5c4);
  *(undefined2 *)0x6162 = in_DX;
  *(undefined2 *)0x6160 = uVar1;
  if (*(long *)0x6160 != 0) {
    FUN_1078_036d(*(undefined2 *)0x6160,*(undefined2 *)0x6162);
  }
  if (*(long *)0x615c != 0) {
    *(undefined4 *)*(undefined4 *)0x615c = *(undefined4 *)0x6160;
    uVar1 = FUN_10f8_1555();
    uVar3 = (undefined2)((ulong)*(undefined4 *)0x615c >> 0x10);
    iVar2 = (int)*(undefined4 *)0x615c;
    *(undefined2 *)(iVar2 + 6) = in_DX;
    *(undefined2 *)(iVar2 + 4) = uVar1;
  }
  return;
}


