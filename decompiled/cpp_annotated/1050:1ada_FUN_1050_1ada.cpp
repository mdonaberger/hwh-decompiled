//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1050:1ada_FUN_1050_1ada.c
// Function: 1050:1ada_FUN_1050_1ada
// Address: 1050:1ada
// Segment: 1050 - Code segment - Additional application functions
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

/* Function: FUN_1050_1ada at 1050:1ada */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1050_1ada(char param_1)

{
  undefined1 extraout_AH;
  undefined1 extraout_AH_00;
  undefined1 uVar1;
  undefined1 local_104 [234];
  char *pcStack_1a;
  undefined2 uStack_18;
  undefined1 *puStack_16;
  
  FUN_1000_41cb();
  uVar1 = extraout_AH;
  if (param_1 == '\0') {
    puStack_16 = local_104;
    uStack_18 = 0x1000;
    pcStack_1a = (char *)s_attempt_to_use_script___s__havin_1150_1acf + 0x41;
    // String constant reference
    FUN_1000_32f7();
    FUN_10a8_0e38();
    uVar1 = extraout_AH_00;
  }
  return CONCAT11(uVar1,param_1);
}



