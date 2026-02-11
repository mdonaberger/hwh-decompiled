//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c8:0000_FUN_10c8_0000.c
// Function: 10c8:0000_FUN_10c8_0000
// Address: 10c8:0000
// Segment: 10c8 - Unknown segment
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

/* Function: FUN_10c8_0000 at 10c8:0000 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10c8_0000(undefined1 *param_1,long param_2)

{
  undefined1 uVar1;
  undefined1 *puVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  long local_e;
  undefined1 *local_8;
  int iVar3;
  
                    /* Segment:    26
                       Offset:     0004ae00
                       Length:     1bac
                       Min Alloc:  1bac
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  _local_8 = param_1;
  local_e = param_2;
  while (puVar2 = _local_8, local_e != 0) {
    uVar1 = *_local_8;
    iVar3 = (int)((ulong)_local_8 >> 0x10);
    *puVar2 = local_8[1];
    local_8[1] = uVar1;
    _local_8 = (undefined1 *)
               CONCAT22(iVar3 + (uint)((undefined1 *)0xfffd < local_8) * 0x100,local_8 + 2);
    local_e = local_e + -1;
  }
  return;
}



