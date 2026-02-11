/* Function: FUN_10f0_0b3c at 10f0:0b3c */

void __cdecl16far FUN_10f0_0b3c(undefined4 param_1)

{
  undefined4 uVar1;
  int unaff_BP;
  undefined2 uVar2;
  undefined2 unaff_SS;
  undefined2 local_c;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = *(undefined4 *)0x8892;
  _local_c = CONCAT22(unaff_SS,0x884e);
  *(undefined4 *)((int)uVar1 + 0x48) = param_1;
  *(undefined4 *)0x8892 = param_1;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  *(undefined4 *)((int)param_1 + 0x44) = uVar1;
  *(undefined4 *)((int)param_1 + 0x48) = _local_c;
  return;
}


