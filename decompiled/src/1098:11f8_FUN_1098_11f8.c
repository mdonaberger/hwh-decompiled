/* Function: FUN_1098_11f8 at 1098:11f8 */

void __cdecl16far FUN_1098_11f8(undefined2 param_1,char *param_2,int *param_3)

{
  int *piVar1;
  int unaff_SI;
  undefined2 uVar2;
  undefined2 unaff_SS;
  char *local_8;
  
  local_8 = (char *)s_Failure_with_no_catch_block_acti_1150_11fa + 0x10;
  FUN_1000_41cb();
  local_8 = param_2;
  local_8 = (char *)FUN_1098_0c79(param_1);
  GETVIEWPORTORGEX(0x1000,&local_8,unaff_SS);
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  piVar1 = (int *)param_3 + 1;
  *piVar1 = (int)(local_8 + *piVar1);
  *param_3 = *param_3 + unaff_SI;
  GETWINDOWORGEX((char *)s_AppEventMessage_1150_11da + 6,&local_8,unaff_SS);
  piVar1 = (int *)param_3 + 1;
  *piVar1 = *piVar1 - (int)local_8;
  *param_3 = *param_3 - unaff_SI;
  return;
}


