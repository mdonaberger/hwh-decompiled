/* Function: FUN_10e0_2692 at 10e0:2692 */

int __cdecl16far FUN_10e0_2692(int param_1)

{
  uint uVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  int unaff_BP;
  undefined2 uVar4;
  undefined2 unaff_SS;
  undefined4 *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = *(uint *)(param_1 * 4 + 0x7594);
  puVar2 = (undefined4 *)(ulong)uVar1;
  _local_8 = (undefined4 *)CONCAT22(uVar1,(undefined4 *)*(undefined2 *)(param_1 * 4 + 0x7592));
  while (((_local_8 != (undefined4 *)0x0 &&
          (uVar4 = (undefined2)((ulong)_local_8 >> 0x10), puVar3 = (undefined4 *)_local_8,
          puVar2 = (undefined4 *)puVar3[5], (long)puVar3[8] <= (long)puVar2)) && (puVar3[2] != 0)))
  {
    *(byte *)(puVar3 + 0xe) = *(byte *)(puVar3 + 0xe) | 0x10;
    puVar2 = (undefined4 *)*_local_8;
    _local_8 = puVar2;
  }
  if (_local_8 != (undefined4 *)0x0) {
    return (int)CONCAT31((int3)((ulong)puVar2 >> 8),1);
  }
  return (int)((ulong)puVar2 >> 8) << 8;
}


