/* Function: FUN_1110_1a7d at 1110:1a7d */

uint __cdecl16far FUN_1110_1a7d(char param_1)

{
  uint uVar1;
  uint uVar2;
  undefined1 local_104;
  byte local_103;
  byte local_102;
  byte local_100;
  byte local_f4;
  byte local_f3;
  byte local_f2;
  byte local_f0;
  char *pcStack_10;
  char *pcStack_e;
  undefined2 uStack_c;
  undefined1 *puStack_a;
  
  FUN_1000_41cb();
  uVar2 = 0;
  if (param_1 == '\0') {
    puStack_a = &local_104;
    uStack_c = 0x1000;
    pcStack_e = (char *)s_script___s__has_no_play_function_1150_1b21 + 0x1a;
    GETKEYBOARDSTATE();
    if ((local_f4 & 0x80) != 0) {
      uVar2 = 4;
    }
    if ((local_f3 & 0x80) != 0) {
      uVar2 = uVar2 | 8;
    }
    if ((local_103 & 0x80) != 0) {
      uVar2 = uVar2 | 1;
    }
    if ((local_100 & 0x80) != 0) {
      uVar2 = uVar2 | 0x10;
    }
    if ((local_102 & 0x80) != 0) {
      uVar2 = uVar2 | 2;
    }
    if ((local_f2 & 0x80) != 0) {
      uVar2 = uVar2 | 0x100;
    }
    if ((local_f0 & 1) != 0) {
      uVar2 = uVar2 | 0x200;
    }
  }
  else {
    puStack_a = (undefined1 *)0x0;
    uStack_c = 0x10;
    pcStack_e = (char *)0x1000;
    pcStack_10 = (char *)s_attempt_to_use_script___s__havin_1150_1a7d + 0x27;
    uVar1 = FUN_1110_19ca();
    if ((uVar1 & 0x8080) != 0) {
      uVar2 = 4;
    }
    puStack_a = (undefined1 *)0x0;
    uStack_c = 0x11;
    pcStack_e = (char *)0x1000;
    pcStack_10 = (char *)s_attempt_to_use_script___s__havin_1150_1a7d + 0x3c;
    uVar1 = FUN_1110_19ca();
    if ((uVar1 & 0x8080) != 0) {
      uVar2 = uVar2 | 8;
    }
    puStack_a = (undefined1 *)0x0;
    uStack_c = 1;
    pcStack_e = (char *)0x1000;
    pcStack_10 = (char *)s_attempt_to_use_script___s__havin_1150_1a7d + 0x51;
    uVar1 = FUN_1110_19ca();
    if ((uVar1 & 0x8080) != 0) {
      uVar2 = uVar2 | 1;
    }
    puStack_a = (undefined1 *)0x0;
    uStack_c = 4;
    pcStack_e = (char *)0x1000;
    pcStack_10 = (char *)s_attempt_to_use_script___s__havin_1150_1acf + 0x14;
    uVar1 = FUN_1110_19ca();
    if ((uVar1 & 0x8080) != 0) {
      uVar2 = uVar2 | 0x10;
    }
    puStack_a = (undefined1 *)0x0;
    uStack_c = 2;
    pcStack_e = (char *)0x1000;
    pcStack_10 = (char *)s_attempt_to_use_script___s__havin_1150_1acf + 0x29;
    uVar1 = FUN_1110_19ca();
    if ((uVar1 & 0x8080) != 0) {
      uVar2 = uVar2 | 2;
    }
    puStack_a = (undefined1 *)0x0;
    uStack_c = 0x12;
    pcStack_e = (char *)0x1000;
    pcStack_10 = (char *)s_attempt_to_use_script___s__havin_1150_1acf + 0x3e;
    uVar1 = FUN_1110_19ca();
    if ((uVar1 & 0x8080) != 0) {
      uVar2 = uVar2 | 0x100;
    }
    puStack_a = (undefined1 *)0x1;
    uStack_c = 0x14;
    pcStack_e = (char *)0x1000;
    pcStack_10 = (char *)s_script___s__has_no_play_function_1150_1b21 + 2;
    uVar1 = FUN_1110_19ca();
    if ((uVar1 & 1) != 0) {
      uVar2 = uVar2 | 0x200;
    }
  }
  return uVar2;
}


