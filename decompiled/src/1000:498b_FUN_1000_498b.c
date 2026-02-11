/* Function: FUN_1000_498b at 1000:498b */

void FUN_1000_498b(undefined2 param_1,int param_2,int param_3)

{
  undefined2 *puVar1;
  int iVar2;
  char *unaff_CS;
  char *unaff_SS;
  
  FUN_1000_4fb4();
  if (param_3 == 0) {
    if (unaff_SS != (char *)s_AnimateIdle_____a_>things__1150_114b + 5) {
      unaff_CS = (char *)s_AppEventMessage_1150_11da + 6;
      iVar2 = GETMODULEUSAGE();
      if ((1 < iVar2) || (DAT_1150_4c3e != 0)) goto code_r0x100049e0;
    }
    DAT_1150_4c3e = 1;
    while (DAT_1150_4c30 != 0) {
      DAT_1150_4c30 = DAT_1150_4c30 + -1;
      puVar1 = (undefined2 *)(DAT_1150_4c30 * 4 + -0x71c6);
      (*(code *)*puVar1)(unaff_CS);
    }
    FUN_1000_00f2();
    (*DAT_1150_4c32)(unaff_CS);
  }
code_r0x100049e0:
  FUN_1000_0105();
  FUN_1000_0104();
  if (param_2 == 0) {
    if (param_3 == 0) {
      (*DAT_1150_4c36)(unaff_CS);
      (*DAT_1150_4c3a)(unaff_CS);
    }
    FUN_1000_0106(unaff_CS,param_1);
  }
  return;
}


