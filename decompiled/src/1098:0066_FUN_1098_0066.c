/* Function: FUN_1098_0066 at 1098:0066 */

void __cdecl16far FUN_1098_0066(undefined4 param_1)

{
  undefined4 uVar1;
  int iVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar2 = (int)param_1;
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  if (*(long *)0x149c == 0) {
    *(undefined4 *)(iVar2 + 0x27) = param_1;
    *(undefined4 *)(iVar2 + 0x23) = param_1;
    *(undefined4 *)0x149c = param_1;
  }
  else {
    uVar1 = *(undefined4 *)((int)*(undefined4 *)0x149c + 0x27);
    *(undefined4 *)(iVar2 + 0x27) = uVar1;
    *(undefined4 *)(iVar2 + 0x23) = *(undefined4 *)0x149c;
    *(undefined4 *)((int)uVar1 + 0x23) = param_1;
    *(undefined4 *)((int)*(undefined4 *)0x149c + 0x27) = param_1;
  }
  return;
}


