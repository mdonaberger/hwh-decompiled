//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:14fb_FUN_10f0_14fb.c
// Function: 10f0:14fb_FUN_10f0_14fb
// Address: 10f0:14fb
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

/* Function: FUN_10f0_14fb at 10f0:14fb */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10f0_14fb(long param_1,undefined2 param_2,undefined2 param_3,int param_4,int param_5)

{
  char cVar1;
  undefined2 **local_14;
  
  FUN_1000_41cb();
  if (param_1 == 0) {
    FUN_1050_1ac5();
  }
  else {
    FUN_10f0_2bb0();
    FUN_1000_4a6b();
    cVar1 = FUN_1038_00d0();
    if (cVar1 == '\0') {
      FUN_10f0_2be1();
      if (((long)param_5 == *(long *)((int)param_1 + 0x10)) &&
         ((long)param_4 == *(long *)((int)param_1 + 0xc))) {
        local_14 = (undefined2 **)0x1038;
        FUN_10f0_3e52();
      }
      else {
        local_14 = (undefined2 **)0x1038;
        FUN_1118_0c32();
      }
      local_14 = &local_14;
      FUN_10f0_12aa();
    }
    FUN_1038_0105();
    FUN_10f0_2d55();
  }
  return;
}



