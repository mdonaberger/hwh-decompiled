//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a0:052e_FUN_10a0_052e.c
// Function: 10a0:052e_FUN_10a0_052e
// Address: 10a0:052e
// Segment: 10a0 - Code segment - Additional application functions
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

/* Function: FUN_10a0_052e at 10a0:052e */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a0_052e(void)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)*(undefined4 *)0x62d6 >> 0x10);
  iVar1 = (int)*(undefined4 *)0x62d6;
  FUN_1128_1551(*(undefined2 *)(iVar1 + 0x10),*(undefined2 *)(iVar1 + 0x12),
                (char *)s_MenuBar_1150_1557);
                // String constant reference
  return;
}



