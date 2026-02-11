//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4584_FUN_1000_4584.c
// Function: 1000:4584_FUN_1000_4584
// Address: 1000:4584
// Segment: 1000 - Main code segment - Core application logic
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

/* Function: FUN_1000_4584 at 1000:4584 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4584(void)

{
  int iVar1;
  
  iVar1 = GLOBALHANDLE();
  if (iVar1 != 0) {
    GLOBALSIZE((char *)s_AppEventMessage_1150_11da + 6,iVar1);
    // String constant reference
    return;
  }
  return;
}



