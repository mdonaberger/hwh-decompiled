//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:249a_FUN_1000_249a.c
// Function: 1000:249a_FUN_1000_249a
// Address: 1000:249a
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Data transform - Transforms data between formats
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

/* Function: FUN_1000_249a at 1000:249a */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1000_249a(void)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int unaff_DI;
  // Register variable - x86 register passed by caller
  int iVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  iVar2 = unaff_DI - (unaff_BP + -0x96);
  iVar1 = (*(code *)*(undefined2 *)(unaff_BP + 0xe))
                    (*(undefined2 *)(unaff_BP + 10),*(undefined2 *)(unaff_BP + 0xc),iVar2,
                    // Register variable - x86 register passed by caller
                     unaff_BP + -0x96);
                     // Register variable - x86 register passed by caller
  if (iVar1 == 0) {
    *(undefined2 *)(unaff_BP + -0x16) = 1;
  }
  *(undefined2 *)(unaff_BP + -0x14) = 0x50;
  *(int *)(unaff_BP + -0x12) = *(int *)(unaff_BP + -0x12) + iVar2;
  return;
}



