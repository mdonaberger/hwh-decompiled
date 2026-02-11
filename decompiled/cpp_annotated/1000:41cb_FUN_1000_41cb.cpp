//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:41cb_FUN_1000_41cb.c
// Function: 1000:41cb_FUN_1000_41cb
// Address: 1000:41cb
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

/* Function: FUN_1000_41cb at 1000:41cb */

/* WARNING: Unable to track spacebase fully for stack */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_41cb(void)

{
  undefined1 *in_AX;
  // Register variable - x86 register passed by caller
  uint uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 in_stack_00000000;
  undefined2 in_stack_00000002;
  
  if ((in_AX < &stack0x0004) &&
  // Register variable - x86 register passed by caller
     (uVar1 = -((int)in_AX - (int)&stack0x0004),
     *(int *)0xa + 0x440U <= uVar1 && -(*(int *)0xa + 0x440U) != (int)in_AX - (int)&stack0x0004)) {
    *(undefined2 *)(uVar1 - 2) = in_stack_00000002;
    *(undefined2 *)(uVar1 - 4) = in_stack_00000000;
    return uVar1;
  }
  FUN_1000_4f92((char *)s_Runtime_Error__Stack_Overflow_1150_4bc6);
  // String constant reference
  *(char *)(unaff_BP + 0x57) = *(char *)(unaff_BP + 0x57) + (char)in_stack_00000002;
  return 0x8e34;
}



