//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:16c4_FUN_1110_16c4.c
// Function: 1110:16c4_FUN_1110_16c4
// Address: 1110:16c4
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1110_16c4 at 1110:16c4 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_16c4(undefined2 *param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined2 *puVar3;
  undefined2 uVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  int local_8;
  
  local_8 = 0x16d6;
  FUN_1000_41cb();
  uVar4 = (undefined2)((ulong)param_1 >> 0x10);
  puVar3 = (undefined2 *)param_1;
  local_8 = puVar3[1];
  uVar1 = *param_1;
  if (*(long *)0x1498 != 0) {
    local_8 = *(int *)0x149a;
    iVar2 = FUN_1098_0c3f(*(undefined2 *)0x1498);
    if (iVar2 != 0) {
      local_8 = iVar2;
      SCREENTOCLIENT(0x1098,&local_8,unaff_SS);
      // Register variable - x86 register passed by caller
    }
  }
  puVar3[1] = local_8;
  *param_1 = uVar1;
  FUN_1098_1192(*(undefined2 *)0x1498,*(undefined2 *)0x149a,puVar3,uVar4);
  return;
}



