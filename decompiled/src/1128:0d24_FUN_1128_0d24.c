/* Function: FUN_1128_0d24 at 1128:0d24 */

void __cdecl16far
FUN_1128_0d24(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  undefined4 *puVar1;
  undefined1 uVar2;
  undefined2 in_DX;
  int unaff_BP;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  int *piVar7;
  undefined2 uVar8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar1 = (undefined4 *)FUN_10a0_1a82((char *)s_Not_same_device_1150_4957,0x444e,param_1);
  if ((undefined4 *)CONCAT22(in_DX,puVar1) == (undefined4 *)0x0) {
    uVar8 = 0;
    piVar7 = (int *)0x1;
    uVar6 = 0;
    uVar5 = 1;
    uVar4 = 0;
    uVar3 = 0;
  }
  else {
    uVar8 = *(undefined2 *)((int)*(undefined4 *)CONCAT22(in_DX,puVar1) + 0xe);
    uVar2 = (undefined1)((uint)puVar1 >> 8);
    piVar7 = (int *)CONCAT11(uVar2,*(undefined1 *)((int)*(undefined4 *)CONCAT22(uVar8,puVar1) + 0xc)
                            );
    uVar6 = *(undefined2 *)((int)*(undefined4 *)CONCAT22(uVar8,piVar7) + 8);
    uVar5 = CONCAT11(uVar2,*(undefined1 *)((int)*(undefined4 *)CONCAT22(uVar8,piVar7) + 10));
    uVar4 = CONCAT22(piVar7[1],*(int *)CONCAT22(uVar8,piVar7) + 0x12);
    uVar3 = CONCAT22(piVar7[1],*(int *)CONCAT22(uVar8,piVar7));
  }
  FUN_1128_0c33(param_2,param_3,uVar3,uVar4,uVar5,uVar6,param_4,param_5,piVar7,uVar8);
  return;
}


