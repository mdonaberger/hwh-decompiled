/* Function: FUN_1000_4b6f at 1000:4b6f */

undefined2 __cdecl16far FUN_1000_4b6f(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  int iVar1;
  undefined2 uVar2;
  
  iVar1 = FUN_1000_4b48(param_1);
  if (iVar1 == -1) {
    DAT_1150_0030 = 0x13;
    uVar2 = 0xffff;
  }
  else {
    uVar2 = *(undefined2 *)(iVar1 * 4 + 0x4c80);
    *(undefined2 *)(iVar1 * 4 + 0x4c82) = param_3;
    *(undefined2 *)(iVar1 * 4 + 0x4c80) = param_2;
  }
  return uVar2;
}


