//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1020:217f_FUN_1020_217f.c
// Function: 1020:217f_FUN_1020_217f
// Address: 1020:217f
// Segment: 1020 - Code segment - Additional application functions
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

/* Function: FUN_1020_217f at 1020:217f */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1020_217f(void)

{
  char *pcVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 local_c;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  pcVar1 = (char *)s_SetIdle_1_1150_0fd7 + 0xb;
  // String constant reference
  pcVar1[0] = '\0';
  pcVar1[1] = '\0';
  pcVar1[2] = '\0';
  pcVar1[3] = '\0';
  if (*(long *)0x5648 != 0) {
    local_c = *(undefined4 *)0x5648;
    do {
      uVar2 = (undefined2)local_c;
      local_c = 0x100021bf;
      FUN_1020_201e(uVar2);
    } while (*(long *)0x5648 != 0x100021bf);
  }
  *(undefined4 *)0x5648 = 0;
  return;
}



