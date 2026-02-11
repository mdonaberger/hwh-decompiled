//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1108:2124_FUN_1108_2124.c
// Function: 1108:2124_FUN_1108_2124
// Address: 1108:2124
// Segment: 1108 - Unknown segment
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

/* Function: FUN_1108_2124 at 1108:2124 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1108_2124(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  uVar3 = *(undefined2 *)*(undefined4 *)(iVar1 + 8);
  SHOWWINDOW(0x1000,0);
  // Show window - Sets window visibility state
  DESTROYWINDOW((char *)s_AppEventMessage_1150_11da + 6,
  // Destroy window - Destroys window and removes from screen
  // String constant reference
                *(undefined2 *)((int)*(undefined4 *)(iVar1 + 8) + 2),uVar3);
  *(undefined2 *)((int)*(undefined4 *)(iVar1 + 8) + 2) = 0;
  FUN_1080_05e7(iVar1,uVar2);
  DESTROYWINDOW(0x1080,*(undefined2 *)*(undefined4 *)(iVar1 + 8));
  // Destroy window - Destroys window and removes from screen
  *(undefined2 *)0x3306 = 0;
  *(undefined2 *)*(undefined4 *)(iVar1 + 8) = 0;
  if (*(int *)((char *)s_blt_db_window_class_1150_330a + 0x14) != 0) {
  // String constant reference
    DELETEOBJECT((char *)s_AppEventMessage_1150_11da + 6,
    // String constant reference
                 *(undefined2 *)((char *)s_blt_db_window_class_1150_330a + 0x14));
                 // String constant reference
  }
  ((char *)s_blt_db_window_class_1150_330a + 0x14)[0] = '\0';
  // String constant reference
  ((char *)s_blt_db_window_class_1150_330a + 0x14)[1] = '\0';
  // String constant reference
  return;
}



