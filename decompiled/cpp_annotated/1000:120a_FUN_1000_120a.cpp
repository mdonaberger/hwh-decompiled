//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:120a_FUN_1000_120a.c
// Function: 1000:120a_FUN_1000_120a
// Address: 1000:120a
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Memory copy - Copies data between buffers (memmove/memcpy variant)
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

/* Function: FUN_1000_120a at 1000:120a */

undefined2 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_120a(undefined2 *param_1,undefined2 *param_2,uint param_3)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  uint uVar3;
  undefined2 *puVar4;
  undefined2 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  puVar4 = (undefined2 *)param_2;
  puVar5 = (undefined2 *)param_1;
  for (uVar3 = param_3 >> 1; uVar3 != 0; uVar3 = uVar3 - 1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar2 = *puVar1;
  }
  if ((param_3 & 1) != 0) {
    *(undefined1 *)puVar5 = *(undefined1 *)puVar4;
  }
  return (undefined2 *)param_1;
}



