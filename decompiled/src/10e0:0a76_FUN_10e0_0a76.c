/* Function: FUN_10e0_0a76 at 10e0:0a76 */

undefined2 __cdecl16far FUN_10e0_0a76(void)

{
  int iVar1;
  char *pcVar2;
  undefined2 unaff_SS;
  undefined1 local_16 [2];
  undefined2 uStack_14;
  char *pcStack_12;
  undefined2 uStack_10;
  undefined2 uStack_e;
  char *pcStack_c;
  char *pcStack_a;
  
  pcVar2 = (char *)0x1000;
  FUN_1000_41cb();
  if (*(int *)0x2022 == 0) {
    pcStack_a = (char *)s_qwavePlaying__d_1150_221b;
    pcStack_c = (char *)0x1000;
    uStack_e = 0xad3;
    FUN_10e0_0000();
    while( true ) {
      pcStack_a = (char *)0x0;
      pcStack_c = (char *)0x3bb;
      uStack_e = 0x3bd;
      uStack_10 = 1;
      uStack_14 = 0xb00;
      pcStack_12 = pcVar2;
      iVar1 = PEEKMESSAGE();
      if (iVar1 == 0) break;
      pcStack_a = (char *)s_AppEventMessage_1150_11da + 6;
      pcStack_c = (char *)0xae2;
      TRANSLATEMESSAGE();
      pcStack_a = local_16;
      pcStack_c = (char *)s_AppEventMessage_1150_11da + 6;
      pcVar2 = (char *)s_AppEventMessage_1150_11da + 6;
      uStack_e = 0xaec;
      DISPATCHMESSAGE();
    }
    if (*(int *)((char *)s__scrollbar_1150_200b + 0xb) != 0) {
      pcStack_a = (char *)0x0;
      pcStack_c = *(char **)((char *)s__scrollbar_1150_200b + 0xb);
      uStack_e = *(undefined2 *)((char *)s__scrollbar_1150_200b + 0xb);
      uStack_10 = 1;
      pcStack_12 = (char *)s_AppEventMessage_1150_11da + 6;
      uStack_14 = 0xb21;
      iVar1 = PEEKMESSAGE();
      if (iVar1 != 0) {
        pcStack_a = (char *)s_AppEventMessage_1150_11da + 6;
        pcStack_c = (char *)0xb2f;
        TRANSLATEMESSAGE();
        pcStack_a = local_16;
        pcStack_c = (char *)s_AppEventMessage_1150_11da + 6;
        uStack_e = 0xb39;
        DISPATCHMESSAGE();
      }
    }
    return *(undefined2 *)0x2028;
  }
  while( true ) {
    pcStack_a = (char *)0x0;
    pcStack_c = (char *)0x3bb;
    uStack_e = 0x3bd;
    uStack_10 = 1;
    uStack_14 = 0xab9;
    pcStack_12 = pcVar2;
    iVar1 = PEEKMESSAGE();
    if (iVar1 == 0) break;
    pcStack_a = (char *)s_AppEventMessage_1150_11da + 6;
    pcStack_c = (char *)0xa9b;
    TRANSLATEMESSAGE();
    pcStack_a = local_16;
    pcStack_c = (char *)s_AppEventMessage_1150_11da + 6;
    pcVar2 = (char *)s_AppEventMessage_1150_11da + 6;
    uStack_e = 0xaa5;
    DISPATCHMESSAGE();
  }
  return *(undefined2 *)0x2022;
}


