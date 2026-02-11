/* Function: FUN_1000_01a4 at 1000:01a4 */

void FUN_1000_01a4(void)

{
  char *pcVar1;
  char *pcVar2;
  char *pcVar3;
  int in_stack_0000000a;
  int in_stack_0000000c;
  int in_stack_0000000e;
  int in_stack_00000010;
  uint in_stack_00000012;
  int in_stack_00000014;
  
  pcVar1 = (char *)0x43fe;
  pcVar3 = (char *)s_GetSaveFileName_1150_3bc5 + 8;
  if (in_stack_00000014 == 0) {
    pcVar1 = (char *)0x407e;
    pcVar3 = (char *)0x3f6a;
  }
  pcVar2 = (char *)(in_stack_00000012 & 0x7fff);
  if (((pcVar2 != (char *)0x7fff) && (pcVar2 != pcVar1)) &&
     ((pcVar1 < pcVar2 ||
      (((((pcVar2 != (char *)0x0 || in_stack_00000010 != 0) || in_stack_0000000e != 0) ||
        in_stack_0000000c != 0) || in_stack_0000000a != 0 && (pcVar2 < pcVar3)))))) {
    DAT_1150_0030 = 0x22;
  }
  return;
}


