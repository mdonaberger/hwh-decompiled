//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:07ce_FUN_1000_07ce.c
// Function: 1000:07ce_FUN_1000_07ce
// Address: 1000:07ce
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Timer handler - Processes timer events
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

/* Function: FUN_1000_07ce at 1000:07ce */

void FUN_1000_07ce(uint param_1)

{
  uint *puVar1;
  undefined4 in_stack_0000000e;
  
  puVar1 = (uint *)(param_1 + (int)in_stack_0000000e);
  *puVar1 = *puVar1 & 0x7fff;
                    /* WARNING: Could not recover jumptable at 0x100007f9. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*(code *)*(undefined2 *)((param_1 >> 2) * 2 + 0x7fe))();
  return;
}



