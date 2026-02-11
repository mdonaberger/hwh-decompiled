/* Function: FUN_10e0_172c at 10e0:172c */

uint __cdecl16far FUN_10e0_172c(long param_1)

{
  uint uVar1;
  undefined4 *puVar2;
  int iVar3;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined4 *local_8;
  
  uVar1 = FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar2 = (undefined4 *)(ulong)uVar1;
  iVar3 = 1;
  do {
    if (4 < iVar3) {
      return (uint)puVar2 & 0xff00;
    }
    uVar1 = *(uint *)(iVar3 * 4 + 0x7594);
    puVar2 = (undefined4 *)(ulong)uVar1;
    _local_8 = (undefined4 *)CONCAT22(uVar1,(undefined4 *)*(undefined2 *)(iVar3 * 4 + 0x7592));
    while (_local_8 != (undefined4 *)0x0) {
      if (((undefined4 *)_local_8)[2] == param_1) {
        return (uint)CONCAT31((int3)((ulong)((undefined4 *)_local_8)[2] >> 8),1);
      }
      puVar2 = (undefined4 *)*_local_8;
      _local_8 = puVar2;
    }
    iVar3 = iVar3 + 1;
  } while( true );
}


