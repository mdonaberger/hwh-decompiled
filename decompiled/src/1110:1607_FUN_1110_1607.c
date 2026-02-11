/* Function: FUN_1110_1607 at 1110:1607 */

void __cdecl16far FUN_1110_1607(uint param_1,int param_2)

{
  int iVar1;
  
  FUN_1000_41cb();
  if (param_2 != 0) {
    FUN_1050_19ba();
  }
LAB_1110_1636:
  do {
    if ((param_1 & 2) != 0) {
      iVar1 = PEEKMESSAGE();
      if (iVar1 != 0) goto LAB_1110_1636;
    }
    if (((((param_1 & 4) == 0) || (iVar1 = PEEKMESSAGE(), iVar1 == 0)) &&
        (((param_1 & 8) == 0 || (iVar1 = PEEKMESSAGE(), iVar1 == 0)))) &&
       (((param_1 & 0x10) == 0 || (iVar1 = PEEKMESSAGE(), iVar1 == 0)))) {
      return;
    }
  } while( true );
}


