/* Function: FUN_1120_0000 at 1120:0000 */

bool __cdecl16far FUN_1120_0000(void)

{
  undefined4 *puVar1;
  int iVar2;
  undefined2 uVar3;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined4 uVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  
                    /* Segment:    37
                       Offset:     00065e00
                       Length:     1fcc
                       Min Alloc:  1fcc
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar6 = 2;
  uVar3 = GLOBALALLOC(0x1000,0xfff8,0);
  uVar4 = GLOBALLOCK((char *)s_AppEventMessage_1150_11da + 6,uVar3,uVar6);
  *(undefined2 *)0x3bf2 = (int)((ulong)uVar4 >> 0x10);
  *(undefined2 *)0x3bf0 = (int)uVar4;
  iVar2 = *(int *)0x3bf0;
  *(undefined2 *)0x8db2 = *(undefined2 *)0x3bf2;
  *(int *)0x8db0 = iVar2 + -8;
  *(undefined4 *)0x8db4 = *(undefined4 *)0x3bf0;
  if (*(long *)0x3bf0 != 0) {
    puVar1 = (undefined4 *)*(undefined4 *)0x3bf0;
    for (puVar5 = (undefined4 *)puVar1; puVar5 < (undefined4 *)*(undefined2 *)0x8db0;
        puVar5 = puVar5 + 2) {
      *(undefined4 *)CONCAT22((int)((ulong)puVar1 >> 0x10),puVar5) = 0xffffffff;
    }
  }
  *(undefined2 *)0x8dae = unaff_SS;
  *(undefined2 *)0x8dac = 0x8da0;
  *(undefined2 *)0x8daa = unaff_SS;
  *(undefined2 *)0x8da8 = 0x8da0;
  return *(long *)0x3bf0 != 0;
}


