//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:048e_FUN_10d0_048e.c
// Function: 10d0:048e_FUN_10d0_048e
// Address: 10d0:048e
// Segment: 10d0 - Code segment - Additional application functions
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

/* Function: FUN_10d0_048e at 10d0:048e */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10d0_048e(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  char cVar1;
  undefined2 uVar2;
  undefined2 local_20;
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined2 *puStack_14;
  
  FUN_1000_41cb();
  cVar1 = FUN_10d0_094e();
  if (cVar1 != '\0') {
    puStack_14 = &local_20;
    uStack_16 = param_4;
    uStack_18 = param_3;
    uStack_1a = param_2;
    uStack_1c = param_1;
    uStack_1e = 0x10d0;
    local_20 = 0x4dc;
    cVar1 = FUN_10d0_0187();
    if (cVar1 == '\0') {
      FUN_10d0_090a();
    }
    uVar2 = FUN_10d0_0d4f();
    return uVar2;
  }
  return 0;
}



