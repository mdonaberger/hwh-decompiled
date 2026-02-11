/* Function: FUN_1000_2b38 at 1000:2b38 */

int FUN_1000_2b38(uint *param_1)

{
  char *pcVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint *puVar5;
  undefined2 uVar6;
  undefined4 local_8;
  int local_4;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (uint *)param_1;
  if ((int)*param_1 < 0) {
    iVar2 = puVar5[3] + *param_1 + 1;
  }
  else {
    uVar4 = (int)*param_1 >> 0xf;
    iVar2 = (*param_1 ^ uVar4) - uVar4;
  }
  local_4 = iVar2;
  if ((puVar5[1] & 0x40) == 0) {
    local_8 = (char *)CONCAT22(puVar5[7],(char *)puVar5[6]);
    if ((int)*param_1 < 0) {
      while (iVar3 = iVar2 + -1, iVar2 != 0) {
        local_8 = (char *)CONCAT22(local_8._2_2_,(char *)local_8 + -1);
        iVar2 = iVar3;
        if (*local_8 == '\n') {
          local_4 = local_4 + 1;
        }
      }
    }
    else {
      while (pcVar1 = local_8, iVar3 = iVar2 + -1, iVar2 != 0) {
        local_8 = (char *)CONCAT22(local_8._2_2_,(char *)local_8 + 1);
        iVar2 = iVar3;
        if (*pcVar1 == '\n') {
          local_4 = local_4 + 1;
        }
      }
    }
  }
  return local_4;
}


