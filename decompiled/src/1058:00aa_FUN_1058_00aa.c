/* Function: FUN_1058_00aa at 1058:00aa */

void __cdecl16far FUN_1058_00aa(undefined4 param_1)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((((char *)s_ScanRgnRects_1150_1304)[0xe] == '\0') &&
     (((char *)s_ScanRgnRects_1150_1304)[0xf] == '\0')) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)((int)*(undefined4 *)0x6350 + 1) + 4);
    (*(code *)*puVar1)(0x1000,*(undefined2 *)0x6350,*(undefined2 *)0x6352,param_1);
  }
  return;
}


