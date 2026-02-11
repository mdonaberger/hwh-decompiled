/* Function: FUN_1098_04fb at 1098:04fb */

void __cdecl16far FUN_1098_04fb(undefined2 *param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  int unaff_BP;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 *)param_1;
  puVar2[1] = 0;
  *param_1 = 0;
  uVar1 = GETSYSTEMMETRICS(0x1000,0);
  puVar2[3] = uVar1;
  uVar1 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,1);
  puVar2[2] = uVar1;
  return;
}


