//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1018:1429_FUN_1018_1429.c
// Function: 1018:1429_FUN_1018_1429
// Address: 1018:1429
// Segment: 1018 - Unknown segment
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

/* Function: FUN_1018_1429 at 1018:1429 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1018_1429(undefined4 param_1,undefined2 **param_2)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 **ppuVar3;
  undefined2 **ppuVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 **local_e;
  undefined2 uStack_a;
  undefined2 local_8;
  undefined2 uVar5;
  
  FUN_1000_41cb();
  uVar5 = 0;
  ppuVar3 = (undefined2 **)0x1000;
  do {
    local_8 = 0;
    local_e = param_2;
    uVar1 = FUN_1018_11f7(5,0,0,param_1);
    uVar2 = in_DX;
    ppuVar4 = ppuVar3;
    uStack_a = in_DX;
    if (CONCAT22(in_DX,uVar1) != 0) {
      local_e = &local_e;
      FUN_1018_13a3();
      uStack_a = (undefined2)((ulong)param_1 >> 0x10);
      ppuVar4 = (undefined2 **)0x10c0;
      local_e = ppuVar3;
      FUN_10c0_134c();
      local_8 = uStack_a;
      local_e = &local_e;
      uVar2 = in_DX;
      FUN_1018_1406();
      uVar1 = unaff_SS;
      uStack_a = (int)param_1;
      uVar5 = in_DX;
    }
  } while ((CONCAT22(uStack_a,uVar1) != 0) &&
          (in_DX = uVar2, ppuVar3 = ppuVar4, CONCAT22(uVar5,local_8) == 0));
  return local_8;
}



