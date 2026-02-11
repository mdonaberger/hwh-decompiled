//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:0987_FUN_1128_0987.c
// Function: 1128:0987_FUN_1128_0987
// Address: 1128:0987
// Segment: 1128 - Code segment - Additional system functions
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

/* Function: FUN_1128_0987 at 1128:0987 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_0987(undefined2 *param_1,undefined2 param_2,undefined2 param_3)

{
  undefined2 *puVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char *pcVar3;
  
  pcVar3 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  puVar1 = (undefined2 *)param_1;
  CREATEWINDOW(0x1000,param_2,param_3,*(undefined2 *)0x3c1c,0,0,puVar1[3],puVar1[2],puVar1[1],
  // Create window - Creates a new window
               *param_1,*(undefined4 *)(puVar1 + 4),(char *)s_Untitled_1150_3c32,unaff_SS,
               // String constant reference
               // Register variable - x86 register passed by caller
               (char *)s_Mac_Window_1150_3c1e,unaff_SS,pcVar3);
               // String constant reference
               // Register variable - x86 register passed by caller
  return;
}



