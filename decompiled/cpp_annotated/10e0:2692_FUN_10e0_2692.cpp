//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:2692_FUN_10e0_2692.c
// Function: 10e0:2692_FUN_10e0_2692
// Address: 10e0:2692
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

/* Function: FUN_10e0_2692 at 10e0:2692 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_2692(int param_1)

{
  uint uVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = *(uint *)(param_1 * 4 + 0x7594);
  puVar2 = (undefined4 *)(ulong)uVar1;
  _local_8 = (undefined4 *)CONCAT22(uVar1,(undefined4 *)*(undefined2 *)(param_1 * 4 + 0x7592));
  while (((_local_8 != (undefined4 *)0x0 &&
          (uVar4 = (undefined2)((ulong)_local_8 >> 0x10), puVar3 = (undefined4 *)_local_8,
          puVar2 = (undefined4 *)puVar3[5], (long)puVar3[8] <= (long)puVar2)) && (puVar3[2] != 0)))
  {
    *(byte *)(puVar3 + 0xe) = *(byte *)(puVar3 + 0xe) | 0x10;
    puVar2 = (undefined4 *)*_local_8;
    _local_8 = puVar2;
  }
  if (_local_8 != (undefined4 *)0x0) {
    return (int)CONCAT31((int3)((ulong)puVar2 >> 8),1);
  }
  return (int)((ulong)puVar2 >> 8) << 8;
}



