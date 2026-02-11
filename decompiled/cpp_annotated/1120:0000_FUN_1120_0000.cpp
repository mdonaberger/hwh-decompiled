//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:0000_FUN_1120_0000.c
// Function: 1120:0000_FUN_1120_0000
// Address: 1120:0000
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

/* Function: FUN_1120_0000 at 1120:0000 */

bool __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_0000(void)

{
  undefined4 *puVar1;
  int iVar2;
  undefined2 uVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 uVar4;
  undefined4 *puVar5;
  undefined2 uVar6;
  
                    /* Segment:    37
                       Offset:     00065e00
                       Length:     1fcc
                       Min Alloc:  1fcc
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar6 = 2;
  uVar3 = GLOBALALLOC(0x1000,0xfff8,0);
  uVar4 = GLOBALLOCK((char *)s_AppEventMessage_1150_11da + 6,uVar3,uVar6);
  // String constant reference
  *(undefined2 *)0x3bf2 = (int)((ulong)uVar4 >> 0x10);
  *(undefined2 *)0x3bf0 = (int)uVar4;
  iVar2 = *(int *)0x3bf0;
  *(undefined2 *)0x8db2 = *(undefined2 *)0x3bf2;
  *(int *)0x8db0 = iVar2 + -8;
  *(undefined4 *)0x8db4 = *(undefined4 *)0x3bf0;
  if (*(long *)0x3bf0 != 0) {
    puVar1 = (undefined4 *)*(undefined4 *)0x3bf0;
    for (puVar5 = (undefined4 *)puVar1; puVar5 < (undefined4 *)*(undefined2 *)0x8db0;
        puVar5 = puVar5 + 2) {
      *(undefined4 *)CONCAT22((int)((ulong)puVar1 >> 0x10),puVar5) = 0xffffffff;
    }
  }
  *(undefined2 *)0x8dae = unaff_SS;
  *(undefined2 *)0x8dac = 0x8da0;
  *(undefined2 *)0x8daa = unaff_SS;
  *(undefined2 *)0x8da8 = 0x8da0;
  return *(long *)0x3bf0 != 0;
}



