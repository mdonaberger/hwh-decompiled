//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:052f_FUN_1110_052f.c
// Function: 1110:052f_FUN_1110_052f
// Address: 1110:052f
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Path operations - Handles file path operations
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

/* Function: FUN_1110_052f at 1110:052f */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_052f(void)

{
  int iVar1;
  int iVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char acStack_108 [242];
  undefined2 uStack_16;
  undefined2 uStack_14;
  char *pcStack_12;
  
  FUN_1000_41cb();
  pcStack_12 = (char *)0x553;
  iVar1 = GETMODULEFILENAME();
  pcStack_12 = (char *)s_AppEventMessage_1150_11da + 6;
  // String constant reference
  uStack_14 = 0x569;
  iVar2 = FUN_1000_1598();
  if (iVar2 == 0) {
    acStack_108[iVar1] = '\0';
    iVar1 = iVar1 + -5;
    while ((0 < iVar1 && ((*(byte *)(acStack_108[iVar1 + 3] + 0x4a73) & 0xe) != 0))) {
      iVar1 = iVar1 + -1;
    }
    iVar1 = FUN_1000_15dc();
    if (iVar1 != 0) {
      pcStack_12 = (char *)s_Mac_Window_1150_3c1e;
      // String constant reference
      uStack_14 = 0x1000;
      uStack_16 = 0x5b3;
      FUN_1000_1600();
    }
  }
  return;
}



