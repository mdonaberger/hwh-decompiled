/* Function: FUN_1068_14ba at 1068:14ba */

int __cdecl16far FUN_1068_14ba(undefined4 param_1,char *param_2,undefined4 *param_3,char param_4)

{
  char *pcVar1;
  uint uVar2;
  long lVar3;
  char *pcVar4;
  uint in_DX;
  int iVar5;
  int unaff_BP;
  undefined2 uVar6;
  char *pcVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar5 = (int)param_1;
  if (*(long *)(iVar5 + 0x1d) < (long)param_2) {
    return 0;
  }
  if (*(long *)(iVar5 + 0x14) == 0) {
    if (param_3 != (undefined4 *)0x0) {
      *param_3 = param_2;
    }
    return iVar5;
  }
  lVar3 = *(long *)(iVar5 + 0x14);
  for (pcVar1 = (char *)0x0;
      (pcVar7 = (char *)pcVar1, iVar5 = (int)lVar3, uVar6 = (undefined2)((ulong)lVar3 >> 0x10),
      pcVar4 = (char *)0x0, lVar3 != 0 &&
      (pcVar4 = pcVar1 + *(long *)(iVar5 + 0x1d), (long)pcVar4 < (long)param_2));
      pcVar1 = pcVar1 + *(long *)(iVar5 + 0x1d)) {
    lVar3 = *(long *)(iVar5 + 0x10);
  }
  if ((param_4 == '\0') && (pcVar4 = pcVar1 + *(long *)(iVar5 + 0x1d), pcVar4 == param_2)) {
    if (*(long *)(iVar5 + 0x10) == 0) {
      pcVar7 = (char *)s_UseResFile_emulation_passed_refN_1150_1586 + 10;
      uVar2 = FUN_1068_0c92();
    }
    else {
      in_DX = *(uint *)(iVar5 + 0x12);
      uVar2 = *(uint *)(iVar5 + 0x10);
    }
    pcVar4 = (char *)(ulong)(uVar2 | in_DX);
    if ((uVar2 | in_DX) != 0) {
      uVar6 = (undefined2)((ulong)lVar3 >> 0x10);
      iVar5 = (int)lVar3;
      pcVar7 = pcVar7 + (int)*(undefined4 *)(iVar5 + 0x1d);
      if (*(long *)(iVar5 + 0x10) == 0) {
        pcVar7 = (char *)0x15c5;
        uVar2 = FUN_1068_0c92(iVar5);
      }
      else {
        uVar2 = *(uint *)(iVar5 + 0x10);
      }
      pcVar4 = (char *)(ulong)uVar2;
    }
  }
  iVar5 = FUN_1068_14ba(param_3._2_2_,(int)CONCAT31((int3)((ulong)pcVar4 >> 8),param_4),
                        (long)param_2 - (long)CONCAT22((undefined4 *)param_3,pcVar7));
  return iVar5;
}


