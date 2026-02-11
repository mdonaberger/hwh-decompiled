//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4473_FUN_1000_4473.c
// Function: 1000:4473_FUN_1000_4473
// Address: 1000:4473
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

/* Function: FUN_1000_4473 at 1000:4473 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4473(void)

{
  undefined4 *puVar1;
  int iVar2;
  int *piVar3;
  int *piVar4;
  int iVar5;
  int *unaff_DI;
  // Register variable - x86 register passed by caller
  int *piVar6;
  undefined2 unaff_ES;
  // Register variable - x86 register passed by caller
  int iVar7;
  
  if (unaff_DI == (int *)0x0) {
    FUN_1000_456d();
  }
  else {
    FUN_1000_41fe();
    piVar6 = unaff_DI + -2;
    puVar1 = (undefined4 *)unaff_DI[-1];
    *(int *)(puVar1 + 3) = *(int *)(puVar1 + 3) + *piVar6;
    if ((*(int *)(puVar1 + 2) + -0x10 == *(int *)(puVar1 + 3)) && (1 < (uint)unaff_DI[2])) {
      iVar7 = (int)((ulong)*puVar1 >> 0x10);
      iVar5 = (int)*puVar1;
      piVar6 = *(int **)(puVar1 + 1);
      iVar2 = *(int *)((int)puVar1 + 6);
      if (iVar7 != 0 || iVar5 != 0) {
        *(int *)(iVar5 + 4) = (int)piVar6;
        *(int *)(iVar5 + 6) = iVar2;
      }
      if (iVar2 == 0 && piVar6 == (int *)0x0) {
        *(int *)CONCAT22(unaff_ES,unaff_DI) = iVar5;
        unaff_DI[1] = iVar7;
      }
      else {
        *piVar6 = iVar5;
        piVar6[1] = iVar7;
      }
      FUN_1000_456d();
      unaff_DI[2] = unaff_DI[2] + -1;
      return;
    }
    *piVar6 = *piVar6 + 1;
    piVar3 = (int *)((int)puVar1 + 10);
    for (piVar4 = (int *)*(undefined2 *)((int)puVar1 + 10);
        (piVar4 != (int *)0x0 && (piVar4 <= piVar6)); piVar4 = (int *)piVar4[1]) {
      piVar3 = piVar4 + 1;
    }
    unaff_DI[-1] = (int)piVar4;
    *piVar3 = (int)piVar6;
  }
  return;
}



