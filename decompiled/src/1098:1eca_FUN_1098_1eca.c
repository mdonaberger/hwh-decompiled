/* Function: FUN_1098_1eca at 1098:1eca */

void __cdecl16far
FUN_1098_1eca(undefined4 param_1,undefined2 param_2,undefined2 param_3,int *param_4,int *param_5)

{
  int *piVar1;
  int *piVar2;
  int unaff_BP;
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_4 >> 0x10);
  piVar1 = (int *)param_4;
  uVar4 = (undefined2)((ulong)param_5 >> 0x10);
  piVar2 = (int *)param_5;
  if ((piVar2[3] - piVar2[1] == piVar1[3] - piVar1[1]) &&
     (piVar2[2] - *param_5 == piVar1[2] - *param_4)) {
    BITBLT();
  }
  else {
    STRETCHBLT(0x1000,0xcc0020,piVar1[2] - *param_4,piVar1[3] - piVar1[1],*param_4,piVar1[1],
               *(undefined2 *)((int)param_1 + 2),piVar2[2] - *param_5,piVar2[3] - piVar2[1],*param_5
               ,piVar2[1]);
  }
  return;
}


