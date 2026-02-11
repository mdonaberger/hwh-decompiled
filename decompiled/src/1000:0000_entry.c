/* Function: entry at 1000:0000 */

/* Title:  Hollywood High (c) 1996 Theatrix Interactive, Inc., All rights reserved.
   Format: New Executable (NE) Windows
   CRC:    00000000
   
   Program Entry Point (CS:IP):   0001:0000
   Initial Stack Pointer (SS:SP): 002b:0000
   Auto Data Segment Index:       002b
   Initial Heap Size:             1000
   Initial Stack Size:            2000
   Minimum Code Swap Size:        0000
   
   Linker Version:  7.1
   Target OS:       Windows
   Windows Version: 3.10
   
   Program Flags:     0a
           Multi Data
           Protected Mode
   Application Flags: 03
           Windows P.M. API
   Other Flags:       08
    */

void entry(void)

{
  undefined1 *puVar1;
  code *pcVar2;
  char *pcVar3;
  uint uVar4;
  undefined2 uVar5;
  int iVar6;
  undefined2 in_BX;
  undefined2 unaff_SI;
  undefined2 unaff_DI;
  undefined1 *puVar7;
  undefined2 unaff_ES;
  undefined2 unaff_SS;
  undefined4 uVar8;
  char *pcVar9;
  
                    /* Segment:    1
                       Offset:     00000a00
                       Length:     5376
                       Min Alloc:  5376
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  pcVar9 = (char *)0x0;
  FUN_1138_0363(0);
  uVar8 = INITTASK();
  if ((int)uVar8 != 0) {
    *(undefined2 *)0x14 = 0xffff;
    puVar7 = (undefined1 *)&DAT_1150_4eb6;
    DAT_1150_0038 = unaff_ES;
    DAT_1150_003a = unaff_DI;
    DAT_1150_003c = unaff_SI;
    DAT_1150_003e = in_BX;
    DAT_1150_0040 = (int)((ulong)uVar8 >> 0x10);
    for (iVar6 = 0x401c; iVar6 != 0; iVar6 = iVar6 + -1) {
      puVar1 = puVar7;
      puVar7 = puVar7 + 1;
      *puVar1 = 0;
    }
    WAITEVENT();
    pcVar9 = (char *)s_AppEventMessage_1150_11da + 6;
    pcVar3 = (char *)INITAPP((char *)s_AppEventMessage_1150_11da + 6);
    if (DAT_1150_00b8 != 0) {
      pcVar9 = pcVar3;
      MESSAGEBOX((char *)s_AppEventMessage_1150_11da + 6,0x1010,0xa6,
                 (char *)s_AnimateIdle_____a_>things__1150_114b + 5,0x76,
                 (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
      pcVar3 = (char *)0x0;
    }
    if (pcVar3 != (char *)0x0) {
      pcVar2 = (code *)swi(0x21);
      DAT_1150_0042 = (*pcVar2)();
      uVar4 = GETWINFLAGS();
      if ((uVar4 & 1) != 0) {
        DAT_1150_0032 = 8;
      }
      if ((uVar4 & 0x400) != 0) {
        DAT_1150_0036 = 1;
      }
      DAT_1150_0034 = (uVar4 & 0xe) >> 1;
      if (((DAT_1150_0034 & 4) == 0) && (DAT_1150_0034 != 0)) {
        DAT_1150_0034 = DAT_1150_0034 + 1;
      }
      FUN_1000_011e();
      uVar5 = FUN_1110_05be(DAT_1150_0040,DAT_1150_003e,DAT_1150_0038,DAT_1150_003c,DAT_1150_003a);
      if (DAT_1150_0049 == 0) {
        FUN_1000_4a0c(uVar5);
      }
      FUN_1000_4a21();
      FUN_1000_0162(0x4e98,0x4e68);
      return;
    }
  }
  FUN_1000_4a0c(0xff,pcVar9);
  pcVar2 = (code *)swi(0x21);
  (*pcVar2)();
  return;
}


