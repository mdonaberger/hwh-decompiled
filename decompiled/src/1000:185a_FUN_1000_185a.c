/* Function: FUN_1000_185a at 1000:185a */

int __cdecl16far FUN_1000_185a(void)

{
  int iVar1;
  undefined2 in_DX;
  
  iVar1 = FUN_1000_1808(0x128);
  *(undefined2 *)(iVar1 + 0xc) = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
  *(undefined2 *)(iVar1 + 10) = 0x60;
  *(undefined2 *)(iVar1 + 0x10) = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
  *(undefined2 *)(iVar1 + 0xe) = 0x1b9;
  return iVar1;
}


