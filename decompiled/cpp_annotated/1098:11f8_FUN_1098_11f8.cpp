//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:11f8_FUN_1098_11f8.c
// Function: 1098:11f8_FUN_1098_11f8
// Address: 1098:11f8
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

/* Function: FUN_1098_11f8 at 1098:11f8 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_11f8(undefined2 param_1,char *param_2,int *param_3)

{
  int *piVar1;
  int unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char *local_8;
  
  local_8 = (char *)s_Failure_with_no_catch_block_acti_1150_11fa + 0x10;
  // String constant reference
  FUN_1000_41cb();
  local_8 = param_2;
  local_8 = (char *)FUN_1098_0c79(param_1);
  GETVIEWPORTORGEX(0x1000,&local_8,unaff_SS);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_3 >> 0x10);
  piVar1 = (int *)param_3 + 1;
  *piVar1 = (int)(local_8 + *piVar1);
  *param_3 = *param_3 + unaff_SI;
  GETWINDOWORGEX((char *)s_AppEventMessage_1150_11da + 6,&local_8,unaff_SS);
  // String constant reference
  // Register variable - x86 register passed by caller
  piVar1 = (int *)param_3 + 1;
  *piVar1 = *piVar1 - (int)local_8;
  *param_3 = *param_3 - unaff_SI;
  return;
}



