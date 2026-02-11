/* Function: FUN_10f0_0d55 at 10f0:0d55 */

void __cdecl16far FUN_10f0_0d55(int *param_1,undefined2 param_2)

{
  int iVar1;
  int in_DX;
  int *piVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  piVar2 = (int *)param_1;
  if (*(long *)(piVar2 + 4) == 0) {
    if (*param_1 < 30000) {
      FUN_1050_19ba((char *)s_ImageToRegion_called_on_Windows_f_1150_2ce5);
    }
    iVar1 = FUN_10d0_103d(param_2);
    piVar2[5] = in_DX;
    piVar2[4] = iVar1;
  }
  return;
}


