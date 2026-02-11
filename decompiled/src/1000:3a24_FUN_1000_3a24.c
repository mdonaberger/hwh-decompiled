/* Function: FUN_1000_3a24 at 1000:3a24 */

int __cdecl16far FUN_1000_3a24(void)

{
  int in_AX;
  byte in_CL;
  
  if (in_CL < 0x10) {
    return in_AX << (in_CL & 0x1f);
  }
  return 0;
}


