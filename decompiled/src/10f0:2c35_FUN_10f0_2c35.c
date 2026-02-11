/* Function: FUN_10f0_2c35 at 10f0:2c35 */

int __cdecl16far
FUN_10f0_2c35(undefined2 param_1,undefined2 param_2,long param_3,undefined2 param_4)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  int iVar3;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_3 == 0) {
    uVar1 = FUN_10f0_2a32(param_4);
    param_3 = CONCAT22(in_DX,uVar1);
  }
  iVar3 = (int)param_3;
  uVar1 = (undefined2)((ulong)param_3 >> 0x10);
  if ((param_3 != 0) && ((*(char *)(iVar3 + 2) != '\x01' || (*(long *)(iVar3 + 0x44) == 0)))) {
    FUN_10f0_202a(iVar3,uVar1);
  }
  if ((param_3 == 0) || (*(char *)(iVar3 + 2) != '\x01')) {
    FUN_10f0_2bb0(param_1,param_2);
  }
  else {
    FUN_10f0_2cdb(param_1,param_2,iVar3,uVar1);
  }
  if (param_3 != 0) {
    uVar2 = FUN_1110_18e5();
    *(undefined2 *)(iVar3 + 0x2a) = in_DX;
    *(undefined2 *)(iVar3 + 0x28) = uVar2;
  }
  return iVar3;
}


