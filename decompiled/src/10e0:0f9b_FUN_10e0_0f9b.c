/* Function: FUN_10e0_0f9b at 10e0:0f9b */

undefined2 __cdecl16far FUN_10e0_0f9b(int param_1,undefined4 param_2)

{
  char cVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  char *pcVar4;
  int *piVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_10e0_0000((char *)s_qwaveMMDone_1150_2392);
  if ((param_1 != 0) && (param_1 != *(int *)0x2024)) {
    return 1;
  }
  if (*(int *)0x2022 != 0) {
    piVar5 = (int *)*(undefined4 *)((int)param_2 + 0xc);
    iVar2 = ISBADWRITEPTR(0x1000,0x11,(int *)piVar5);
    if (iVar2 == 0) {
      cVar1 = '\x01';
    }
    else {
      uVar3 = (undefined2)((ulong)piVar5 >> 0x10);
      piVar5 = (int *)CONCAT22(uVar3,(char *)s_If_you_have_access_to_the_intern_1150_0531 + 0x49);
      pcVar4 = (char *)s__IsBadWritePtr_thisSndBuff_sizeo_1150_23d2;
      iVar2 = ISBADWRITEPTR((char *)s_AppEventMessage_1150_11da + 6,0x11,0x57a);
      cVar1 = FUN_1050_1ada(iVar2 == 0,uVar3,pcVar4);
    }
    if (cVar1 != '\0') {
      *piVar5 = 1;
      *(int *)0x2038 = *(int *)0x2038 + -1;
      while( true ) {
        uVar3 = (undefined2)((ulong)piVar5 >> 0x10);
        if (*(long *)((int *)piVar5 + 6) == 0) break;
        piVar5 = *(int **)((int *)piVar5 + 6);
        if (*piVar5 == 0) {
          *(int *)0x2038 = *(int *)0x2038 + -1;
        }
        *piVar5 = 1;
      }
    }
    FUN_10e0_02bd((int)param_2,(int)((ulong)param_2 >> 0x10));
  }
  return 1;
}


