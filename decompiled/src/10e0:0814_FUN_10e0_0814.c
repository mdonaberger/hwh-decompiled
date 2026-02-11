/* Function: FUN_10e0_0814 at 10e0:0814 */

void __cdecl16far FUN_10e0_0814(void)

{
  int unaff_BP;
  int iVar1;
  undefined2 unaff_SS;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  if (*(int *)0x2024 != 0) {
    WAVEOUTRESET(0x1000,*(undefined2 *)0x2024);
    for (iVar1 = 0; iVar1 < 6; iVar1 = iVar1 + 1) {
      if (*(char *)(iVar1 + 0x7724) == 'P') {
        WAVEOUTUNPREPAREHEADER
                  ((char *)s_AppEventMessage_1150_11da + 6,0x20,iVar1 * 0x20 + 0x7664,unaff_SS);
        *(undefined1 *)(iVar1 + 0x7724) = 0x44;
      }
    }
    WAVEOUTCLOSE((char *)s_AppEventMessage_1150_11da + 6,*(undefined2 *)0x2024);
  }
  *(undefined2 *)0x203a = 0;
  *(undefined2 *)0x2024 = 0;
  *(undefined2 *)0x758e = 0;
  *(undefined2 *)0x2028 = 0;
  return;
}


