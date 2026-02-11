//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:397d_FUN_1000_397d.c
// Function: 1000:397d_FUN_1000_397d
// Address: 1000:397d
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Paint - Handles window painting/redraw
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

/* Function: FUN_1000_397d at 1000:397d */

/* WARNING: Removing unreachable block (ram,0x10003a1c) */
/* WARNING: Removing unreachable block (ram,0x100039b5) */
/* WARNING: Removing unreachable block (ram,0x100039b9) */
/* WARNING: Removing unreachable block (ram,0x100039c3) */
/* WARNING: Removing unreachable block (ram,0x100039c7) */
/* WARNING: Removing unreachable block (ram,0x100039fb) */
/* WARNING: Removing unreachable block (ram,0x10003a07) */

undefined4 __stdcall16far FUN_1000_397d(int param_1,uint param_2,uint param_3,uint param_4)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  bool bVar4;
  bool bVar5;
  
  if ((param_4 == 0) && ((param_2 == 0 || (param_3 == 0)))) {
    param_1 = (int)(CONCAT22(param_2,param_1) / (ulong)param_3);
    param_2 = 0;
  }
  else {
    iVar1 = 0x20;
    uVar3 = 0;
    uVar2 = 0;
    do {
      bVar4 = param_1 < 0;
      param_1 = param_1 * 2;
      bVar5 = (int)param_2 < 0;
      param_2 = param_2 << 1 | (uint)bVar4;
      bVar4 = (int)uVar2 < 0;
      uVar2 = uVar2 << 1 | (uint)bVar5;
      uVar3 = uVar3 << 1 | (uint)bVar4;
      if ((param_4 <= uVar3) && ((param_4 < uVar3 || (param_3 <= uVar2)))) {
        bVar4 = uVar2 < param_3;
        uVar2 = uVar2 - param_3;
        uVar3 = (uVar3 - param_4) - (uint)bVar4;
        param_1 = param_1 + 1;
      }
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  return CONCAT22(param_2,param_1);
}



