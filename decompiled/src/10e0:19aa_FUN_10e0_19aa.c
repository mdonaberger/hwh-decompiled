/* Function: FUN_10e0_19aa at 10e0:19aa */

void __cdecl16far FUN_10e0_19aa(void)

{
  undefined2 uVar1;
  int unaff_BP;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  undefined2 *puVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar2 = 1;
  do {
    if (4 < iVar2) {
      FUN_10e0_0000();
      return;
    }
    puVar4 = (undefined2 *)
             CONCAT22(*(undefined2 *)(iVar2 * 4 + 0x7594),
                      (undefined2 *)*(undefined2 *)(iVar2 * 4 + 0x7592));
    while (puVar4 != (undefined2 *)0x0) {
      uVar3 = (undefined2)((ulong)puVar4 >> 0x10);
      if ((*(byte *)((undefined2 *)puVar4 + 0x1c) & 0x10) == 0) break;
      uVar1 = *puVar4;
      *(undefined2 *)(iVar2 * 4 + 0x7594) = ((undefined2 *)puVar4)[1];
      *(undefined2 *)(iVar2 * 4 + 0x7592) = uVar1;
      FUN_10e0_1859();
      puVar4 = (undefined2 *)
               CONCAT22(*(undefined2 *)(iVar2 * 4 + 0x7594),
                        (undefined2 *)*(undefined2 *)(iVar2 * 4 + 0x7592));
    }
    iVar2 = iVar2 + 1;
  } while( true );
}


