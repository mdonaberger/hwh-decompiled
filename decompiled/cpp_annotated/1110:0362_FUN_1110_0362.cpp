//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:0362_FUN_1110_0362.c
// Function: 1110:0362_FUN_1110_0362
// Address: 1110:0362
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Window class registration - Registers window class with Windows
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

/* Function: FUN_1110_0362 at 1110:0362 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_0362(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = GETDC();
  // Get DC - Retrieves device context for window
  if (iVar1 == 0) {
    FUN_1110_0000((char *)s_system_resources_have_been_used_u_1150_3460);
    // String constant reference
    return 0;
  }
  iVar2 = GETDEVICECAPS((char *)s_AppEventMessage_1150_11da + 6,0xc);
  // String constant reference
  iVar3 = GETDEVICECAPS((char *)s_AppEventMessage_1150_11da + 6,0xe);
  // String constant reference
  RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,iVar1);
  // Release DC - Releases device context
  // String constant reference
  if (iVar2 != 8) {
    FUN_1110_0000(0x8a4c);
    return 0;
  }
  if (iVar3 != 1) {
    FUN_1110_0000(0x8a4c);
    return 0;
  }
  return 1;
}



