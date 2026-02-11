//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:0cff_FUN_1000_0cff.c
// Function: 1000:0cff_FUN_1000_0cff
// Address: 1000:0cff
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Character animation - Animates characters in game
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

/* Function: FUN_1000_0cff at 1000:0cff */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1000_0cff(void)

{
  uint uVar1;
  undefined2 in_CX;
  // Register variable - x86 register passed by caller
  int iVar2;
  longdouble in_ST0;
  // Register variable - x86 register passed by caller
  longdouble lVar3;
  longdouble lVar4;
  
  iVar2 = CONCAT11((char)((uint)in_CX >> 8),1);
  lVar4 = in_ST0;
  lVar3 = (longdouble)1.4426950408889634;
  if (iVar2 != 0) {
    lVar4 = (longdouble)1.4426950408889634;
    lVar3 = in_ST0;
  }
  if (in_ST0 != (longdouble)0) {
    if (iVar2 != 0) {
      lVar4 = lVar4 * lVar3;
    }
    lVar4 = ABS(lVar4);
    if ((longdouble)DAT_1000_0b03 < lVar4) {
    // Data reference: segment 1000 (Main code segment - Core application logic)
      lVar3 = (longdouble)fscale(lVar4,(longdouble)1);
      uVar1 = (uint)ROUND(ROUND(lVar3));
      lVar3 = (longdouble)fscale(ROUND(lVar3),-(longdouble)1);
      lVar4 = (longdouble)f2xm1(lVar4 - lVar3);
      lVar4 = (longdouble)1 + lVar4;
      if ((uVar1 & 1) != 0) {
        lVar4 = _DAT_1000_0b07 * lVar4;
        // Data reference: segment 1000 (Main code segment - Core application logic)
      }
      fscale(lVar4,(longdouble)(uVar1 >> 1));
    }
    else {
      f2xm1(lVar4);
    }
  }
  return;
}



