//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:0974_FUN_1110_0974.c
// Function: 1110:0974_FUN_1110_0974
// Address: 1110:0974
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Segment function - Function in additional code segment
//
// Architecture Notes:
//   - 16-bit Windows 3.10 NE format (New Executable)
//   - Protected mode with segment:offset addressing
//   - Windows 3.1 API (WINPROCS near/far calling conventions)
//   - DAT_<seg>_<off> = Global data variables
//   - s_<name>_<seg>_<off> = String constants
//
// Refinement:
//   - Added Windows API documentation
//   - Added inline comments for data references
//   - Preserved original logic and structure
//   - Annotated calling conventions
//
// ========================================================================
//

/* Function: FUN_1110_0974 at 1110:0974 */

char * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_0974(void)

{
  char cVar1;
  undefined1 uVar2;
  undefined2 uVar3;
  int iVar4;
  long in_EDX;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  char *pcVar6;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char local_3e [28];
  char local_22;
  char *local_21;
  int local_18;
  char *local_16;
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined2 uStack_10;
  char *pcStack_e;
  long lVar7;
  
  FUN_1000_41cb();
  FUN_1000_4a6b();
  pcStack_e = (char *)0x1000;
  uStack_10 = 0x99b;
  cVar1 = FUN_1038_00d0();
  if (cVar1 == '\0') {
    pcStack_e = (char *)0x9af;
    FUN_1110_1479();
    FUN_1110_0816();
    uVar3 = FUN_1110_18e5();
    *(undefined2 *)0x8c50 = (int)in_EDX;
    *(undefined2 *)0x8c4e = uVar3;
    while (*(char *)0x341e == '\0') {
      pcStack_e = (char *)0x9cf;
      FUN_1000_4a6b();
      pcStack_e = local_3e;
      uStack_10 = 0x1000;
      uVar5 = 0x1038;
      uStack_12 = 0x9da;
      cVar1 = FUN_1038_00d0();
      uVar3 = (undefined2)in_EDX;
      if (cVar1 == '\0') {
        pcVar6 = (char *)s_NewAnimation_1_1150_1109 + 7;
        // String constant reference
        uVar5 = FUN_1110_18e5();
        lVar7 = CONCAT22(uVar3,uVar5);
        in_EDX = *(long *)0x8c4e - lVar7;
        if (*(int *)0x62ee < in_EDX) {
        // Register variable - x86 register passed by caller
          *(long *)0x8c4e = *(int *)0x62ee + lVar7;
        }
        if ((*(char *)0x341f == '\0') || (*(long *)0x8c4e - lVar7 < 0)) {
          if (*(long *)0x8c4e - lVar7 < 0) {
            *(long *)0x8c4e = *(int *)0x62ee + lVar7;
          }
          while( true ) {
            pcStack_e = (char *)0x0;
            uStack_10 = 0;
            uStack_12 = 0;
            uStack_14 = 1;
            local_18 = 0xa71;
            local_16 = pcVar6;
            iVar4 = PEEKMESSAGE();
            // Peek message - Checks for messages without removing from queue
            if (iVar4 == 0) break;
            pcStack_e = (char *)s_AppEventMessage_1150_11da + 6;
            // String constant reference
            uStack_10 = 0xa4c;
            FUN_1110_08e3();
            if ((local_18 == 0x201) ||
               (pcVar6 = (char *)s_AppEventMessage_1150_11da + 6, local_18 == 0x203)) break;
               // String constant reference
          }
        }
        uVar5 = 0x1058;
        uVar2 = FUN_1058_01fc();
        *(undefined1 *)0x341f = uVar2;
        if (*(char *)0x3420 != '\0') {
          pcStack_e = (char *)0x1058;
          uStack_10 = 0xa98;
          FUN_1110_00d7();
          *(undefined1 *)0x3420 = 0;
        }
      }
      uStack_10 = 0xaaa;
      pcStack_e = (char *)uVar5;
      FUN_1038_0105();
      pcStack_e = (char *)0x1038;
      uStack_10 = 0xab7;
      FUN_10a8_10c5();
    }
  }
  pcStack_e = (char *)0xacd;
  FUN_1038_0105();
  pcStack_e = (char *)0xada;
  FUN_10a8_10c5();
  if (local_22 != '\0') {
    local_16 = local_21;
  }
  return local_16;
}



