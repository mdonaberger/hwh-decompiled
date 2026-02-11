//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c0:05af_FUN_10c0_05af.c
// Function: 10c0:05af_FUN_10c0_05af
// Address: 10c0:05af
// Segment: 10c0 - Code segment - Additional application functions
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

/* Function: FUN_10c0_05af at 10c0:05af */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10c0_05af(char *param_1)

{
  char *pcVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar1 = (char *)param_1;
  if ((pcVar1[0x10c] != '\0') && (*param_1 != '\0')) {
    (**(code **)(pcVar1 + 0x10d))
              (0x1000,*(undefined2 *)(pcVar1 + 0x111),*(undefined2 *)(pcVar1 + 0x113),
               *(undefined4 *)(pcVar1 + 0x115),0x21,pcVar1,uVar2,pcVar1 + 0x100,uVar2);
  }
  return;
}



