//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:04fb_FUN_1098_04fb.c
// Function: 1098:04fb_FUN_1098_04fb
// Address: 1098:04fb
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

/* Function: FUN_1098_04fb at 1098:04fb */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_04fb(undefined2 *param_1)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 *)param_1;
  puVar2[1] = 0;
  *param_1 = 0;
  uVar1 = GETSYSTEMMETRICS(0x1000,0);
  // Get system metrics - Retrieves system configuration values
  puVar2[3] = uVar1;
  uVar1 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,1);
  // Get system metrics - Retrieves system configuration values
  // String constant reference
  puVar2[2] = uVar1;
  return;
}



