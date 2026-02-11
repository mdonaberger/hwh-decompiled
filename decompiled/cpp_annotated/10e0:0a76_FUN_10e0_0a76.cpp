//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:0a76_FUN_10e0_0a76.c
// Function: 10e0:0a76_FUN_10e0_0a76
// Address: 10e0:0a76
// Segment: 10e0 - Code segment - Additional application functions
//
// Description:
//   Segment function - Function in secondary code segment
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

/* Function: FUN_10e0_0a76 at 10e0:0a76 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_0a76(void)

{
  int iVar1;
  char *pcVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_16 [2];
  undefined2 uStack_14;
  char *pcStack_12;
  undefined2 uStack_10;
  undefined2 uStack_e;
  char *pcStack_c;
  char *pcStack_a;
  
  pcVar2 = (char *)0x1000;
  FUN_1000_41cb();
  if (*(int *)0x2022 == 0) {
    pcStack_a = (char *)s_qwavePlaying__d_1150_221b;
    // String constant reference
    pcStack_c = (char *)0x1000;
    uStack_e = 0xad3;
    FUN_10e0_0000();
    while( true ) {
      pcStack_a = (char *)0x0;
      pcStack_c = (char *)0x3bb;
      uStack_e = 0x3bd;
      uStack_10 = 1;
      uStack_14 = 0xb00;
      pcStack_12 = pcVar2;
      iVar1 = PEEKMESSAGE();
      // Peek message - Checks for messages without removing from queue
      if (iVar1 == 0) break;
      pcStack_a = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      pcStack_c = (char *)0xae2;
      TRANSLATEMESSAGE();
      // Translate message - Translates virtual key messages to character messages
      pcStack_a = local_16;
      pcStack_c = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      pcVar2 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      uStack_e = 0xaec;
      DISPATCHMESSAGE();
      // Dispatch message - Dispatches message to window procedure
    }
    if (*(int *)((char *)s__scrollbar_1150_200b + 0xb) != 0) {
    // String constant reference
      pcStack_a = (char *)0x0;
      pcStack_c = *(char **)((char *)s__scrollbar_1150_200b + 0xb);
      // String constant reference
      uStack_e = *(undefined2 *)((char *)s__scrollbar_1150_200b + 0xb);
      // String constant reference
      uStack_10 = 1;
      pcStack_12 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      uStack_14 = 0xb21;
      iVar1 = PEEKMESSAGE();
      // Peek message - Checks for messages without removing from queue
      if (iVar1 != 0) {
        pcStack_a = (char *)s_AppEventMessage_1150_11da + 6;
        // String constant reference
        pcStack_c = (char *)0xb2f;
        TRANSLATEMESSAGE();
        // Translate message - Translates virtual key messages to character messages
        pcStack_a = local_16;
        pcStack_c = (char *)s_AppEventMessage_1150_11da + 6;
        // String constant reference
        uStack_e = 0xb39;
        DISPATCHMESSAGE();
        // Dispatch message - Dispatches message to window procedure
      }
    }
    return *(undefined2 *)0x2028;
  }
  while( true ) {
    pcStack_a = (char *)0x0;
    pcStack_c = (char *)0x3bb;
    uStack_e = 0x3bd;
    uStack_10 = 1;
    uStack_14 = 0xab9;
    pcStack_12 = pcVar2;
    iVar1 = PEEKMESSAGE();
    // Peek message - Checks for messages without removing from queue
    if (iVar1 == 0) break;
    pcStack_a = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    pcStack_c = (char *)0xa9b;
    TRANSLATEMESSAGE();
    // Translate message - Translates virtual key messages to character messages
    pcStack_a = local_16;
    pcStack_c = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    pcVar2 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    uStack_e = 0xaa5;
    DISPATCHMESSAGE();
    // Dispatch message - Dispatches message to window procedure
  }
  return *(undefined2 *)0x2022;
}



