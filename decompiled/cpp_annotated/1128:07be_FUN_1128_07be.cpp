//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:07be_FUN_1128_07be.c
// Function: 1128:07be_FUN_1128_07be
// Address: 1128:07be
// Segment: 1128 - Code segment - Additional system functions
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

/* Function: FUN_1128_07be at 1128:07be */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_07be(undefined2 param_1,int param_2,undefined4 param_3)

{
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_1e;
  undefined4 local_1c;
  undefined2 local_18;
  undefined2 local_16;
  undefined2 local_14;
  char *local_12;
  char *local_10;
  
  FUN_1000_41cb();
  *(undefined2 *)0x3c1c = param_1;
  if (param_2 == 0) {
    local_1e = 0x2b;
    local_1c = param_3;
    local_18 = 0;
    local_16 = 4;
    local_14 = param_1;
    local_10 = (char *)0x802;
    LOADICON();
    // Load icon - Loads icon from resources
    local_10 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    local_12 = (char *)0x812;
    LOADCURSOR();
    // Load cursor - Loads cursor from resources
    local_10 = (char *)0x81c;
    GETSTOCKOBJECT();
    local_10 = (char *)&local_1e;
    local_12 = (char *)s_AppEventMessage_1150_11da + 6;
    // String constant reference
    local_14 = 0x839;
    REGISTERCLASS();
    // Register class - Registers window class
  }
  return;
}



