/* Function: FUN_1110_16c4 at 1110:16c4 */

void __cdecl16far FUN_1110_16c4(undefined2 *param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  int local_8;
  
  local_8 = 0x16d6;
  FUN_1000_41cb();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined2 *)param_1;
  local_8 = puVar3[1];
  uVar1 = *param_1;
  if (*(long *)0x1498 != 0) {
    local_8 = *(int *)0x149a;
    iVar2 = FUN_1098_0c3f(*(undefined2 *)0x1498);
    if (iVar2 != 0) {
      local_8 = iVar2;
      SCREENTOCLIENT(0x1098,&local_8,unaff_SS);
    }
  }
  puVar3[1] = local_8;
  *param_1 = uVar1;
  FUN_1098_1192(*(undefined2 *)0x1498,*(undefined2 *)0x149a,puVar3,uVar4);
  return;
}


