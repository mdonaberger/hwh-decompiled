//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:05cf_FUN_1098_05cf.c
// Function: 1098:05cf_FUN_1098_05cf
// Address: 1098:05cf
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_05cf at 1098:05cf */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_05cf(long param_1)

{
  int iVar1;
  undefined2 uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 != 0) {
    iVar1 = GETACTIVEWINDOW(0x1000);
    // Get active window - Retrieves handle to active window
    if ((iVar1 != 0) &&
       (uVar3 = (undefined2)((ulong)param_1 >> 0x10), iVar1 = (int)param_1,
       *(int *)(iVar1 + 10) != 0)) {
      UNREALIZEOBJECT((char *)s_AppEventMessage_1150_11da + 6,*(undefined2 *)(iVar1 + 10));
      // String constant reference
      uVar4 = *(undefined2 *)(iVar1 + 2);
      uVar2 = SELECTPALETTE((char *)s_AppEventMessage_1150_11da + 6,0,*(undefined2 *)(iVar1 + 10));
      // Select palette - Selects logical palette into DC
      // String constant reference
      if (*(int *)(iVar1 + 0x18) == 0) {
        *(undefined2 *)(iVar1 + 0x18) = uVar2;
      }
      REALIZEPALETTE((char *)s_AppEventMessage_1150_11da + 6,*(undefined2 *)(iVar1 + 2),uVar4);
      // Realize palette - Maps logical palette to system palette
      // String constant reference
    }
  }
  return;
}



