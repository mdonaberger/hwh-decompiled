/* Function: FUN_10e8_0053 at 10e8:0053 */

int __cdecl16far FUN_10e8_0053(undefined2 param_1)

{
  undefined2 *puVar1;
  int *piVar2;
  int iVar3;
  undefined2 uVar4;
  char *in_DX;
  undefined2 *puVar5;
  int unaff_BP;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  int iVar6;
  int unaff_SS;
  undefined4 local_1a;
  int local_16;
  undefined4 local_14;
  char *pcVar7;
  undefined2 uVar8;
  undefined4 uVar9;
  int *piVar10;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar9 = CONCAT22(unaff_SI,unaff_DI);
  FUN_10a0_1745(*(undefined2 *)0xf74);
  piVar2 = (int *)FUN_1018_14d8(0x7073,(char *)s_waveOutUnprepareHeader__line_____1150_2338 + 0x3c,
                                param_1,uVar9);
  piVar10 = (int *)CONCAT22(in_DX,piVar2);
  if (piVar10 == (int *)0x0) {
    FUN_10a0_15b0();
    FUN_1050_19ba();
  }
  else {
    FUN_10a8_06fa(piVar2,in_DX);
    local_16 = (int)**(char **)piVar10;
    iVar3 = FUN_10e8_0000(local_16);
    if (CONCAT22(in_DX,iVar3) != 0) {
      pcVar7 = in_DX;
      for (iVar6 = 0; iVar6 < local_16; iVar6 = iVar6 + 1) {
        pcVar7 = (char *)0x10a8;
        iVar3 = 0xf2;
        uVar4 = FUN_10a8_060b(0x15,0);
        *(undefined2 *)(iVar6 * 4 + 0xf6) = in_DX;
        *(undefined2 *)(iVar6 * 4 + 0xf4) = uVar4;
      }
      local_1a = (undefined2 *)CONCAT22(((int *)piVar10)[1],(undefined2 *)(*piVar10 + 2));
      for (iVar6 = 0; iVar6 < local_16; iVar6 = iVar6 + 1) {
        puVar1 = (undefined2 *)*(int *)(iVar3 + iVar6 * 4 + 2);
        local_14 = (undefined2 *)CONCAT22(0x14e,puVar1);
        puVar5 = puVar1;
        uVar4 = FUN_1018_14d8(0x7073,0x746f,*local_1a);
        if (CONCAT22(puVar5,uVar4) == 0) {
          FUN_10a0_15b0();
          pcVar7 = (char *)s_LoadSpotList_2_1150_29a6;
          local_16 = 0x171;
          FUN_1050_19ba();
          iVar3 = unaff_SS;
        }
        else {
          iVar3 = 0x181;
          FUN_10c0_142d(uVar4,puVar5);
          uVar4 = FUN_10a0_15b0();
          uVar8 = 0x10a0;
          pcVar7 = (char *)0x18f;
          FUN_10a8_0fff();
          *(ulong *)(puVar1 + 1) = CONCAT22(uVar4,uVar8);
          *local_14 = *local_1a;
        }
        local_1a = (undefined2 *)CONCAT22(local_1a._2_2_,(undefined2 *)local_1a + 1);
      }
    }
    unaff_SS = 0x1c1;
    FUN_10c0_1450((int *)piVar10,(int)((ulong)piVar10 >> 0x10));
  }
  return unaff_SS;
}


