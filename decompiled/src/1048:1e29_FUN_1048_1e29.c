/* Function: FUN_1048_1e29 at 1048:1e29 */

undefined2 __cdecl16far FUN_1048_1e29(int param_1)

{
  char cVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 uVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = *(undefined2 *)0x1236;
  cVar1 = FUN_1048_1d3a(param_1);
  if (cVar1 == '\0') {
    if (param_1 < 6) {
      uVar2 = 2;
    }
    else {
      uVar2 = 5;
    }
    FUN_1048_1d3a(uVar2);
  }
  *(int *)0x1236 = param_1;
  return uVar3;
}


