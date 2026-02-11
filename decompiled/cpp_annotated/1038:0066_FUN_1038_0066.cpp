//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1038:0066_FUN_1038_0066.c
// Function: 1038:0066_FUN_1038_0066
// Address: 1038:0066
// Segment: 1038 - Unknown segment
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

/* Function: FUN_1038_0066 at 1038:0066 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1038_0066(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1000_480f(param_4,param_5,(char *)s_AppEventMessage_1150_11da + 0x10,unaff_SS);
  // String constant reference
  // Register variable - x86 register passed by caller
  FUN_1080_0619(param_1,param_2,param_3);
  FUN_1038_0000((char *)s_AppEventMessage_1150_11da + 0x10);
  // String constant reference
  return;
}



