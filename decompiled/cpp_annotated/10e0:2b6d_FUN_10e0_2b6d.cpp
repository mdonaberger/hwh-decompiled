//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:2b6d_FUN_10e0_2b6d.c
// Function: 10e0:2b6d_FUN_10e0_2b6d
// Address: 10e0:2b6d
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_2b6d at 10e0:2b6d */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_2b6d(int param_1)

{
  char cVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long local_c;
  int local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  local_c = 0;
  _local_8 = 1;
  do {
    if (4 < _local_8) {
      return (int)local_c;
    }
    if (*(int *)(local_8 * 2 + 0x75a6) == param_1) {
      cVar1 = FUN_10e0_2692();
      if (cVar1 == '\0') {
        return local_8;
      }
      local_c = _local_8;
    }
    _local_8 = _local_8 + 1;
  } while( true );
}



