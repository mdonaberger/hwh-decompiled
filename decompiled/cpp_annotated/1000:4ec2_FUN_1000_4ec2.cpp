//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4ec2_FUN_1000_4ec2.c
// Function: 1000:4ec2_FUN_1000_4ec2
// Address: 1000:4ec2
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

/* Function: FUN_1000_4ec2 at 1000:4ec2 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4ec2(void)

{
  undefined2 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  int local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0;
  GETCURRENTTASK();
  ENUMTASKWINDOWS((char *)s_AppEventMessage_1150_11da + 6,&local_4,unaff_SS,0x4eab,0x1000);
  // Enum task windows - Enumerates all windows of task
  // String constant reference
  // Register variable - x86 register passed by caller
  if (local_4 == 0) {
    uVar1 = 0x1000;
  }
  else {
    uVar1 = 0x2000;
  }
  return uVar1;
}



