//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:0814_FUN_10e0_0814.c
// Function: 10e0:0814_FUN_10e0_0814
// Address: 10e0:0814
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

/* Function: FUN_10e0_0814 at 10e0:0814 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_0814(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(int *)0x2024 != 0) {
    WAVEOUTRESET(0x1000,*(undefined2 *)0x2024);
    for (iVar1 = 0; iVar1 < 6; iVar1 = iVar1 + 1) {
      if (*(char *)(iVar1 + 0x7724) == 'P') {
        WAVEOUTUNPREPAREHEADER
                  ((char *)s_AppEventMessage_1150_11da + 6,0x20,iVar1 * 0x20 + 0x7664,unaff_SS);
                  // String constant reference
                  // Register variable - x86 register passed by caller
        *(undefined1 *)(iVar1 + 0x7724) = 0x44;
      }
    }
    WAVEOUTCLOSE((char *)s_AppEventMessage_1150_11da + 6,*(undefined2 *)0x2024);
    // String constant reference
  }
  *(undefined2 *)0x203a = 0;
  *(undefined2 *)0x2024 = 0;
  *(undefined2 *)0x758e = 0;
  *(undefined2 *)0x2028 = 0;
  return;
}



