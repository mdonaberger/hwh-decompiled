//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:498b_FUN_1000_498b.c
// Function: 1000:498b_FUN_1000_498b
// Address: 1000:498b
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

/* Function: FUN_1000_498b at 1000:498b */

void FUN_1000_498b(undefined2 param_1,int param_2,int param_3)

{
  undefined2 *puVar1;
  int iVar2;
  char *unaff_CS;
  // Register variable - x86 register passed by caller
  char *unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_4fb4();
  if (param_3 == 0) {
    if (unaff_SS != (char *)s_AnimateIdle_____a_>things__1150_114b + 5) {
      unaff_CS = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      iVar2 = GETMODULEUSAGE();
      if ((1 < iVar2) || (DAT_1150_4c3e != 0)) goto code_r0x100049e0;
      // Data reference: segment 1150 (Data segment - Global data and strings)
    }
    DAT_1150_4c3e = 1;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    while (DAT_1150_4c30 != 0) {
    // Data reference: segment 1150 (Data segment - Global data and strings)
      DAT_1150_4c30 = DAT_1150_4c30 + -1;
      // Data reference: segment 1150 (Data segment - Global data and strings)
      puVar1 = (undefined2 *)(DAT_1150_4c30 * 4 + -0x71c6);
      // Data reference: segment 1150 (Data segment - Global data and strings)
      (*(code *)*puVar1)(unaff_CS);
      // Register variable - x86 register passed by caller
    }
    FUN_1000_00f2();
    (*DAT_1150_4c32)(unaff_CS);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    // Register variable - x86 register passed by caller
  }
code_r0x100049e0:
  FUN_1000_0105();
  FUN_1000_0104();
  if (param_2 == 0) {
    if (param_3 == 0) {
      (*DAT_1150_4c36)(unaff_CS);
      // Data reference: segment 1150 (Data segment - Global data and strings)
      // Register variable - x86 register passed by caller
      (*DAT_1150_4c3a)(unaff_CS);
      // Data reference: segment 1150 (Data segment - Global data and strings)
      // Register variable - x86 register passed by caller
    }
    FUN_1000_0106(unaff_CS,param_1);
    // Register variable - x86 register passed by caller
  }
  return;
}



