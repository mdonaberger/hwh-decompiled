/* Function: FUN_10f0_25b7 at 10f0:25b7 */

void __cdecl16far FUN_10f0_25b7(undefined4 param_1)

{
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  FUN_10f0_24fd((int)param_1,param_1._2_2_);
  *(undefined4 *)((int)param_1 + 0x40) = 0;
  *(undefined2 *)((int)param_1 + 0x50) = 0;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) | 4;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) & 0xfe;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) & 0xfd;
  *(undefined1 *)((int)param_1 + 0x52) = 0;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) | 8;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) | 0x10;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) & 0x1f;
  *(byte *)((int)param_1 + 0x53) = *(byte *)((int)param_1 + 0x53) | 0x80;
  *(undefined4 *)((int)param_1 + 0x44) = 0;
  *(undefined4 *)((int)param_1 + 0x48) = 0;
  *(undefined4 *)((int)param_1 + 0x4c) = 0xffffffff;
  *(undefined1 *)((int)param_1 + 2) = 1;
  return;
}


