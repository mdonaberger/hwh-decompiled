/* Function: FUN_1098_0b82 at 1098:0b82 */

undefined2 __cdecl16far FUN_1098_0b82(void)

{
  char cVar1;
  undefined2 uVar2;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 in_stack_0000000c;
  undefined2 in_stack_0000000e;
  undefined2 in_stack_00000010;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = FUN_1098_0a3c();
  uVar3 = 0;
  if (CONCAT22(in_DX,uVar2) != 0) {
    uVar3 = in_stack_00000010;
    cVar1 = FUN_1098_0846(in_stack_00000010,in_stack_0000000c,&stack0x0004);
    if (cVar1 == '\0') {
      FUN_1098_0be7(uVar3);
      uVar3 = 0;
    }
  }
  return uVar3;
}


