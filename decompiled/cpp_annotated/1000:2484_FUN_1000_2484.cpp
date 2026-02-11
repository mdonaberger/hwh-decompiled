//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:2484_FUN_1000_2484.c
// Function: 1000:2484_FUN_1000_2484
// Address: 1000:2484
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Input validate - Validates user input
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

/* Function: FUN_1000_2484 at 1000:2484 */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1000_2484(void)

{
  char *pcVar1;
  int iVar2;
  char *unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_ES;
  // Register variable - x86 register passed by caller
  
  iVar2 = -1;
  do {
    if (iVar2 == 0) {
      return;
    }
    iVar2 = iVar2 + -1;
    pcVar1 = unaff_DI;
    unaff_DI = unaff_DI + 1;
  } while (*pcVar1 != '\0');
  return;
}



