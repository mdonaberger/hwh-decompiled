/* Function: FUN_1098_00e1 at 1098:00e1 */

void __cdecl16far FUN_1098_00e1(long param_1)

{
  long lVar1;
  long lVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  lVar1 = *(long *)((int)param_1 + 0x23);
  lVar2 = *(long *)((int)param_1 + 0x27);
  if ((lVar1 == param_1) || (lVar2 == param_1)) {
    *(undefined4 *)0x149c = 0;
  }
  else {
    if (*(long *)0x149c == param_1) {
      *(long *)0x149c = lVar1;
    }
    *(long *)((int)lVar2 + 0x23) = lVar1;
    *(long *)((int)lVar1 + 0x27) = lVar2;
  }
  return;
}


