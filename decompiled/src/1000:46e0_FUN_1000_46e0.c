/* Function: FUN_1000_46e0 at 1000:46e0 */

void __cdecl16far FUN_1000_46e0(int param_1,int param_2,undefined2 param_3)

{
  undefined2 uVar1;
  
  uVar1 = DAT_1150_0045;
  if (param_1 != 0 || param_2 != 0) {
    DAT_1150_0045 = param_3;
    FUN_1000_4473();
  }
  DAT_1150_0045 = uVar1;
  return;
}


