/* Function: FUN_10d0_0d4f at 10d0:0d4f */

undefined2 __cdecl16far FUN_10d0_0d4f(long *param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  char cVar3;
  long *plVar4;
  int unaff_BP;
  undefined2 uVar5;
  char cVar6;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*param_1 != 0) {
    cVar6 = '\0';
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
    plVar4 = (long *)param_1;
    if ((int)plVar4[2] + 10U < *(uint *)(plVar4 + 3)) {
      if ((int)plVar4[4] == 0x7fff) {
        cVar3 = FUN_10d0_0a4e(plVar4,uVar5,1);
        if (cVar3 != '\0') {
          uVar1 = *(undefined2 *)((int)plVar4 + 0xe);
          puVar2 = *(undefined2 **)(plVar4 + 3);
          *(int *)(plVar4 + 3) = (int)plVar4[3] + 2;
          *puVar2 = 0x7fff;
          cVar6 = '\x01';
        }
      }
      else {
        cVar3 = FUN_10d0_0a4e(plVar4,uVar5,2);
        if (cVar3 != '\0') {
          uVar1 = *(undefined2 *)((int)plVar4 + 0xe);
          puVar2 = *(undefined2 **)(plVar4 + 3);
          *(int *)(plVar4 + 3) = (int)plVar4[3] + 2;
          *puVar2 = 0x7fff;
          uVar1 = *(undefined2 *)((int)plVar4 + 0xe);
          puVar2 = *(undefined2 **)(plVar4 + 3);
          *(int *)(plVar4 + 3) = (int)plVar4[3] + 2;
          *puVar2 = 0x7fff;
          cVar6 = '\x01';
        }
      }
    }
    if (((cVar6 == '\0') || (*(int *)((int)plVar4 + 0x19) <= *(int *)((int)plVar4 + 0x15))) ||
       (*(int *)((int)plVar4 + 0x17) <= *(int *)((int)plVar4 + 0x13))) {
      *(undefined2 *)((int)plVar4[2] + 6) = 0;
      *(undefined2 *)((int)plVar4[2] + 2) = 0;
      *(undefined2 *)((int)plVar4[2] + 8) = 0;
      *(undefined2 *)((int)plVar4[2] + 4) = 0;
      *(undefined2 *)plVar4[2] = 10;
    }
    else {
      FUN_1000_480f((int)plVar4 + 0x13,uVar5,(int)plVar4[2] + 2,*(undefined2 *)((int)plVar4 + 10));
      *(int *)plVar4[2] = (int)plVar4[3] - (int)plVar4[2];
      if (*(int *)plVar4[2] == 0x1c) {
        *(undefined2 *)plVar4[2] = 10;
      }
    }
    FUN_1120_0fe6((int)*param_1,*(undefined2 *)((int)plVar4 + 2));
    FUN_1120_0e6c((int)*param_1,*(undefined2 *)((int)plVar4 + 2),(long)**(int **)*param_1);
  }
  return (int)*param_1;
}


