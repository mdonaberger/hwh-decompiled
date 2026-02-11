//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1078:0000_FUN_1078_0000.c
// Function: 1078:0000_FUN_1078_0000
// Address: 1078:0000
// Segment: 1078 - Unknown segment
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

/* Function: FUN_1078_0000 at 1078:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1078_0000(void)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
                    /* Segment:    16
                       Offset:     00032200
                       Length:     1cda
                       Min Alloc:  1cda
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_10a8_060b(8);
  *(undefined2 *)0x615e = in_DX;
  *(undefined2 *)0x615c = uVar1;
  uVar1 = FUN_10a8_060b(0x5c4);
  *(undefined2 *)0x6162 = in_DX;
  *(undefined2 *)0x6160 = uVar1;
  if (*(long *)0x6160 != 0) {
    FUN_1078_036d(*(undefined2 *)0x6160,*(undefined2 *)0x6162);
  }
  if (*(long *)0x615c != 0) {
    *(undefined4 *)*(undefined4 *)0x615c = *(undefined4 *)0x6160;
    uVar1 = FUN_10f8_1555();
    uVar3 = (undefined2)((ulong)*(undefined4 *)0x615c >> 0x10);
    iVar2 = (int)*(undefined4 *)0x615c;
    *(undefined2 *)(iVar2 + 6) = in_DX;
    *(undefined2 *)(iVar2 + 4) = uVar1;
  }
  return;
}



