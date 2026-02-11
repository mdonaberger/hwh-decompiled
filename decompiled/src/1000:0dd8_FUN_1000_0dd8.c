/* Function: FUN_1000_0dd8 at 1000:0dd8 */

undefined2 __cdecl16far FUN_1000_0dd8(int *param_1)

{
  int *piVar1;
  
  if (*param_1 == 4) {
    piVar1 = (int *)param_1 + 0xb;
    piVar1[0] = 0;
    piVar1[1] = 0;
    piVar1[2] = 0;
    piVar1[3] = 0;
  }
  else if (*param_1 != 5) {
    return 0;
  }
  return 1;
}


