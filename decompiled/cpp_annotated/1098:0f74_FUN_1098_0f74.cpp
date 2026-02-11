//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:0f74_FUN_1098_0f74.c
// Function: 1098:0f74_FUN_1098_0f74
// Address: 1098:0f74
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

/* Function: FUN_1098_0f74 at 1098:0f74 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_0f74(long param_1)

{
  undefined2 uVar1;
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  char *pcVar4;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  pcVar4 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 != *(long *)0x1498) {
    if ((*(long *)0x1498 != 0) && (*(char *)((int)*(undefined4 *)0x1498 + 0x1e) != '\0')) {
      pcVar4 = (char *)s_AppEventMessage_1150_11da + 6;
      // String constant reference
      RELEASEDC(0x1000,*(undefined2 *)((int)*(undefined4 *)0x1498 + 2));
      // Release DC - Releases device context
      *(undefined2 *)((int)*(undefined4 *)0x1498 + 2) = 0;
      *(undefined1 *)((int)*(undefined4 *)0x1498 + 0x1e) = 0;
    }
    if (((param_1 != 0) &&
        (uVar3 = (undefined2)((ulong)param_1 >> 0x10), iVar2 = (int)param_1,
        *(int *)(iVar2 + 0x14) != 0)) && (*(int *)(iVar2 + 2) == 0)) {
      uVar1 = GETDC(pcVar4,*(undefined2 *)(iVar2 + 0x14));
      // Get DC - Retrieves device context for window
      *(undefined2 *)(iVar2 + 2) = uVar1;
      if (*(int *)(iVar2 + 2) != 0) {
        *(undefined1 *)(iVar2 + 0x1e) = 1;
      }
    }
    *(long *)0x1498 = param_1;
  }
  return;
}



