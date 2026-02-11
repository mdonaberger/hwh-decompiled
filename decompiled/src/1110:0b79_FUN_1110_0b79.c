/* Function: FUN_1110_0b79 at 1110:0b79 */

void __cdecl16far FUN_1110_0b79(undefined4 *param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar1 = FUN_1128_0f40();
  uVar2 = 0;
  if (CONCAT22(in_DX,uVar1) != 0) {
    uVar2 = uVar1;
    FUN_1088_159b((undefined4 *)param_1 + 1,param_1._2_2_,uVar1);
    *param_1 = *(undefined4 *)((int)*(undefined4 *)0x6350 + 0x10);
  }
  FUN_1088_148b(uVar2);
  return;
}


