/* Function: FUN_1000_415e at 1000:415e */

int __cdecl16far FUN_1000_415e(int param_1)

{
  int iVar1;
  int in_DX;
  int extraout_DX;
  
  if (param_1 == 0) {
    param_1 = 1;
  }
  while ((iVar1 = FUN_1000_4598(param_1), iVar1 == 0 && in_DX == 0 &&
         (DAT_1150_8e2c != (code *)0x0 || DAT_1150_8e2e != 0))) {
    FUN_1000_4134();
    (*DAT_1150_8e2c)();
    in_DX = extraout_DX;
  }
  return iVar1;
}


