/* Function: FUN_10e0_2108 at 10e0:2108 */

/* WARNING: Removing unreachable block (ram,0x10e02185) */

void __cdecl16far FUN_10e0_2108(void)

{
  undefined2 uVar1;
  char cVar2;
  char *pcVar3;
  uint uVar4;
  int iVar5;
  ulong uVar6;
  ulong in_EDX;
  int iVar7;
  undefined2 unaff_SS;
  undefined4 local_1c;
  char *local_16;
  char *local_10;
  char *local_c;
  
  FUN_1000_41cb();
  FUN_10e0_1aaf();
  pcVar3 = (char *)FUN_10a8_0689();
  _local_10 = (char *)CONCAT22((int)in_EDX,pcVar3);
  for (iVar7 = 0; iVar7 < 4; iVar7 = iVar7 + 1) {
    _local_10 = (char *)0x4000;
    local_1c = (char *)CONCAT22((char *)s_qwaveOutClose__count____d_1150_2150 + 0x19,
                                (char *)local_1c);
    uVar4 = FUN_10e0_1ce8();
    uVar6 = (ulong)uVar4 | in_EDX << 0x10;
    *(ulong *)0x7588 = uVar6;
    if (uVar6 == 0) {
      *(undefined1 *)(iVar7 + 0x202c) = 0x2d;
    }
    else {
      *(int *)0x2048 = iVar7;
      *(undefined1 *)(iVar7 + 0x202c) = 0x2b;
      *(undefined4 *)0x7584 = *(undefined4 *)0x2032;
      local_16 = (char *)s_qwaveOutClose__count____d_1150_2150 + 0x19;
      _local_c = local_1c;
      _local_10 = local_1c;
      iVar5 = ISBADHUGEREADPTR();
      if (iVar5 == 0) {
        cVar2 = '\x01';
        local_16 = (char *)(iVar7 + 1);
      }
      else {
        _local_c = (char *)0x216908d2;
        _local_10 = (char *)CONCAT22(unaff_SS,(char *)s_engine_soundsw_c_1150_2663);
        ISBADHUGEREADPTR((char *)s_AppEventMessage_1150_11da + 6);
        local_1c = (char *)0x11e021fd;
        cVar2 = FUN_1050_1ada();
      }
      if (cVar2 != '\0') {
        if (local_16 == (char *)0x0) {
          _local_10 = (char *)((ulong)_local_c / 2);
          in_EDX = (ulong)_local_c % 2;
          local_1c = (char *)0x229a;
          FUN_10e0_123d();
        }
        else {
          uVar1 = *(undefined2 *)0x7586;
          pcVar3 = (char *)*(undefined2 *)0x7584;
          local_1c = (char *)0x222a;
          HMEMCPY();
          if (_local_c < (char *)0x4000) {
            pcVar3 = (char *)(0x4000 - (int)local_c);
            in_EDX = ZEXT24(local_c + *(int *)0x7584);
            local_1c = (char *)0x225a222a;
            FUN_1000_1410();
          }
          _local_10 = (char *)CONCAT22(uVar1,pcVar3);
        }
      }
    }
  }
  if (_local_10 != (char *)0x0) {
    FUN_1120_0833();
  }
  FUN_10e0_1b30();
  return;
}


