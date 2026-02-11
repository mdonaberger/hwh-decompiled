//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:357a_FUN_1000_357a.c
// Function: 1000:357a_FUN_1000_357a
// Address: 1000:357a
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Button handler - Handles button clicks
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

/* Function: FUN_1000_357a at 1000:357a */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_357a(void)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar3;
  undefined1 in_CF;
  // Register variable - x86 register passed by caller
  undefined2 in_stack_0000000a;
  
  iVar3 = unaff_BP + 1;
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)();
  if ((bool)in_CF) {
  // Register variable - x86 register passed by caller
    in_stack_0000000a = FUN_1000_1e9a(uVar2,iVar3);
  }
  return in_stack_0000000a;
}



