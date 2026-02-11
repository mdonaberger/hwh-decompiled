/* Function: FUN_1000_1f66 at 1000:1f66 */

void __cdecl16near FUN_1000_1f66(void)

{
  int unaff_BP;
  undefined2 unaff_SS;
  
  if ((*(byte *)(unaff_BP + -1) & 0x20) != 0) {
    *(int *)(unaff_BP + 0x10) = *(int *)(unaff_BP + 0x10) + 4;
    return;
  }
  *(int *)(unaff_BP + 0x10) = *(int *)(unaff_BP + 0x10) + 2;
  return;
}


