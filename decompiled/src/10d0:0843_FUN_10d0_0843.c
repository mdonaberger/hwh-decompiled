/* Function: FUN_10d0_0843 at 10d0:0843 */

void __cdecl16far FUN_10d0_0843(undefined4 param_1,int param_2,int param_3)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(char *)(iVar1 + 0x12) == '\0') {
    *(int *)(iVar1 + 0x19) = param_2;
    *(int *)(iVar1 + 0x15) = param_2;
    *(int *)(iVar1 + 0x17) = param_3;
    *(int *)(iVar1 + 0x13) = param_3;
    *(undefined1 *)(iVar1 + 0x12) = 1;
  }
  else {
    if (param_2 < *(int *)(iVar1 + 0x15)) {
      *(int *)(iVar1 + 0x15) = param_2;
    }
    if (*(int *)(iVar1 + 0x19) < param_2) {
      *(int *)(iVar1 + 0x19) = param_2;
    }
    if (param_3 < *(int *)(iVar1 + 0x13)) {
      *(int *)(iVar1 + 0x13) = param_3;
    }
    if (*(int *)(iVar1 + 0x17) < param_3) {
      *(int *)(iVar1 + 0x17) = param_3;
    }
  }
  return;
}


