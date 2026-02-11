/* Function: FUN_1098_1a01 at 1098:1a01 */

void __cdecl16far FUN_1098_1a01(undefined2 param_1,undefined2 param_2,undefined4 param_3)

{
  undefined2 uVar1;
  uint uVar2;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = *(uint *)((int)param_3 + 4) >> 8 | 0x200;
  uVar1 = CREATESOLIDBRUSH(0x1000);
  FUN_1098_17c2(param_1,param_2,uVar1,uVar2);
  DELETEOBJECT((char *)s_AppEventMessage_1150_11da + 6,uVar1);
  return;
}


