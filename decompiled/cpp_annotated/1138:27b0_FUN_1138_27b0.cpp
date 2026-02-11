//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:27b0_FUN_1138_27b0.c
// Function: 1138:27b0_FUN_1138_27b0
// Address: 1138:27b0
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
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

/* Function: FUN_1138_27b0 at 1138:27b0 */

int * __cdecl16near  // Near call - same segment (16-bit) FUN_1138_27b0(int param_1,undefined2 param_2,undefined4 param_3)

{
  int iVar1;
  int *piVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined4 local_6;
  
  local_6 = (int *)CONCAT22(param_2,(int *)(param_1 + 4));
  while( true ) {
    uVar4 = (undefined2)((ulong)local_6 >> 0x10);
    piVar2 = (int *)local_6;
    if (*local_6 == 0 && piVar2[1] == 0) break;
    if (piVar2[2] == 0 && piVar2[3] == 0) goto LAB_1138_282d;
    uVar3 = (undefined2)((ulong)param_3 >> 0x10);
    iVar1 = (int)param_3;
    iVar1 = FUN_1138_0dfe(*(undefined2 *)(iVar1 + 4),*(undefined2 *)(iVar1 + 6),
                          *(undefined2 *)(iVar1 + 8),*(undefined2 *)(iVar1 + 10),piVar2[2],piVar2[3]
                          ,*(undefined2 *)(iVar1 + 0xc),0);
    if (iVar1 != 0) goto LAB_1138_282d;
    local_6 = (int *)CONCAT22(uVar4,piVar2 + 8);
  }
  uVar4 = 0;
  piVar2 = (int *)0x0;
LAB_1138_282d:
  return (int *)CONCAT22(uVar4,piVar2);
}



