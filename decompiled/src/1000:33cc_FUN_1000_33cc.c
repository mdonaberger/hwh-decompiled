/* Function: FUN_1000_33cc at 1000:33cc */

int __cdecl16far FUN_1000_33cc(uint param_1,char *param_2,undefined2 param_3,int param_4)

{
  uint *puVar1;
  char *pcVar2;
  uint uVar3;
  char *pcVar4;
  int iVar5;
  undefined2 unaff_SS;
  char local_92 [130];
  undefined4 local_10;
  char local_b;
  int local_a;
  char *local_8;
  undefined2 uVar6;
  int local_4;
  
  if (param_1 < DAT_1150_45aa) {
    if (param_4 + 1U < 2) {
      iVar5 = 0;
    }
    else {
      if ((*(byte *)(param_1 * 2 + 0x45ad) & 8) != 0) {
        FUN_1000_1f04(param_1,0,0,2);
      }
      if ((*(byte *)(param_1 * 2 + 0x45ad) & 0x40) == 0) {
        iVar5 = FUN_1000_3808(param_1,param_2,param_3,param_4);
      }
      else {
        puVar1 = (uint *)(param_1 * 2 + 0x45ac);
        *puVar1 = *puVar1 & 0xfdff;
        local_10 = (char *)CONCAT22(param_3,param_2);
        local_a = param_4;
        do {
          _local_8 = (char *)CONCAT22(unaff_SS,local_92);
          do {
            pcVar4 = local_10;
            if (local_a == 0) {
              local_4 = (int)local_8 - (int)local_92;
              if (local_4 == 0) {
                return param_4;
              }
              iVar5 = FUN_1000_3808(param_1,local_92);
              if (iVar5 == local_4) {
                return param_4;
              }
              if (iVar5 == -1) {
                return -1;
              }
              iVar5 = param_4 + iVar5;
              goto LAB_1000_3523;
            }
            local_a = local_a + -1;
            local_10 = (char *)CONCAT22(local_10._2_2_,(char *)local_10 + 1);
            local_b = *pcVar4;
            if (local_b == '\n') {
              *_local_8 = '\r';
              uVar6 = (undefined2)((ulong)_local_8 >> 0x10);
              _local_8 = (char *)CONCAT22(uVar6,local_8 + 1);
            }
            *_local_8 = local_b;
            pcVar2 = local_8 + 1;
            uVar6 = (undefined2)((ulong)_local_8 >> 0x10);
            _local_8 = (char *)CONCAT22(uVar6,pcVar2);
            uVar3 = (uint)(pcVar2 < local_92);
          } while (((int)-uVar3 < 0) ||
                  ((uVar3 == 0 && ((uint)((int)pcVar2 - (int)local_92) < 0x80))));
          local_4 = (int)pcVar2 - (int)local_92;
          iVar5 = FUN_1000_3808(param_1,local_92);
        } while (iVar5 == local_4);
        if (iVar5 == -1) {
          iVar5 = -1;
        }
        else {
          iVar5 = (param_4 - local_a) + iVar5;
LAB_1000_3523:
          iVar5 = iVar5 - local_4;
        }
      }
    }
  }
  else {
    iVar5 = FUN_1000_1e9a(6);
  }
  return iVar5;
}


