/* Function: FUN_1130_00aa at 1130:00aa */

undefined2 __cdecl16far FUN_1130_00aa(undefined2 param_1,undefined2 param_2)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  char *pcVar3;
  undefined2 unaff_SS;
  long lVar4;
  undefined1 local_74;
  undefined1 local_73 [91];
  undefined2 uStack_18;
  char *pcStack_16;
  undefined2 uStack_14;
  char *pcStack_12;
  char *local_10;
  
  FUN_1000_41cb();
  local_74 = 0x5f;
  _local_10 = "68";
  FUN_1000_156c();
  _local_10 = (char *)CONCAT22(0xe1,local_10);
  lVar4 = GETPROCADDRESS();
  uVar2 = (undefined2)((ulong)lVar4 >> 0x10);
  if (lVar4 == 0) {
    _local_10 = (char *)0x11e00105;
    lVar4 = GETPROCADDRESS();
    uVar2 = (undefined2)((ulong)lVar4 >> 0x10);
  }
  _local_10 = (char *)CONCAT22(&local_74,(char *)s_AppEventMessage_1150_11da + 6);
  pcVar3 = (char *)0x1000;
  pcStack_12 = (char *)0x127;
  puVar1 = (undefined1 *)FUN_1000_14f8();
  _local_10 = (char *)CONCAT22(uVar2,puVar1);
  if ((_local_10 != (undefined1 *)0x0) && (*_local_10 = 0, lVar4 == 0)) {
    _local_10 = (char *)CONCAT22(&local_74,0x1000);
    pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
    pcStack_12 = (char *)0x153;
    lVar4 = GETPROCADDRESS();
    if (lVar4 == 0) {
      _local_10 = (char *)CONCAT22(unaff_SS,&local_74);
      pcStack_12 = (char *)s_AppEventMessage_1150_11da + 6;
      pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
      uStack_14 = 0x177;
      lVar4 = GETPROCADDRESS();
    }
  }
  if (lVar4 == 0) {
    _local_10 = (char *)CONCAT22(local_73,pcVar3);
    pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
    pcStack_12 = (char *)0x1a2;
    lVar4 = GETPROCADDRESS();
    if (lVar4 == 0) {
      _local_10 = (char *)CONCAT22(unaff_SS,local_73);
      pcStack_12 = (char *)s_AppEventMessage_1150_11da + 6;
      pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
      uStack_14 = 0x1c6;
      lVar4 = GETPROCADDRESS();
    }
  }
  if ((lVar4 == 0) && (*(int *)0x3c5a == 0)) {
    _local_10 = (char *)CONCAT22((char *)s_Speech_initialization_failed__1150_3c7c,param_2);
    pcStack_12 = (char *)param_1;
    uStack_14 = 0;
    uStack_18 = 0x1fd;
    pcStack_16 = pcVar3;
    MESSAGEBOX();
    *(int *)0x3c5a = *(int *)0x3c5a + 1;
  }
  return (int)lVar4;
}


