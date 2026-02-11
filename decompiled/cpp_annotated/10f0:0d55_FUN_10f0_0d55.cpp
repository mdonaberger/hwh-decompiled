//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:0d55_FUN_10f0_0d55.c
// Function: 10f0:0d55_FUN_10f0_0d55
// Address: 10f0:0d55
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

/* Function: FUN_10f0_0d55 at 10f0:0d55 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_0d55(int *param_1,undefined2 param_2)

{
  int iVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  int *piVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  piVar2 = (int *)param_1;
  if (*(long *)(piVar2 + 4) == 0) {
    if (*param_1 < 30000) {
      FUN_1050_19ba((char *)s_ImageToRegion_called_on_Windows_f_1150_2ce5);
      // String constant reference
    }
    iVar1 = FUN_10d0_103d(param_2);
    piVar2[5] = in_DX;
    piVar2[4] = iVar1;
  }
  return;
}



