/* Function: FUN_1120_17a7 at 1120:17a7 */

void __cdecl16far FUN_1120_17a7(undefined4 *param_1,undefined4 *param_2,int param_3)

{
  char cVar1;
  int iVar2;
  int unaff_BP;
  undefined4 local_16;
  int iVar3;
  char *pcVar4;
  char *pcVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  local_16 = (char *)*param_1;
  pcVar4 = (char *)*param_2;
  if (((long)(0x10000 - ((ulong)local_16 & 0xffff)) < (long)((param_3 + 0x7e) / 0x7f + param_3)) ||
     ((long)(0x10000 - ((ulong)pcVar4 & 0xffff)) < (long)param_3)) {
    while (0 < param_3) {
      cVar1 = *local_16;
      pcVar5 = (char *)local_16;
      iVar3 = (int)((ulong)local_16 >> 0x10) + (uint)((char *)0xfffe < pcVar5) * 0x100;
      local_16 = (char *)CONCAT22(iVar3,pcVar5 + 1);
      iVar2 = (int)cVar1;
      if (iVar2 < 0) {
        param_3 = param_3 - (1 - iVar2);
        cVar1 = *local_16;
        local_16 = (char *)CONCAT22(iVar3 + (uint)((char *)0xfffe < pcVar5 + 1) * 0x100,pcVar5 + 2);
        while (iVar2 < 1) {
          *pcVar4 = cVar1;
          pcVar4 = (char *)CONCAT22((int)((ulong)pcVar4 >> 0x10) +
                                    (uint)((char *)0xfffe < (char *)pcVar4) * 0x100,
                                    (char *)pcVar4 + 1);
          iVar2 = iVar2 + 1;
        }
      }
      else {
        param_3 = param_3 - (iVar2 + 1);
        while (-1 < iVar2) {
          *pcVar4 = *local_16;
          local_16 = (char *)CONCAT22((int)((ulong)local_16 >> 0x10) +
                                      (uint)((char *)0xfffe < (char *)local_16) * 0x100,
                                      (char *)local_16 + 1);
          pcVar4 = (char *)CONCAT22((int)((ulong)pcVar4 >> 0x10) +
                                    (uint)((char *)0xfffe < (char *)pcVar4) * 0x100,
                                    (char *)pcVar4 + 1);
          iVar2 = iVar2 + -1;
        }
      }
    }
  }
  else {
    while( true ) {
      pcVar5 = (char *)pcVar4;
      iVar3 = (int)((ulong)pcVar4 >> 0x10);
      if (param_3 < 1) break;
      iVar2 = (int)*local_16;
      if (iVar2 < 0) {
        param_3 = param_3 - (1 - iVar2);
        iVar3 = 0x1000;
        local_16 = (char *)CONCAT22((char *)s_System_Error_1150_1929,(char *)local_16 + 2);
        FUN_1000_1410();
        pcVar4 = (char *)CONCAT22(pcVar5,(char *)(iVar3 + (1 - iVar2)));
      }
      else {
        param_3 = param_3 - (iVar2 + 1);
        FUN_1000_148f(pcVar5,iVar3,(char *)local_16 + 1,local_16._2_2_,iVar2 + 1);
        pcVar4 = (char *)CONCAT22((int)((ulong)pcVar4 >> 0x10),(char *)pcVar4 + iVar2 + 1);
        local_16 = (char *)CONCAT22(0x1000,(char *)s_NewGlobal_1150_18f5 + 9 + iVar2);
      }
    }
    if (pcVar5 == (char *)0x0) {
      pcVar4 = (char *)((ulong)(iVar3 + 0x100) << 0x10);
    }
    if ((char *)local_16 == (char *)0x0) {
      local_16 = (char *)((ulong)(local_16._2_2_ + 0x100) << 0x10);
    }
  }
  *param_1 = local_16;
  *param_2 = pcVar4;
  return;
}


