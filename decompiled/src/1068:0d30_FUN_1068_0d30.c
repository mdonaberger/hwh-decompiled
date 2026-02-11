/* Function: FUN_1068_0d30 at 1068:0d30 */

int __cdecl16far FUN_1068_0d30(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined4 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  while( true ) {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    if (*(long *)(iVar1 + 0xc) != 0) {
      uVar3 = *(undefined4 *)(iVar1 + 0xc);
      while( true ) {
        uVar2 = (undefined2)((ulong)uVar3 >> 0x10);
        iVar1 = (int)uVar3;
        if (*(char *)(iVar1 + 0x18) == '\0') {
          return iVar1;
        }
        if (*(long *)(iVar1 + 0x14) == 0) break;
        uVar3 = *(undefined4 *)(iVar1 + 0x14);
        while (uVar2 = (undefined2)((ulong)uVar3 >> 0x10), *(long *)((int)uVar3 + 0x10) != 0) {
          uVar3 = *(undefined4 *)((int)uVar3 + 0x10);
        }
      }
      return 0;
    }
    if ((*(long *)(iVar1 + 8) == 0) || (*(char *)((int)*(undefined4 *)(iVar1 + 8) + 0x18) == '\0'))
    break;
    param_1 = *(undefined4 *)(iVar1 + 8);
  }
  return 0;
}


