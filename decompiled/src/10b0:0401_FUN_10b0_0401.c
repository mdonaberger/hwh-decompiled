/* Function: FUN_10b0_0401 at 10b0:0401 */

undefined2 __cdecl16far FUN_10b0_0401(undefined2 param_1,undefined2 param_2,long *param_3)

{
  undefined1 extraout_AH;
  undefined1 extraout_AH_00;
  undefined1 extraout_AH_01;
  undefined1 extraout_AH_02;
  undefined1 uVar1;
  long *plVar2;
  undefined2 uVar3;
  undefined1 local_6a [78];
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined1 *puStack_18;
  char cVar4;
  
  FUN_1000_41cb();
  if (*param_3 == 0x6a) {
    uVar3 = (undefined2)((ulong)param_3 >> 0x10);
    plVar2 = (long *)param_3;
    if ((plVar2[1] == 0x5c4) && (plVar2[2] == 0x7c)) {
      if (plVar2[5] == 0) {
        cVar4 = (char)((uint)param_2 >> 8);
        FUN_1000_32f7();
        uVar1 = extraout_AH_01;
      }
      else {
        cVar4 = '\x01';
        uVar1 = extraout_AH;
      }
      goto LAB_10b0_04b6;
    }
  }
  cVar4 = '\0';
  puStack_18 = local_6a;
  uStack_1a = 0x1000;
  uStack_1c = 0x489;
  FUN_1000_32f7();
  uVar1 = extraout_AH_00;
LAB_10b0_04b6:
  if (cVar4 == '\0') {
    cVar4 = '\0';
    FUN_1050_19ba();
    uVar1 = extraout_AH_02;
  }
  return CONCAT11(uVar1,cVar4);
}


