/* Function: FUN_1048_0000 at 1048:0000 */

undefined2 * __cdecl16far FUN_1048_0000(undefined2 *param_1)

{
  undefined2 *puVar1;
  int in_DX;
  int unaff_BP;
  undefined2 uVar2;
  
                    /* Segment:    10
                       Offset:     0001b600
                       Length:     1e9c
                       Min Alloc:  1e9c
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 == (undefined2 *)0x0) {
    puVar1 = (undefined2 *)FUN_1000_415e(0x13);
    param_1 = (undefined2 *)CONCAT22(in_DX,puVar1);
    if (puVar1 == (undefined2 *)0x0 && in_DX == 0) goto LAB_1048_006f;
  }
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  puVar1[1] = 0x1048;
  *param_1 = (char *)s_LoadGameButtonImage_1_1150_1424 + 4;
  *(undefined4 *)(puVar1 + 2) = 0;
  *(undefined4 *)(puVar1 + 4) = 0;
  *(undefined4 *)(puVar1 + 6) = 0;
  *(undefined1 *)(puVar1 + 8) = 1;
  *(undefined2 *)((int)puVar1 + 0x11) = 0;
LAB_1048_006f:
  return (undefined2 *)param_1;
}


