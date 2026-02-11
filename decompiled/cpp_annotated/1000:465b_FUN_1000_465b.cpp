//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:465b_FUN_1000_465b.c
// Function: 1000:465b_FUN_1000_465b
// Address: 1000:465b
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

/* Function: FUN_1000_465b at 1000:465b */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_465b(void)

{
  undefined2 uVar1;
  int unaff_DI;
  // Register variable - x86 register passed by caller
  int unaff_ES;
  // Register variable - x86 register passed by caller
  long lVar2;
  uint in_stack_0000000c;
  
  lVar2 = FUN_1000_3a42();
  uVar1 = DAT_1150_0045;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  if (lVar2 == 0) {
    unaff_DI = 0;
  }
  else {
    DAT_1150_0045 = in_stack_0000000c | 0x40;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    FUN_1000_4263();
    if ((((int)((ulong)lVar2 >> 0x10) == 0) && ((int)lVar2 != -1)) &&
       (unaff_DI != 0 || unaff_ES != 0)) {
      FUN_1000_1258();
    }
  }
  DAT_1150_0045 = uVar1;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  return unaff_DI;
  // Register variable - x86 register passed by caller
}



