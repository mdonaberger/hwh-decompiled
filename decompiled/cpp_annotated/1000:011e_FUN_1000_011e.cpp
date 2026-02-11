//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:011e_FUN_1000_011e.c
// Function: 1000:011e_FUN_1000_011e
// Address: 1000:011e
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Event dispatcher - Processes Windows message queue with priority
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

/* Function: FUN_1000_011e at 1000:011e */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1000_011e(void)

{
  char cVar1;
  uint uVar2;
  char *pcVar3;
  char *pcVar4;
  char *unaff_SI;
  // Register variable - x86 register passed by caller
  char *unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_ES;
  // Register variable - x86 register passed by caller
  undefined2 unaff_CS;
  // Register variable - x86 register passed by caller
  
  while( true ) {
    uVar2 = 0x100;
    pcVar3 = unaff_DI;
    for (pcVar4 = unaff_SI; pcVar4 != unaff_DI; pcVar4 = pcVar4 + 6) {
      if ((*pcVar4 != -1) && ((byte)pcVar4[1] < uVar2)) {
        uVar2 = (uint)(byte)pcVar4[1];
        pcVar3 = pcVar4;
      }
    }
    if (pcVar3 == unaff_DI) break;
    cVar1 = *pcVar3;
    *pcVar3 = -1;
    if (cVar1 == '\0') {
      unaff_CS = 0x1000;
      (**(code **)(pcVar3 + 2))();
    }
    else {
      (**(code **)(pcVar3 + 2))(unaff_CS);
      // Register variable - x86 register passed by caller
    }
  }
  return;
}



