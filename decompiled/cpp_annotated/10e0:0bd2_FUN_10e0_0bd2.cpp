//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:0bd2_FUN_10e0_0bd2.c
// Function: 10e0:0bd2_FUN_10e0_0bd2
// Address: 10e0:0bd2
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

/* Function: FUN_10e0_0bd2 at 10e0:0bd2 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_0bd2(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SI;
  // Register variable - x86 register passed by caller
  int iVar1;
  undefined2 unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = CONCAT22(unaff_SI,unaff_DI);
  if (*(char *)0x2044 == '\0') {
    *(undefined1 *)0x2044 = 1;
    TIMEGETTIME();
    FUN_10e0_0a76(uVar2);
    if (*(int *)0x2022 == 0) {
      *(undefined4 *)0x2040 = 0x11e00c0c;
      FUN_10e0_0bb5();
      if (*(int *)0x2046 == 0) {
        for (iVar1 = 0; iVar1 < 0x1e; iVar1 = iVar1 + 1) {
          if (CONCAT22(*(undefined2 *)(iVar1 * 8 + 0x7746),*(undefined2 *)(iVar1 * 8 + 0x7744)) != 0
             ) {
            *(undefined2 *)(iVar1 * 8 + 0x7746) = 0;
            *(undefined2 *)(iVar1 * 8 + 0x7744) = 0;
            *(undefined2 *)(iVar1 * 8 + 0x7748) = 0;
            *(undefined2 *)0x2046 = 1;
            FUN_1038_0035();
            *(undefined2 *)0x2046 = 0;
          }
        }
      }
      else {
        FUN_1050_19ba((char *)s_inCallBack_1150_2280);
        // String constant reference
      }
    }
    *(undefined1 *)0x2044 = 0;
  }
  return;
}



