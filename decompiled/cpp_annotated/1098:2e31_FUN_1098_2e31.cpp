//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:2e31_FUN_1098_2e31.c
// Function: 1098:2e31_FUN_1098_2e31
// Address: 1098:2e31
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

/* Function: FUN_1098_2e31 at 1098:2e31 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_2e31(void)

{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = FUN_1120_1f11(0x100);
  if (iVar1 != 0) {
    iVar2 = GETDC((char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 8,0);
    // Get DC - Retrieves device context for window
    // String constant reference
    if (iVar2 != 0) {
      iVar4 = iVar2;
      uVar3 = SELECTPALETTE((char *)s_AppEventMessage_1150_11da + 6,0,iVar1);
      // Select palette - Selects logical palette into DC
      // String constant reference
      REALIZEPALETTE((char *)s_AppEventMessage_1150_11da + 6,iVar2,iVar4);
      // Realize palette - Maps logical palette to system palette
      // String constant reference
      iVar4 = iVar2;
      SELECTPALETTE((char *)s_AppEventMessage_1150_11da + 6,0,uVar3);
      // Select palette - Selects logical palette into DC
      // String constant reference
      REALIZEPALETTE((char *)s_AppEventMessage_1150_11da + 6,iVar2,iVar4);
      // Realize palette - Maps logical palette to system palette
      // String constant reference
      DELETEOBJECT((char *)s_AppEventMessage_1150_11da + 6,iVar1);
      // String constant reference
      RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,iVar2);
      // Release DC - Releases device context
      // String constant reference
    }
  }
  return;
}



