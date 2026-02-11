/* Function: FUN_10f0_28db at 10f0:28db */

int * __cdecl16far FUN_10f0_28db(int param_1,uint param_2,int param_3)

{
  char cVar1;
  long *plVar2;
  int *piVar3;
  uint uVar4;
  undefined2 *puVar5;
  undefined2 in_DX;
  int iVar6;
  int unaff_BP;
  int *unaff_SS;
  char local_d;
  int *local_c;
  int iStack_a;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  plVar2 = (long *)FUN_10f0_2870();
  local_c = *(int **)CONCAT22(in_DX,plVar2);
  if (local_c == (int *)0x0) {
    if (param_3 == 0) {
      if ((param_2 & 4) == 0) {
        local_c = (int *)CONCAT22(param_1,unaff_SS);
        FUN_1050_19ba((char *)s_sprite_undefined_1150_2e2e);
      }
    }
    else {
      if ((param_2 & 2) == 0) {
        local_d = '\x01';
      }
      else {
        FUN_10c0_1473();
        FUN_10f0_1c55();
        local_d = ')';
        FUN_10c0_1473();
      }
      if (local_d == '\0') {
        local_c = (int *)0x0;
      }
      else {
        piVar3 = (int *)FUN_10f0_27cb();
        iVar6 = param_1 + -1 >> 0xf;
        uVar4 = FUN_1000_3a24();
        puVar5 = (undefined2 *)(uVar4 + *(uint *)0x884a);
        iVar6 = (iVar6 + (uint)CARRY2(uVar4,*(uint *)0x884a)) * 0x100 + *(int *)0x884c;
        puVar5[1] = in_DX;
        *puVar5 = piVar3;
        local_c = (int *)CONCAT22(in_DX,piVar3);
      }
    }
  }
  if ((((local_c != (int *)0x0) && (*local_c = param_1, (param_2 & 1) != 0)) &&
      (cVar1 = FUN_10f0_202a(), cVar1 == '\0')) && ((param_2 & 4) == 0)) {
    local_c = (int *)CONCAT22(param_1,unaff_SS);
    FUN_1050_19ba((char *)s_LoadSpritePtr_failed_1150_2e4d);
  }
  return (int *)local_c;
}


