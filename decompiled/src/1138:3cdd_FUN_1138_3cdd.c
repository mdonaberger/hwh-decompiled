/* Function: FUN_1138_3cdd at 1138:3cdd */

void __cdecl16far FUN_1138_3cdd(void)

{
  undefined2 uVar1;
  undefined2 in_AX;
  undefined2 uVar2;
  undefined2 *puVar3;
  int in_BX;
  undefined2 *puVar4;
  int unaff_BP;
  undefined2 unaff_SI;
  undefined2 unaff_SS;
  
  puVar4 = (undefined2 *)(*(int *)(in_BX + 4) + unaff_BP);
  puVar4[3] = in_BX;
  puVar4[4] = in_AX;
  puVar4[5] = &stack0x0004;
  uVar2 = FUN_1000_011b();
  puVar4[7] = uVar2;
  puVar4[8] = unaff_SI;
  puVar4[1] = (char *)s_PlayMoviSndBufferWin_flag____d__l_1150_282d + 0xc;
  puVar4[2] = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
  puVar4[6] = 0;
  puVar4[9] = 0;
  puVar3 = (undefined2 *)FUN_1138_3cb6();
  uVar2 = puVar3[1];
  puVar4[0xd] = *puVar3;
  puVar4[0xe] = uVar2;
  puVar3 = (undefined2 *)FUN_1138_3cc9();
  uVar1 = *puVar3;
  *puVar3 = puVar4;
  *puVar4 = uVar1;
  return;
}


