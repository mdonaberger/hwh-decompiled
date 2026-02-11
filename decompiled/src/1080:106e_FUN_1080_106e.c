/* Function: FUN_1080_106e at 1080:106e */

void __cdecl16far FUN_1080_106e(int param_1)

{
  undefined2 uVar1;
  undefined2 in_DX;
  int unaff_BP;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if ((*(int *)(param_1 * 8 + 0x61e6) != 0 || *(int *)(param_1 * 8 + 0x61e8) != 0) &&
     (*(int *)(param_1 * 8 + 0x61ea) != 0 || *(int *)(param_1 * 8 + 0x61ec) != 0)) {
    uVar1 = FUN_10c0_0560(*(undefined2 *)(param_1 * 8 + 0x61e6),
                          *(undefined2 *)(param_1 * 8 + 0x61e8));
    FUN_1080_06fa(*(undefined2 *)(param_1 * 8 + 0x61ea),*(undefined2 *)(param_1 * 8 + 0x61ec),
                  *(undefined2 *)(param_1 * 8 + 0x61e6),*(undefined2 *)(param_1 * 8 + 0x61e8),uVar1,
                  in_DX);
  }
  return;
}


