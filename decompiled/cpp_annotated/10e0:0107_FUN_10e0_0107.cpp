//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:0107_FUN_10e0_0107.c
// Function: 10e0:0107_FUN_10e0_0107
// Address: 10e0:0107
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

/* Function: FUN_10e0_0107 at 10e0:0107 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_0107(void)

{
  char cVar1;
  uint uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  uint uVar3;
  uint uVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  uint uVar5;
  int iVar6;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  for (iVar6 = 0; iVar6 < 0x800; iVar6 = iVar6 + 1) {
    uVar5 = *(uint *)(iVar6 * 2 + 0x7834);
    if (uVar5 != 0) {
      uVar3 = 0;
      for (uVar4 = 1; uVar4 != 0; uVar4 = uVar4 * 2) {
        if ((uVar5 & uVar4) != 0) {
          uVar2 = iVar6 << 4 | uVar3;
          cVar1 = FUN_10e0_17f4(uVar2);
          if (cVar1 == '\0') {
            FUN_10e0_0053(uVar2);
          }
        }
        uVar3 = uVar3 + 1;
      }
      *(undefined2 *)(iVar6 * 2 + 0x7834) = 0;
    }
  }
  return;
}



