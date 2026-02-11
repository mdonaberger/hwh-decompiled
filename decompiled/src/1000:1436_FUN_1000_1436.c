/* Function: FUN_1000_1436 at 1000:1436 */

void __cdecl16far FUN_1000_1436(undefined1 *param_1,undefined1 *param_2,uint param_3)

{
  undefined1 *puVar1;
  undefined2 *puVar2;
  undefined1 *puVar3;
  undefined2 *puVar4;
  int iVar5;
  uint uVar6;
  undefined2 *puVar7;
  undefined2 *puVar8;
  byte bVar9;
  
  if ((param_2._2_2_ < param_1._2_2_) ||
     ((param_2._2_2_ <= param_1._2_2_ && ((undefined1 *)param_2 <= (undefined1 *)param_1)))) {
    bVar9 = 0;
    iVar5 = 0;
  }
  else {
    bVar9 = 1;
    iVar5 = 1;
  }
  if (iVar5 != 0) {
    param_1._0_2_ = (undefined1 *)param_1 + (param_3 - 1);
    param_2._0_2_ = (undefined1 *)param_2 + (param_3 - 1);
  }
  if (((uint)(undefined1 *)param_2 & 1) != 0) {
    if (param_3 == 0) {
      return;
    }
    puVar3 = (undefined1 *)param_2;
    param_2._0_2_ = (undefined1 *)param_2 + (uint)bVar9 * -2 + 1;
    puVar1 = (undefined1 *)param_1;
    param_1._0_2_ = (undefined1 *)param_1 + (uint)bVar9 * -2 + 1;
    *puVar3 = *puVar1;
    param_3 = param_3 - 1;
  }
  puVar7 = (undefined2 *)((undefined1 *)param_1 + -iVar5);
  puVar8 = (undefined2 *)((undefined1 *)param_2 + -iVar5);
  for (uVar6 = param_3 >> 1; uVar6 != 0; uVar6 = uVar6 - 1) {
    puVar4 = puVar8;
    puVar8 = puVar8 + (uint)bVar9 * -2 + 1;
    puVar2 = puVar7;
    puVar7 = puVar7 + (uint)bVar9 * -2 + 1;
    *puVar4 = *puVar2;
  }
  if ((param_3 & 1) != 0) {
    *(undefined1 *)((int)puVar8 + iVar5) = *(undefined1 *)((int)puVar7 + iVar5);
  }
  return;
}


