//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1130:00aa_FUN_1130_00aa.c
// Function: 1130:00aa_FUN_1130_00aa
// Address: 1130:00aa
// Segment: 1130 - Unknown segment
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

/* Function: FUN_1130_00aa at 1130:00aa */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1130_00aa(undefined2 param_1,undefined2 param_2)

{
  undefined1 *puVar1;
  undefined2 uVar2;
  char *pcVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long lVar4;
  undefined1 local_74;
  undefined1 local_73 [91];
  undefined2 uStack_18;
  char *pcStack_16;
  undefined2 uStack_14;
  char *pcStack_12;
  char *local_10;
  
  FUN_1000_41cb();
  local_74 = 0x5f;
  _local_10 = "68";
  FUN_1000_156c();
  _local_10 = (char *)CONCAT22(0xe1,local_10);
  lVar4 = GETPROCADDRESS();
  // Get procedure address - Resolves function pointer from DLL by name
  uVar2 = (undefined2)((ulong)lVar4 >> 0x10);
  if (lVar4 == 0) {
    _local_10 = (char *)0x11e00105;
    lVar4 = GETPROCADDRESS();
    // Get procedure address - Resolves function pointer from DLL by name
    uVar2 = (undefined2)((ulong)lVar4 >> 0x10);
  }
  _local_10 = (char *)CONCAT22(&local_74,(char *)s_AppEventMessage_1150_11da + 6);
  // String constant reference
  pcVar3 = (char *)0x1000;
  pcStack_12 = (char *)0x127;
  puVar1 = (undefined1 *)FUN_1000_14f8();
  _local_10 = (char *)CONCAT22(uVar2,puVar1);
  if ((_local_10 != (undefined1 *)0x0) && (*_local_10 = 0, lVar4 == 0)) {
    _local_10 = (char *)CONCAT22(&local_74,0x1000);
    pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    pcStack_12 = (char *)0x153;
    lVar4 = GETPROCADDRESS();
    // Get procedure address - Resolves function pointer from DLL by name
    if (lVar4 == 0) {
      _local_10 = (char *)CONCAT22(unaff_SS,&local_74);
      pcStack_12 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      uStack_14 = 0x177;
      lVar4 = GETPROCADDRESS();
      // Get procedure address - Resolves function pointer from DLL by name
    }
  }
  if (lVar4 == 0) {
    _local_10 = (char *)CONCAT22(local_73,pcVar3);
    pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    pcStack_12 = (char *)0x1a2;
    lVar4 = GETPROCADDRESS();
    // Get procedure address - Resolves function pointer from DLL by name
    if (lVar4 == 0) {
      _local_10 = (char *)CONCAT22(unaff_SS,local_73);
      pcStack_12 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      pcVar3 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      uStack_14 = 0x1c6;
      lVar4 = GETPROCADDRESS();
      // Get procedure address - Resolves function pointer from DLL by name
    }
  }
  if ((lVar4 == 0) && (*(int *)0x3c5a == 0)) {
    _local_10 = (char *)CONCAT22((char *)s_Speech_initialization_failed__1150_3c7c,param_2);
    // String constant reference
    pcStack_12 = (char *)param_1;
    uStack_14 = 0;
    uStack_18 = 0x1fd;
    pcStack_16 = pcVar3;
    MESSAGEBOX();
    // Message box - Displays modal dialog with text to user
    *(int *)0x3c5a = *(int *)0x3c5a + 1;
  }
  return (int)lVar4;
}



