/* Function: FUN_1088_0799 at 1088:0799 */

void __cdecl16far FUN_1088_0799(void)

{
  undefined4 uVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  while (*(long *)0x13d2 != 0) {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)0x13d2 + 4);
    *(undefined1 *)((int)uVar1 + 0xd) = 0;
    uVar3 = (undefined2)((ulong)*(undefined4 *)0x13d2 >> 0x10);
    iVar2 = (int)*(undefined4 *)0x13d2;
    FUN_1088_1133(*(undefined2 *)(iVar2 + 4),*(undefined2 *)(iVar2 + 6));
  }
  return;
}


