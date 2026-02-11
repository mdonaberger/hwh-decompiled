/* Function: FUN_1068_0b6d at 1068:0b6d */

int __cdecl16far FUN_1068_0b6d(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  while (uVar2 = (undefined2)((ulong)param_1 >> 0x10), iVar1 = (int)param_1,
        *(long *)(iVar1 + 8) != 0) {
    param_1 = *(undefined4 *)(iVar1 + 8);
  }
  return iVar1;
}


