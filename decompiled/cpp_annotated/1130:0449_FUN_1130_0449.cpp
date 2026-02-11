//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1130:0449_FUN_1130_0449.c
// Function: 1130:0449_FUN_1130_0449
// Address: 1130:0449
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

/* Function: FUN_1130_0449 at 1130:0449 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1130_0449(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  char *pcVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  pcVar1 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(int *)0x3c54 != 0) {
    (*(code *)*(undefined2 *)0x8dc8)(0x1000,*(undefined2 *)0x3c54);
    (*(code *)*(undefined2 *)0x8dc4)(0x1000,*(undefined2 *)0x3c54);
    *(undefined2 *)0x3c54 = 0;
    *(undefined2 *)0x3c4a = 0;
  }
  if (0x20 < *(int *)0x8dbe) {
    pcVar1 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    FREELIBRARY(0x1000,*(undefined2 *)0x8dbe);
  }
  if (0x20 < *(int *)0x8dbc) {
    FREELIBRARY(pcVar1,*(undefined2 *)0x8dbc);
  }
  *(undefined2 *)0x8dbc = 0;
  *(undefined2 *)0x8dbe = 0;
  *(undefined4 *)0x8dc0 = 0;
  *(undefined4 *)0x8dc4 = 0;
  *(undefined4 *)0x8dc8 = 0;
  *(undefined4 *)0x8dcc = 0;
  *(undefined4 *)0x8dd0 = 0;
  *(undefined4 *)0x8dd4 = 0;
  *(undefined4 *)0x8dd8 = 0;
  *(undefined4 *)0x8ddc = 0;
  *(undefined4 *)0x8de0 = 0;
  *(undefined4 *)0x8de4 = 0;
  *(undefined4 *)0x8de8 = 0;
  *(undefined4 *)0x8dec = 0;
  *(undefined4 *)0x8df0 = 0;
  *(undefined4 *)0x8df4 = 0;
  *(undefined4 *)0x8df8 = 0;
  *(undefined4 *)0x8dfc = 0;
  *(undefined4 *)0x8e00 = 0;
  *(undefined2 *)0x3c4a = 0;
  *(undefined2 *)0x3c46 = 0;
  *(undefined2 *)0x3c44 = 0;
  if (*(long *)0x3c50 != 0) {
    FUN_1120_0ddd(*(undefined2 *)0x3c50,*(undefined2 *)0x3c52);
    *(undefined4 *)0x3c50 = 0;
    *(undefined4 *)0x8db8 = 0;
  }
  return;
}



