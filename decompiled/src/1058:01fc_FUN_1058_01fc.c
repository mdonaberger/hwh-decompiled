/* Function: FUN_1058_01fc at 1058:01fc */

undefined1 __cdecl16far FUN_1058_01fc(void)

{
  int iVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined1 uVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_1058_0000();
  FUN_1058_002b();
  if (((char *)s_ScanRgnRects_1150_1304)[0xf] == '\0') {
    uVar4 = 0;
    uVar3 = *(undefined2 *)0x6352;
    uVar2 = *(undefined2 *)0x6350;
    iVar1 = (int)*(undefined4 *)((int)*(undefined4 *)0x6350 + 1);
  }
  else {
    uVar4 = 2;
    uVar3 = *(undefined2 *)0x62d8;
    uVar2 = *(undefined2 *)0x62d6;
    iVar1 = (int)*(undefined4 *)((int)*(undefined4 *)0x62d6 + 1);
  }
  (*(code *)*(undefined2 *)(iVar1 + 0x20))(0x1000,uVar2,uVar3,uVar4);
  uVar5 = 0x10;
  FUN_1058_0000();
  return uVar5;
}


