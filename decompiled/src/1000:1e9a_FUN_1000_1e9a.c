/* Function: FUN_1000_1e9a at 1000:1e9a */

undefined2 FUN_1000_1e9a(int param_1)

{
  if (param_1 < 0) {
    if (-DAT_1150_4818 == param_1 || -param_1 < DAT_1150_4818) {
      DAT_1150_0030 = -param_1;
      DAT_1150_4614 = 0xffff;
      return 0xffff;
    }
  }
  else if (param_1 < 0x59) goto LAB_1000_1eae;
  param_1 = 0x57;
LAB_1000_1eae:
  DAT_1150_4614 = param_1;
  DAT_1150_0030 = (int)*(char *)(param_1 + 0x4616);
  return 0xffff;
}


