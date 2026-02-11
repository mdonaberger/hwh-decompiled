/* Function: FUN_1000_4ef9 at 1000:4ef9 */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl16far FUN_1000_4ef9(undefined2 param_1,undefined2 param_2)

{
  uint uVar1;
  int in_DX;
  undefined2 unaff_CS;
  undefined2 local_6;
  undefined2 local_4;
  
  local_6 = FUN_1000_127e(DAT_1150_4c60,DAT_1150_4c62,0x5c);
  if (local_6 == 0 && in_DX == 0) {
    local_4 = DAT_1150_4c62;
    local_6 = DAT_1150_4c60;
  }
  else {
    local_6 = local_6 + 1;
    local_4 = in_DX;
  }
  if (DAT_1150_4dc4 == (char *)0x0 && DAT_1150_4dc6 == 0) {
    uVar1 = FUN_1000_4ec2(local_6,local_4,param_1,param_2,0);
    MESSAGEBOX(unaff_CS,uVar1 | 0x10,local_6,local_4,param_1,param_2);
  }
  else if ((((DAT_1150_4dc6 != -1) || (DAT_1150_4dc4 != (char *)0xffff)) &&
           (DAT_1150_4dc4 != (char *)0x0 || DAT_1150_4dc6 != 0)) && (*_DAT_1150_4dc4 != '\0')) {
    FUN_1000_4e0c(DAT_1150_4dc4,DAT_1150_4dc6,param_1,param_2);
  }
  return;
}


