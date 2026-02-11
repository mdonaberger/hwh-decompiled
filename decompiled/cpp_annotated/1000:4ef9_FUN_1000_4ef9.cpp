//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4ef9_FUN_1000_4ef9.c
// Function: 1000:4ef9_FUN_1000_4ef9
// Address: 1000:4ef9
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

/* Function: FUN_1000_4ef9 at 1000:4ef9 */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4ef9(undefined2 param_1,undefined2 param_2)

{
  uint uVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_CS;
  // Register variable - x86 register passed by caller
  undefined2 local_6;
  undefined2 local_4;
  
  local_6 = FUN_1000_127e(DAT_1150_4c60,DAT_1150_4c62,0x5c);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  if (local_6 == 0 && in_DX == 0) {
    local_4 = DAT_1150_4c62;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    local_6 = DAT_1150_4c60;
    // Data reference: segment 1150 (Data segment - Global data and strings)
  }
  else {
    local_6 = local_6 + 1;
    local_4 = in_DX;
  }
  if (DAT_1150_4dc4 == (char *)0x0 && DAT_1150_4dc6 == 0) {
  // Data reference: segment 1150 (Data segment - Global data and strings)
    uVar1 = FUN_1000_4ec2(local_6,local_4,param_1,param_2,0);
    MESSAGEBOX(unaff_CS,uVar1 | 0x10,local_6,local_4,param_1,param_2);
    // Message box - Displays modal dialog with text to user
    // Register variable - x86 register passed by caller
  }
  else if ((((DAT_1150_4dc6 != -1) || (DAT_1150_4dc4 != (char *)0xffff)) &&
  // Data reference: segment 1150 (Data segment - Global data and strings)
           (DAT_1150_4dc4 != (char *)0x0 || DAT_1150_4dc6 != 0)) && (*_DAT_1150_4dc4 != '\0')) {
           // Data reference: segment 1150 (Data segment - Global data and strings)
    FUN_1000_4e0c(DAT_1150_4dc4,DAT_1150_4dc6,param_1,param_2);
    // Data reference: segment 1150 (Data segment - Global data and strings)
  }
  return;
}



