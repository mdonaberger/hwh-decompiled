//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:00e1_FUN_1098_00e1.c
// Function: 1098:00e1_FUN_1098_00e1
// Address: 1098:00e1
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

/* Function: FUN_1098_00e1 at 1098:00e1 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_00e1(long param_1)

{
  long lVar1;
  long lVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  lVar1 = *(long *)((int)param_1 + 0x23);
  lVar2 = *(long *)((int)param_1 + 0x27);
  if ((lVar1 == param_1) || (lVar2 == param_1)) {
    *(undefined4 *)0x149c = 0;
  }
  else {
    if (*(long *)0x149c == param_1) {
      *(long *)0x149c = lVar1;
    }
    *(long *)((int)lVar2 + 0x23) = lVar1;
    *(long *)((int)lVar1 + 0x27) = lVar2;
  }
  return;
}



