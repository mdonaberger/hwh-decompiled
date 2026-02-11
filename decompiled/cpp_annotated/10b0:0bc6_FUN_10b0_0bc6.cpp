//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:0bc6_FUN_10b0_0bc6.c
// Function: 10b0:0bc6_FUN_10b0_0bc6
// Address: 10b0:0bc6
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_0bc6 at 10b0:0bc6 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_0bc6(void)

{
  char cVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_28 [24];
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined1 *puStack_c;
  
  FUN_1000_41cb();
  puStack_c = (undefined1 *)0x1000;
  uStack_e = 0xbeb;
  cVar1 = FUN_10b0_0abe();
  if (cVar1 != '\0') {
    puStack_c = local_28;
    uStack_e = 0x1000;
    uStack_10 = 0xbff;
    unaff_SS = FUN_10b0_08ab();
  }
  return unaff_SS;
  // Register variable - x86 register passed by caller
}



