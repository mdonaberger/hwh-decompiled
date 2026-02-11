//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:68e6_FUN_10f0_68e6.c
// Function: 10f0:68e6_FUN_10f0_68e6
// Address: 10f0:68e6
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_68e6 at 10f0:68e6 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_68e6(void)

{
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_12 [2];
  undefined2 uStack_10;
  undefined2 uStack_e;
  undefined1 *puStack_c;
  
  FUN_1000_41cb();
  puStack_c = &stack0xfff6;
  uStack_e = 0x1000;
  uStack_10 = 0x690a;
  FUN_1090_0000();
  puStack_c = (undefined1 *)*(undefined2 *)0x62d2;
  uStack_e = 0x1090;
  uStack_10 = 0x691f;
  FUN_1098_0e39();
  puStack_c = local_12;
  uStack_e = 0x1098;
  uStack_10 = 0x6930;
  FUN_1098_1a01();
  puStack_c = (undefined1 *)0x693d;
  FUN_1090_003a();
  puStack_c = (undefined1 *)0x6948;
  FUN_1020_0c15();
  return;
}



