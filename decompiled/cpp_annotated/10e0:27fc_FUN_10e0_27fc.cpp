//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:27fc_FUN_10e0_27fc.c
// Function: 10e0:27fc_FUN_10e0_27fc
// Address: 10e0:27fc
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

/* Function: FUN_10e0_27fc at 10e0:27fc */

char * __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_27fc(void)

{
  undefined2 uVar1;
  uint uVar2;
  long lVar3;
  long in_EDX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10e0_2781();
  uVar4 = 0x10002824;
  uVar1 = TIMEGETTIME();
  if (*(long *)0x8836 == 0) {
    *(undefined4 *)0x8836 = CONCAT22((int)in_EDX,uVar1);
  }
  uVar2 = FUN_10e0_27cb(uVar4);
  lVar3 = ((ulong)uVar2 | in_EDX << 0x10) + *(long *)0x8836;
  if (*(long *)0x8842 != lVar3) {
    *(long *)0x8846 = lVar3 + -0x11e02842;
  }
  *(long *)0x8842 = lVar3;
  return (char *)s_No_spot_list_1150_296e + *(int *)0x8846;
  // String constant reference
}



