//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:1790_FUN_10e0_1790.c
// Function: 10e0:1790_FUN_10e0_1790
// Address: 10e0:1790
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

/* Function: FUN_10e0_1790 at 10e0:1790 */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_1790(long param_1)

{
  uint uVar1;
  undefined4 *puVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 *local_8;
  
  uVar1 = FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  puVar2 = (undefined4 *)(ulong)uVar1;
  iVar3 = 1;
  do {
    if (4 < iVar3) {
      return (uint)puVar2 & 0xff00;
    }
    uVar1 = *(uint *)(iVar3 * 4 + 0x7594);
    puVar2 = (undefined4 *)(ulong)uVar1;
    _local_8 = (undefined4 *)CONCAT22(uVar1,(undefined4 *)*(undefined2 *)(iVar3 * 4 + 0x7592));
    while (_local_8 != (undefined4 *)0x0) {
      if (((undefined4 *)_local_8)[3] == param_1) {
        return (uint)CONCAT31((int3)((ulong)((undefined4 *)_local_8)[3] >> 8),1);
      }
      puVar2 = (undefined4 *)*_local_8;
      _local_8 = puVar2;
    }
    iVar3 = iVar3 + 1;
  } while( true );
}



