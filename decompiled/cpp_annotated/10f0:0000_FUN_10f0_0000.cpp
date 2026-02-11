//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:0000_FUN_10f0_0000.c
// Function: 10f0:0000_FUN_10f0_0000
// Address: 10f0:0000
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

/* Function: FUN_10f0_0000 at 10f0:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_0000(void)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_CS;
  // Register variable - x86 register passed by caller
  int unaff_SS;
  // Register variable - x86 register passed by caller
  int local_c;
  int local_a;
  int *local_8;
  
  _local_8 = CONCAT22(unaff_CS,0x12);
                    /* Segment:    31
                       Offset:     00053800
                       Length:     6b82
                       Min Alloc:  6b82
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb();
  _local_8 = 0x1e45c;
  local_a = 0x1000;
  local_c = 0x1d;
  uVar1 = FUN_10a8_060b();
  *(undefined2 *)0x884c = in_DX;
  *(undefined2 *)0x884a = uVar1;
  *(int *)0x8894 = unaff_SS;
  *(undefined2 *)0x8892 = 0x884e;
  *(int *)0x8898 = unaff_SS;
  *(undefined2 *)0x8896 = 0x884e;
  local_8 = &local_c;
  local_a = *(int *)0x62d4;
  local_c = *(int *)0x62d2;
  FUN_1098_0e39();
  _local_8 = (long)(((unaff_SS - local_a) * 8 + 0x1f) / 0x20 << 2) * (long)((int)local_8 - local_c);
  local_a = 0x1098;
  local_c = 0x81;
  FUN_10f0_09c8();
  return;
}



