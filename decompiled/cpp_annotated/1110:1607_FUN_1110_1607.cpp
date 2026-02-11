//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:1607_FUN_1110_1607.c
// Function: 1110:1607_FUN_1110_1607
// Address: 1110:1607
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

/* Function: FUN_1110_1607 at 1110:1607 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_1607(uint param_1,int param_2)

{
  int iVar1;
  
  FUN_1000_41cb();
  if (param_2 != 0) {
    FUN_1050_19ba();
  }
LAB_1110_1636:
  do {
    if ((param_1 & 2) != 0) {
      iVar1 = PEEKMESSAGE();
      // Peek message - Checks for messages without removing from queue
      if (iVar1 != 0) goto LAB_1110_1636;
    }
    if (((((param_1 & 4) == 0) || (iVar1 = PEEKMESSAGE(), iVar1 == 0)) &&
    // Peek message - Checks for messages without removing from queue
        (((param_1 & 8) == 0 || (iVar1 = PEEKMESSAGE(), iVar1 == 0)))) &&
        // Peek message - Checks for messages without removing from queue
       (((param_1 & 0x10) == 0 || (iVar1 = PEEKMESSAGE(), iVar1 == 0)))) {
       // Peek message - Checks for messages without removing from queue
      return;
    }
  } while( true );
}



