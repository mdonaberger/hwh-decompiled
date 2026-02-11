/* Function: FUN_10f0_2d55 at 10f0:2d55 */

void __cdecl16far FUN_10f0_2d55(long *param_1)

{
  undefined2 uVar1;
  long *plVar2;
  int iVar3;
  int unaff_BP;
  undefined2 uVar4;
  long lVar5;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  lVar5 = *param_1;
  if (lVar5 != 0) {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    plVar2 = (long *)param_1;
    if (((int)plVar2[1] != 0x100) && (iVar3 = (int)lVar5, *(long *)(iVar3 + 0x40) != 0)) {
      uVar1 = (undefined2)CONCAT31((int3)((ulong)lVar5 >> 8),(char)plVar2[1]);
      lVar5 = CONCAT22(uVar1,*(undefined2 *)(iVar3 + 0x42));
      FUN_1120_1027(*(undefined2 *)(iVar3 + 0x40));
    }
    if (*(char *)((int)plVar2 + 6) != '\x02') {
      *(undefined1 *)((int)lVar5 + 0x52) = *(undefined1 *)((int)plVar2 + 6);
    }
    FUN_10f0_182d((int)lVar5);
  }
  return;
}


