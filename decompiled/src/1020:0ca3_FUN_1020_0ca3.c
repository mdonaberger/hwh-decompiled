/* Function: FUN_1020_0ca3 at 1020:0ca3 */

void __cdecl16far
FUN_1020_0ca3(int *param_1,undefined2 param_2,undefined2 param_3,int param_4,int param_5,int param_6
             )

{
  char cVar1;
  int *piVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int ***local_c;
  
  FUN_1000_41cb();
  piVar2 = (int *)param_1;
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = -1;
  if (-1 < param_4) {
    iVar3 = 0;
    while ((iVar4 = -1, iVar3 < *param_1 && (iVar4 = iVar3, piVar2[iVar3 * 7 + 1] != param_4))) {
      iVar3 = iVar3 + 1;
    }
  }
  if ((iVar4 == -1) && (99 < *param_1)) {
    local_c = (int ***)s_Too_many_rects_in_one_time_slice_1150_1118;
    FUN_1050_1ac5();
    iVar4 = 0;
  }
  if (iVar4 == -1) {
    iVar4 = *param_1;
    *param_1 = *param_1 + 1;
    piVar2[iVar4 * 7 + 1] = param_4;
    local_c = (int ***)(piVar2 + iVar4 * 7 + 2);
    FUN_1000_480f(param_2,param_3);
    piVar2[iVar4 * 7 + 7] = param_6;
    piVar2[iVar4 * 7 + 6] = param_5;
  }
  else {
    local_c = (int ***)(piVar2 + iVar4 * 7 + 2);
    FUN_1100_0073(param_2,param_3,piVar2 + iVar4 * 7 + 2);
    piVar2[iVar4 * 7 + 7] = 0;
    piVar2[iVar4 * 7 + 6] = 0;
  }
  do {
    uVar6 = 0;
    for (iVar3 = 0; cVar1 = (char)((uint)uVar6 >> 8), iVar3 < *param_1; iVar3 = iVar3 + 1) {
      if ((iVar3 != iVar4) && (piVar2[iVar3 * 7 + 1] != -2)) {
        local_c = (int ***)&local_c;
        uVar6 = uVar5;
        cVar1 = FUN_1118_0de0(piVar2 + iVar3 * 7 + 2,uVar5,piVar2 + iVar4 * 7 + 2);
        if (cVar1 != '\0') {
          local_c = (int ***)(piVar2 + iVar4 * 7 + 2);
          FUN_1100_0073(piVar2 + iVar3 * 7 + 2,uVar5,piVar2 + iVar4 * 7 + 2);
          piVar2[iVar4 * 7 + 7] = 0;
          piVar2[iVar4 * 7 + 6] = 0;
          if (*param_1 + -1 != iVar3) {
            local_c = (int ***)(piVar2 + iVar3 * 7 + 1);
            FUN_1000_480f(piVar2 + *param_1 * 7 + -6,uVar5);
            if (*param_1 + -1 == iVar4) {
              iVar4 = iVar3;
            }
          }
          *param_1 = *param_1 + -1;
          cVar1 = '\x01';
          break;
        }
      }
    }
    if (cVar1 == '\0') {
      return;
    }
  } while( true );
}


