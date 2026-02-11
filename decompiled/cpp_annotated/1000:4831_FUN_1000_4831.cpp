//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4831_FUN_1000_4831.c
// Function: 1000:4831_FUN_1000_4831
// Address: 1000:4831
// Segment: 1000 - Main code segment - Core application logic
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

/* Function: FUN_1000_4831 at 1000:4831 */

/* WARNING: Unable to track spacebase fully for stack */

undefined2 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4831(void)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 *in_AX;
  // Register variable - x86 register passed by caller
  uint in_CX;
  // Register variable - x86 register passed by caller
  uint uVar4;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 *puVar5;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 in_stack_00000000;
  undefined2 in_stack_00000002;
  undefined2 auStack_4 [2];
  
  iVar3 = -in_CX;
  *(undefined2 *)(&stack0x0002 + iVar3) = in_stack_00000002;
  *(undefined2 *)(&stack0x0000 + iVar3) = in_stack_00000000;
  *(undefined2 *)((int)auStack_4 + iVar3 + 2) = unaff_DI;
  *(undefined2 *)((int)auStack_4 + iVar3) = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  puVar5 = (undefined2 *)(&stack0x0004 + iVar3);
  for (uVar4 = in_CX >> 1; uVar4 != 0; uVar4 = uVar4 - 1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = in_AX;
    in_AX = in_AX + 1;
    *puVar2 = *puVar1;
  }
  for (uVar4 = (uint)((in_CX & 1) != 0); uVar4 != 0; uVar4 = uVar4 - 1) {
    puVar2 = puVar5;
    puVar5 = (undefined2 *)((int)puVar5 + 1);
    puVar1 = in_AX;
    in_AX = (undefined2 *)((int)in_AX + 1);
    *(undefined1 *)puVar2 = *(undefined1 *)puVar1;
  }
  return in_AX;
  // Register variable - x86 register passed by caller
}



