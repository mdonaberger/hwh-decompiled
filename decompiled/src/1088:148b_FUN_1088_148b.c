/* Function: FUN_1088_148b at 1088:148b */

void __cdecl16far FUN_1088_148b(long param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (param_1 != *(long *)0x634c) {
    *(long *)0x634c = param_1;
    if (*(long *)0x634c == 0) {
      *(undefined4 *)0x6350 = *(undefined4 *)0x6354;
    }
    else {
      uVar1 = FUN_1128_0fdb(*(undefined2 *)0x634c);
      if (CONCAT22(in_DX,uVar1) != 0) {
        *(long *)0x6350 = CONCAT22(in_DX,uVar1);
      }
    }
  }
  return;
}


