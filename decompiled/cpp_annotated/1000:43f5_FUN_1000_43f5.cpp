//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:43f5_FUN_1000_43f5.c
// Function: 1000:43f5_FUN_1000_43f5
// Address: 1000:43f5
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

/* Function: FUN_1000_43f5 at 1000:43f5 */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1000_43f5(void)

{
  uint in_AX;
  // Register variable - x86 register passed by caller
  int iVar1;
  int *piVar2;
  int *piVar3;
  uint uVar4;
  uint unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_ES;
  // Register variable - x86 register passed by caller
  
  piVar3 = (int *)*(undefined2 *)(unaff_DI + 10);
  piVar2 = (int *)(unaff_DI + 10);
  do {
    while( true ) {
      iVar1 = *piVar3;
      uVar4 = iVar1 - 1;
      if (in_AX <= uVar4) {
        *(int *)(unaff_DI + 0xc) = *(int *)(unaff_DI + 0xc) - in_AX;
        iVar1 = (*piVar3 + -1) - in_AX;
        if (iVar1 != 0) {
          *(uint *)((int)piVar3 + iVar1) = in_AX;
          ((uint *)((int)piVar3 + iVar1))[1] = unaff_DI;
          *piVar3 = iVar1 + 1;
          return;
        }
        *piVar3 = *piVar3 + -1;
        iVar1 = piVar3[1];
        piVar3[1] = unaff_DI;
        *piVar2 = iVar1;
        return;
      }
      uVar4 = *(uint *)((int)piVar3 + uVar4);
      if ((uVar4 & 1) == 0) break;
      *piVar3 = *piVar3 + (uVar4 - 1);
      piVar3[1] = *(int *)((int)piVar3 + iVar1 + 1);
    }
    piVar2 = piVar3 + 1;
    piVar3 = (int *)piVar3[1];
  } while (piVar3 != (int *)0x0);
  return;
}



