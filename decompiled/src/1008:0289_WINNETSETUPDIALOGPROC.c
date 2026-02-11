/* Function: WINNETSETUPDIALOGPROC at 1008:0289 */

undefined2 __stdcall16far
WINNETSETUPDIALOGPROC(undefined2 param_1,undefined2 param_2,undefined2 param_3,int param_4)

{
  int iVar1;
  undefined2 uVar2;
  
  FUN_1000_41cb();
  uVar2 = 0;
  if (param_4 == 0x110) {
    SETDLGITEMTEXT();
    SETDLGITEMTEXT();
    uVar2 = 1;
  }
  else if (param_4 == 0x111) {
    switch(param_3) {
    case 1:
      GETDLGITEMTEXT();
      iVar1 = OPENFILE();
      if (iVar1 == -1) {
        MESSAGEBOX();
      }
      else {
        FUN_1000_156c();
        WRITEPRIVATEPROFILESTRING();
        ENDDIALOG();
      }
      uVar2 = 1;
      break;
    case 2:
      ENDDIALOG();
      uVar2 = 1;
      break;
    case 3:
      FUN_1000_1410();
      GETDLGITEMTEXT();
      iVar1 = GETOPENFILENAME();
      if (iVar1 != 0) {
        SETDLGITEMTEXT();
      }
      uVar2 = 1;
      break;
    case 4:
      MESSAGEBOX();
      uVar2 = 1;
    }
  }
  return uVar2;
}


