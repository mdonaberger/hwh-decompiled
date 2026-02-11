/* Function: FUN_1000_3808 at 1000:3808 */

undefined2 __cdecl16far
FUN_1000_3808(int param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  uint *puVar1;
  code *pcVar2;
  int iVar3;
  bool bVar4;
  undefined2 uVar5;
  char *pcVar6;
  
  if ((*(byte *)(param_1 * 2 + 0x45ac) & 1) == 0) {
    if ((DAT_1150_4a32 != (code *)0x0 || DAT_1150_4a34 != 0) &&
       (iVar3 = FUN_1000_1eec(param_1), iVar3 != 0)) {
      (*DAT_1150_4a32)();
      return param_4;
    }
    bVar4 = false;
    pcVar6 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
    pcVar2 = (code *)swi(0x21);
    uVar5 = (*pcVar2)();
    if (!bVar4) {
      puVar1 = (uint *)(param_1 * 2 + 0x45ac);
      *puVar1 = *puVar1 | 0x1000;
      return uVar5;
    }
  }
  else {
    uVar5 = 5;
  }
  uVar5 = FUN_1000_1e9a(uVar5);
  return uVar5;
}


