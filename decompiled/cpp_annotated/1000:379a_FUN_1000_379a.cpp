//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:379a_FUN_1000_379a.c
// Function: 1000:379a_FUN_1000_379a
// Address: 1000:379a
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Clipboard - Handles clipboard operations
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

/* Function: FUN_1000_379a at 1000:379a */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_379a(undefined2 param_1,undefined2 param_2,uint param_3)

{
  code *pcVar1;
  int iVar2;
  undefined2 unaff_SI;
  // Register variable - x86 register passed by caller
  bool bVar3;
  
  bVar3 = false;
  pcVar1 = (code *)swi(0x21);
  iVar2 = (*pcVar1)();
  if (bVar3) {
    iVar2 = FUN_1000_1e9a(iVar2);
  }
  else {
    *(uint *)(iVar2 * 2 + 0x45ac) = param_3 & 0xb8ff | 0x8000;
  }
  return iVar2;
}



