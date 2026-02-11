//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:0a15_FUN_1080_0a15.c
// Function: 1080:0a15_FUN_1080_0a15
// Address: 1080:0a15
// Segment: 1080 - Code segment - Additional application functions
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

/* Function: FUN_1080_0a15 at 1080:0a15 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_0a15(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  char cVar1;
  undefined1 *puVar2;
  int unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined1 local_10a [242];
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined2 uStack_12;
  undefined2 uStack_10;
  undefined1 *puStack_e;
  
  uVar3 = 0x1000;
  FUN_1000_41cb();
  puVar2 = (undefined1 *)0x0;
  while( true ) {
    uStack_10 = param_3;
    uStack_12 = param_2;
    uStack_14 = param_1;
    uStack_18 = 0xa62;
    uStack_16 = uVar3;
    puStack_e = puVar2;
    cVar1 = FUN_1080_097f();
    if (cVar1 == '\0') break;
    FUN_10e0_0cc1();
    puStack_e = local_10a;
    uStack_10 = 0x10e0;
    uVar3 = 0x10a0;
    uStack_12 = 0xa41;
    unaff_DI = FUN_10a0_1609();
    if (unaff_DI != -1) break;
    puVar2 = puVar2 + 1;
  }
  FUN_10e0_0cc1();
  return unaff_DI;
  // Register variable - x86 register passed by caller
}



