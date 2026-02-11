//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:3808_FUN_1000_3808.c
// Function: 1000:3808_FUN_1000_3808
// Address: 1000:3808
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Drag drop - Handles drag and drop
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

/* Function: FUN_1000_3808 at 1000:3808 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1000_3808(int param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  uint *puVar1;
  code *pcVar2;
  int iVar3;
  bool bVar4;
  undefined2 uVar5;
  char *pcVar6;
  
  if ((*(byte *)(param_1 * 2 + 0x45ac) & 1) == 0) {
    if ((DAT_1150_4a32 != (code *)0x0 || DAT_1150_4a34 != 0) &&
    // Data reference: segment 1150 (Data segment - Global data and strings)
       (iVar3 = FUN_1000_1eec(param_1), iVar3 != 0)) {
      (*DAT_1150_4a32)();
      // Data reference: segment 1150 (Data segment - Global data and strings)
      return param_4;
    }
    bVar4 = false;
    pcVar6 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
    pcVar2 = (code *)swi(0x21);
    uVar5 = (*pcVar2)();
    if (!bVar4) {
      puVar1 = (uint *)(param_1 * 2 + 0x45ac);
      *puVar1 = *puVar1 | 0x1000;
      return uVar5;
    }
  }
  else {
    uVar5 = 5;
  }
  uVar5 = FUN_1000_1e9a(uVar5);
  return uVar5;
}



