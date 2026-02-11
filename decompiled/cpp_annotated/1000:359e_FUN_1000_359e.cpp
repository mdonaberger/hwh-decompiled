//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:359e_FUN_1000_359e.c
// Function: 1000:359e_FUN_1000_359e
// Address: 1000:359e
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Menu handler - Handles menu selections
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

/* Function: FUN_1000_359e at 1000:359e */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_359e(int param_1)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar3;
  undefined1 in_CF;
  // Register variable - x86 register passed by caller
  
  iVar3 = unaff_BP + 1;
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)();
  if ((bool)in_CF) {
  // Register variable - x86 register passed by caller
    uVar2 = FUN_1000_1e9a(uVar2,iVar3);
  }
  else {
    *(undefined2 *)(param_1 * 2 + 0x45ac) = 0;
    uVar2 = 0;
  }
  return uVar2;
}



