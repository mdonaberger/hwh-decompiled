/* Function: FUN_1000_4b48 at 1000:4b48 */

int __cdecl16far FUN_1000_4b48(uint param_1)

{
  int iVar1;
  
  iVar1 = 0;
  do {
    if ((byte)((undefined1 *)&DAT_1150_4c98)[iVar1] == param_1) {
      return iVar1;
    }
    iVar1 = iVar1 + 1;
  } while (iVar1 < 6);
  return -1;
}


