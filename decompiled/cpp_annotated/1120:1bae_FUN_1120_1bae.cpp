//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:1bae_FUN_1120_1bae.c
// Function: 1120:1bae_FUN_1120_1bae
// Address: 1120:1bae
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

/* Function: FUN_1120_1bae at 1120:1bae */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_1bae(undefined4 param_1)

{
  undefined2 uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = GETDC(0x1000,0);
  // Get DC - Retrieves device context for window
  uVar3 = 2;
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  GETSYSTEMPALETTEENTRIES
            ((char *)s_AppEventMessage_1150_11da + 6,(int)param_1 + 4,uVar2,
            // String constant reference
             *(undefined2 *)((int)param_1 + 2),0);
  RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,uVar1);
  // Release DC - Releases device context
  // String constant reference
  return uVar3;
}



