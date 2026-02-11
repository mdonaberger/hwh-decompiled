/* Function: FUN_1098_1bb9 at 1098:1bb9 */

void __cdecl16far FUN_1098_1bb9(void)

{
  int iVar1;
  
  FUN_1000_41cb();
  iVar1 = FUN_1128_078b();
  CREATESOLIDBRUSH();
  if (iVar1 == 0) {
    FUN_1050_1b2c();
  }
  else {
    FILLRGN();
  }
  DELETEOBJECT();
  return;
}


