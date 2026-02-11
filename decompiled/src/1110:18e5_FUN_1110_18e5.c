/* Function: FUN_1110_18e5 at 1110:18e5 */

void __cdecl16far FUN_1110_18e5(void)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  undefined4 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(int *)0x8834 != 0) {
    uVar1 = FUN_10e0_27fc(3,0x32);
    FUN_1110_187d(uVar1,in_DX);
    return;
  }
  uVar2 = GETTICKCOUNT();
  FUN_1110_1850(uVar2);
  return;
}


