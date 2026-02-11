/* Function: FUN_1058_00e8 at 1058:00e8 */

void __cdecl16far
FUN_1058_00e8(undefined4 param_1,undefined4 param_2,undefined2 param_3,undefined2 param_4)

{
  undefined2 *puVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((((char *)s_ScanRgnRects_1150_1304)[0xe] == '\0') &&
     (((char *)s_ScanRgnRects_1150_1304)[0xf] == '\0')) {
    puVar1 = (undefined2 *)((int)*(undefined4 *)((int)*(undefined4 *)0x6350 + 1) + 8);
    (*(code *)*puVar1)(0x1000,*(undefined2 *)0x6350,*(undefined2 *)0x6352,param_1,param_2,param_3,
                       param_4);
  }
  FUN_1058_0000();
  return;
}


