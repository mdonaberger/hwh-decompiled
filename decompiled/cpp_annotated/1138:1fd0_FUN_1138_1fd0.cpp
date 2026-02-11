//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:1fd0_FUN_1138_1fd0.c
// Function: 1138:1fd0_FUN_1138_1fd0
// Address: 1138:1fd0
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Resource management - Manages runtime resources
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

/* Function: FUN_1138_1fd0 at 1138:1fd0 */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1138_1fd0(undefined4 param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  undefined2 *puVar3;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 extraout_DX;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  if (*(char *)(iVar4 + 0x38) != '\0') {
    if ((*(byte *)(iVar4 + 0x16) & 2) != 0) {
      puVar3 = (undefined2 *)FUN_1138_3cb6();
      uVar1 = puVar3[1];
      uVar2 = *puVar3;
      uVar7 = (undefined2)((ulong)*(undefined4 *)(iVar4 + 4) >> 0x10);
      iVar5 = (int)*(undefined4 *)(iVar4 + 4);
      FUN_1138_1f7e(iVar4 + 0x3a,uVar6,iVar4,uVar6,*(undefined2 *)(iVar5 + 0x1e),
                    *(undefined2 *)(iVar5 + 0x20),*(undefined2 *)(iVar5 + 0x22));
      uVar7 = extraout_DX;
      puVar3 = (undefined2 *)FUN_1138_3cb6();
      puVar3[1] = uVar1;
      *puVar3 = uVar2;
    }
    *(undefined1 *)(iVar4 + 0x38) = 0;
  }
  if (*(char *)(iVar4 + 0x39) != '\0') {
    if (((*(byte *)(*(int *)(iVar4 + 0x32) + 2) & 2) != 0) &&
       ((*(byte *)(*(int *)(iVar4 + 0x32) + 8) & 2) != 0)) {
      FUN_1138_1f7e(*(undefined2 *)(iVar4 + 0x36));
    }
    *(undefined1 *)(iVar4 + 0x39) = 0;
  }
  return;
}



