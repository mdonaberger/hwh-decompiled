/* Function: FUN_1000_4614 at 1000:4614 */

undefined2 __cdecl16far FUN_1000_4614(int param_1,int param_2,undefined2 param_3)

{
  undefined2 uVar1;
  undefined2 unaff_DI;
  
  uVar1 = DAT_1150_0045;
  if (param_1 == 0 && param_2 == 0) {
    unaff_DI = 0;
  }
  else {
    DAT_1150_0045 = param_3;
    FUN_1000_4263();
  }
  DAT_1150_0045 = uVar1;
  return unaff_DI;
}


