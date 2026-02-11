/* Function: FUN_1088_0000 at 1088:0000 */

void __cdecl16far FUN_1088_0000(undefined2 param_1,undefined2 param_2,char param_3)

{
  undefined2 in_DX;
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 uVar3;
  
                    /* Segment:    18
                       Offset:     00037c00
                       Length:     19e4
                       Min Alloc:  19e4
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_3 == '\0') {
    uVar3 = 999;
    if (*(long *)((int)*(undefined4 *)0x6350 + 6) != 0) {
      uVar2 = (undefined2)((ulong)*(undefined4 *)0x6350 >> 0x10);
      iVar1 = (int)*(undefined4 *)0x6350;
      uVar3 = *(undefined2 *)(iVar1 + 8);
      FUN_1120_162f(*(undefined2 *)(iVar1 + 6),uVar3);
    }
    uVar3 = FUN_1100_0649(uVar3);
    uVar2 = (undefined2)((ulong)*(undefined4 *)0x6350 >> 0x10);
    iVar1 = (int)*(undefined4 *)0x6350;
    *(undefined2 *)(iVar1 + 8) = in_DX;
    *(undefined2 *)(iVar1 + 6) = uVar3;
    FUN_10c0_123d(param_1,param_2);
  }
  else if (*(long *)((int)*(undefined4 *)0x6350 + 6) != 0) {
    uVar3 = (undefined2)((ulong)*(undefined4 *)0x6350 >> 0x10);
    iVar1 = (int)*(undefined4 *)0x6350;
    FUN_1098_0e11(param_1,param_2,*(undefined2 *)(iVar1 + 6),*(undefined2 *)(iVar1 + 8));
  }
  return;
}


