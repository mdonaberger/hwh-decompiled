/* Function: FUN_1000_2a5a at 1000:2a5a */

int __cdecl16far FUN_1000_2a5a(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  int local_a;
  int local_8;
  undefined4 local_6;
  
  local_a = 0;
  local_8 = DAT_1150_45aa;
  local_6 = &DAT_1150_41c2;
  while (local_8 != 0) {
    uVar5 = (undefined2)((ulong)local_6 >> 0x10);
    piVar4 = (int *)local_6;
    if (*local_6 < 0) {
      iVar2 = piVar4[3] + *local_6 + 1;
      *local_6 = *local_6 - iVar2;
      iVar3 = piVar4[5];
      iVar1 = piVar4[4];
      piVar4[7] = iVar3;
      piVar4[6] = iVar1;
      iVar3 = FUN_1000_33cc((int)(char)piVar4[2],iVar1,iVar3,iVar2);
      if (iVar3 != iVar2) {
        if ((*(byte *)((int)piVar4 + 3) & 2) == 0) {
          piVar4[1] = piVar4[1] | 0x10;
        }
      }
      local_a = local_a + 1;
    }
    local_6 = (int *)CONCAT22(uVar5,piVar4 + 10);
    local_8 = local_8 + -1;
  }
  return local_a;
}


