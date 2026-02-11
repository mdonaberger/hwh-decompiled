/* Function: FUN_1120_012f at 1120:012f */

void __cdecl16far FUN_1120_012f(void)

{
  undefined2 uVar1;
  int unaff_BP;
  int unaff_SS;
  long *plVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(long *)0x3bf0 != 0) {
    for (plVar2 = (long *)*(undefined4 *)0x3bf0; (long *)plVar2 < (long *)*(undefined2 *)0x8db0;
        plVar2 = (long *)CONCAT22((int)((ulong)plVar2 >> 0x10),(long *)plVar2 + 2)) {
      if ((*plVar2 != -1) && (*plVar2 != 0)) {
        plVar2 = (long *)CONCAT22(*(undefined2 *)((int)(long *)plVar2 + 2),*(long **)plVar2);
        FUN_1120_0833();
      }
    }
    uVar1 = GLOBALHANDLE(0x1000,(int)((ulong)*(undefined4 *)0x3bf0 >> 0x10));
    GLOBALUNLOCK((char *)s_AppEventMessage_1150_11da + 6,uVar1);
    uVar1 = GLOBALHANDLE((char *)s_AppEventMessage_1150_11da + 6,
                         (int)((ulong)*(undefined4 *)0x3bf0 >> 0x10));
    GLOBALFREE((char *)s_AppEventMessage_1150_11da + 6,uVar1);
    *(undefined4 *)0x3bf0 = 0;
  }
  while ((*(int *)0x8daa != unaff_SS || (*(int *)0x8da8 != -0x7260))) {
    FUN_1120_0833(*(int *)0x8da8 + 0x10,*(undefined2 *)0x8daa);
  }
  return;
}


