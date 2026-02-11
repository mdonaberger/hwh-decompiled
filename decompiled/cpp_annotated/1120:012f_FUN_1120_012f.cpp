//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:012f_FUN_1120_012f.c
// Function: 1120:012f_FUN_1120_012f
// Address: 1120:012f
// Segment: 1120 - Code segment - Additional system functions
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1120_012f at 1120:012f */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_012f(void)

{
  undefined2 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int unaff_SS;
  // Register variable - x86 register passed by caller
  long *plVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(long *)0x3bf0 != 0) {
    for (plVar2 = (long *)*(undefined4 *)0x3bf0; (long *)plVar2 < (long *)*(undefined2 *)0x8db0;
        plVar2 = (long *)CONCAT22((int)((ulong)plVar2 >> 0x10),(long *)plVar2 + 2)) {
      if ((*plVar2 != -1) && (*plVar2 != 0)) {
        plVar2 = (long *)CONCAT22(*(undefined2 *)((int)(long *)plVar2 + 2),*(long **)plVar2);
        FUN_1120_0833();
      }
    }
    uVar1 = GLOBALHANDLE(0x1000,(int)((ulong)*(undefined4 *)0x3bf0 >> 0x10));
    GLOBALUNLOCK((char *)s_AppEventMessage_1150_11da + 6,uVar1);
    // String constant reference
    uVar1 = GLOBALHANDLE((char *)s_AppEventMessage_1150_11da + 6,
    // String constant reference
                         (int)((ulong)*(undefined4 *)0x3bf0 >> 0x10));
    GLOBALFREE((char *)s_AppEventMessage_1150_11da + 6,uVar1);
    // String constant reference
    *(undefined4 *)0x3bf0 = 0;
  }
  while ((*(int *)0x8daa != unaff_SS || (*(int *)0x8da8 != -0x7260))) {
    FUN_1120_0833(*(int *)0x8da8 + 0x10,*(undefined2 *)0x8daa);
  }
  return;
}



