/* Function: FUN_1080_0a79 at 1080:0a79 */

int __cdecl16far FUN_1080_0a79(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int unaff_DI;
  undefined2 uVar4;
  undefined1 local_10a [242];
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined1 *puStack_e;
  
  FUN_1000_41cb();
  iVar3 = 0;
  uVar4 = 0x1000;
  while( true ) {
    uStack_10 = param_3;
    uStack_12 = param_2;
    uStack_14 = param_1;
    uStack_18 = 0xac1;
    uStack_16 = uVar4;
    puStack_e = (undefined1 *)iVar3;
    cVar1 = FUN_1080_097f();
    if (cVar1 == '\0') {
      return unaff_DI;
    }
    puStack_e = local_10a;
    uStack_12 = 0xaa0;
    uStack_10 = uVar4;
    iVar2 = FUN_10a0_163e();
    if (iVar2 != -1) break;
    iVar3 = iVar3 + 1;
    unaff_DI = -1;
    uVar4 = 0x10a0;
  }
  return iVar2;
}


