/* Function: FUN_1000_1a11 at 1000:1a11 */

undefined2 __cdecl16far FUN_1000_1a11(int param_1,int param_2,int param_3)

{
  int *piVar1;
  int *piVar2;
  undefined2 uVar3;
  undefined4 local_a;
  undefined4 local_6;
  
  local_a = (int *)0x0;
  local_6 = (int *)CONCAT22(DAT_1150_410a,DAT_1150_4108);
  while( true ) {
    if (DAT_1150_4108 + DAT_1150_4124 * 3 <= (int *)local_6) break;
    if (*local_6 == param_1) goto LAB_1000_1b0e;
    if (((int *)local_a == (int *)0x0 && local_a._2_2_ == 0) && (*local_6 == 0)) {
      local_a = local_6;
    }
    local_6 = (int *)CONCAT22(local_6._2_2_,(int *)local_6 + 3);
  }
  if ((int *)local_a == (int *)0x0 && local_a._2_2_ == 0) {
    local_6 = (int *)CONCAT22(DAT_1150_410a,DAT_1150_4108);
    while( true ) {
      piVar2 = DAT_1150_4108 + DAT_1150_4124 * 3;
      if (piVar2 <= (int *)local_6) break;
      if (*local_6 == param_1) {
        if (((((int *)local_6)[2] & 0x800U) != 0) ||
           (*(int *)(((int *)local_6)[1] + 0x16) != -0x113)) goto LAB_1000_1b05;
      }
      local_6 = (int *)CONCAT22(local_6._2_2_,(int *)local_6 + 3);
    }
    piVar1 = (int *)FUN_1000_1994(10);
    local_6 = (int *)CONCAT22(piVar2,piVar1);
    if (piVar1 == (int *)0x0 && piVar2 == (int *)0x0) {
      return 0;
    }
LAB_1000_1b05:
    *local_6 = param_1;
LAB_1000_1b0e:
    uVar3 = (undefined2)((ulong)local_6 >> 0x10);
    ((int *)local_6)[2] = param_3;
    ((int *)local_6)[1] = param_2;
  }
  else {
    *local_a = param_1;
    ((int *)local_a)[2] = param_3;
    ((int *)local_a)[1] = param_2;
  }
  return 1;
}


