//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1f04_FUN_1000_1f04.c
// Function: 1000:1f04_FUN_1000_1f04
// Address: 1000:1f04
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Flag manipulation - Sets/clears bit flags for window state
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

/* Function: FUN_1000_1f04 at 1000:1f04 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_1f04(int param_1)

{
  uint *puVar1;
  code *pcVar2;
  undefined2 uVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar4;
  bool bVar5;
  
  iVar4 = unaff_BP + 1;
  puVar1 = (uint *)(param_1 * 2 + 0x45ac);
  bVar5 = false;
  *puVar1 = *puVar1 & 0xfdff;
  pcVar2 = (code *)swi(0x21);
  uVar3 = (*pcVar2)();
  if (bVar5) {
    FUN_1000_1e9a(uVar3,iVar4);
  }
  return;
}



