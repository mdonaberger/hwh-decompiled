/* Function: FUN_1000_16a2 at 1000:16a2 */

void __cdecl16far FUN_1000_16a2(void)

{
  char *pcVar1;
  undefined2 unaff_CS;
  undefined4 uVar2;
  long lVar3;
  char *pcVar4;
  char *pcVar5;
  char *pcVar6;
  
  pcVar6 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  pcVar1 = (char *)GETMODULEHANDLE(unaff_CS,(char *)s_KERNEL_1150_412c);
  lVar3 = CONCAT22(DAT_1150_8e28,DAT_1150_8e26);
  if (pcVar1 == (char *)0x0) {
    pcVar5 = (char *)0xffff;
    pcVar4 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
    pcVar1 = (char *)s_Failure_to_find_GlobalAlloc____i_1150_4198;
  }
  else {
    pcVar5 = pcVar1;
    uVar2 = GETPROCADDRESS((char *)s_AppEventMessage_1150_11da + 6,(char *)s_GlobalAlloc_1150_4133,
                           (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    DAT_1150_8e18 = (int)((ulong)uVar2 >> 0x10);
    DAT_1150_8e16 = (int)uVar2;
    pcVar4 = pcVar1;
    uVar2 = GETPROCADDRESS((char *)s_AppEventMessage_1150_11da + 6,(char *)s_GlobalFree_1150_413f,
                           (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    DAT_1150_8e1c = (int)((ulong)uVar2 >> 0x10);
    DAT_1150_8e1a = (int)uVar2;
    uVar2 = GETPROCADDRESS((char *)s_AppEventMessage_1150_11da + 6,(char *)s_GlobalLock_1150_414a,
                           (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    DAT_1150_8e20 = (int)((ulong)uVar2 >> 0x10);
    DAT_1150_8e1e = (int)uVar2;
    uVar2 = GETPROCADDRESS((char *)s_AppEventMessage_1150_11da + 6,(char *)s_GlobalUnlock_1150_4155,
                           (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    DAT_1150_8e24 = (int)((ulong)uVar2 >> 0x10);
    DAT_1150_8e22 = (int)uVar2;
    lVar3 = GETPROCADDRESS((char *)s_AppEventMessage_1150_11da + 6,(char *)s_GlobalHandle_1150_4162,
                           (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    if ((((DAT_1150_8e16 != 0 || DAT_1150_8e18 != 0) && (DAT_1150_8e1a != 0 || DAT_1150_8e1c != 0))
        && (DAT_1150_8e1e != 0 || DAT_1150_8e20 != 0)) &&
       ((DAT_1150_8e22 != 0 || DAT_1150_8e24 != 0 && (lVar3 != 0)))) goto LAB_1000_1762;
  }
  DAT_1150_8e28 = (undefined2)((ulong)lVar3 >> 0x10);
  DAT_1150_8e26 = (undefined2)lVar3;
  FUN_1000_4f92(pcVar1,pcVar4,pcVar5,pcVar6);
  lVar3 = CONCAT22(DAT_1150_8e28,DAT_1150_8e26);
LAB_1000_1762:
  DAT_1150_8e28 = (undefined2)((ulong)lVar3 >> 0x10);
  DAT_1150_8e26 = (undefined2)lVar3;
  return;
}


