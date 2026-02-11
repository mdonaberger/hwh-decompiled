//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:189a_FUN_1000_189a.c
// Function: 1000:189a_FUN_1000_189a
// Address: 1000:189a
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Checksum - Verifies data integrity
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

/* Function: FUN_1000_189a at 1000:189a */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_189a(undefined2 param_1,undefined2 param_2)

{
  int iVar1;
  int iVar2;
  
  iVar1 = FUN_1000_17e9(param_2);
  if (iVar1 != 0) {
    iVar2 = FUN_1000_17ca(iVar1);
    if (iVar2 != 0) {
      FUN_1000_178c(iVar1);
    }
  }
  return;
}



