/* Function: FUN_1020_1321 at 1020:1321 */

void __cdecl16far FUN_1020_1321(long param_1)

{
  char cVar1;
  undefined2 unaff_CS;
  undefined2 unaff_SS;
  undefined1 local_18 [8];
  char *pcStack_10;
  undefined2 uStack_e;
  char *pcStack_c;
  undefined2 uStack_a;
  char *pcStack_8;
  
  _pcStack_8 = (char *)CONCAT22(unaff_CS,(char *)s_MissingApi__1150_1330 + 3);
  FUN_1000_41cb();
  if ((param_1 != 0) || (*(long *)0x5652 != 0)) {
    _pcStack_8 = (char *)CONCAT22(unaff_SS,local_18);
    uStack_a = 0x1000;
    pcStack_c = (char *)s_Call_to_null_engine_api__1150_133c + 0x10;
    cVar1 = FUN_10a0_0225();
    if (cVar1 != '\0') {
      if (param_1 != *(long *)0x5652) {
        if ((*(long *)0x5652 != 0) && (*(undefined4 *)0x5652 = 0, *(int *)0x5656 != 0)) {
          _pcStack_8 = (char *)CONCAT22(unaff_SS,0x56f8);
          uStack_a = 0x10a0;
          pcStack_c = (char *)0x137f;
          FUN_10a0_01c9();
        }
        *(long *)0x5652 = param_1;
        if (*(long *)0x5652 != 0) {
          _pcStack_8 = (char *)CONCAT22(unaff_SS,0x5652);
          uStack_a = 0x10a0;
          pcStack_c = (char *)s_Alternate_Directory_1150_138c + 0xe;
          FUN_1020_10c9();
          _pcStack_8 = (char *)0x0;
          uStack_a = *(undefined2 *)0x62d4;
          pcStack_c = (char *)*(undefined2 *)0x62d2;
          uStack_e = 0x10a0;
          pcStack_10 = (char *)s_GetPopupId_returned_invalid_id_1150_13a0 + 0xc;
          FUN_1020_128c();
        }
      }
      _pcStack_8 = (char *)CONCAT22(unaff_SS,local_18);
      uStack_a = 0x10a0;
      pcStack_c = (char *)s_GetPopupId_returned_invalid_id_1150_13a0 + 0x19;
      FUN_10a0_0270();
    }
  }
  return;
}


