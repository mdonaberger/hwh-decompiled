//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:05ae_FUN_10f0_05ae.c
// Function: 10f0:05ae_FUN_10f0_05ae
// Address: 10f0:05ae
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_05ae at 10f0:05ae */

/* WARNING: Removing unreachable block (ram,0x10f00742) */
/* WARNING: Removing unreachable block (ram,0x10f00751) */
/* WARNING: Removing unreachable block (ram,0x10f00756) */
/* WARNING: Removing unreachable block (ram,0x10f00651) */
/* WARNING: Removing unreachable block (ram,0x10f00657) */
/* WARNING: Removing unreachable block (ram,0x10f0071a) */
/* WARNING: Removing unreachable block (ram,0x10f00729) */
/* WARNING: Removing unreachable block (ram,0x10f0072e) */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_05ae(long param_1)

{
  int iVar1;
  bool bVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char *local_e;
  char *local_a;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if (*(long *)(iVar1 + 0x44) != 0) {
    _local_a = (char *)*(long *)(iVar1 + 0x44);
    _local_e = (char *)*(long *)(iVar1 + 0x48);
    if ((_local_a != (char *)0x0) && (_local_e != (char *)0x0)) {
      if ((param_1 == *(long *)0x8896) && (param_1 == *(long *)0x8892)) {
        bVar2 = true;
      }
      else {
        bVar2 = false;
      }
      if (bVar2 != (_local_e == _local_a)) {
        _local_a = (char *)CONCAT22(unaff_SS,(char *)s_FreeSpriteCache_1150_2c42);
        // String constant reference
        _local_e = (char *)CONCAT22(unaff_SS,(char *)s_empty_image_buf_logic_error_1150_2c26);
        // String constant reference
        FUN_1050_19ba();
      }
      if (_local_e == _local_a) {
        _local_a = (char *)CONCAT22(0x67d,local_a);
        FUN_10f0_0589();
      }
      else {
        if (*(long *)(iVar1 + 0x4c) == *(long *)0x2b48) {
          _local_a = (char *)CONCAT22(unaff_SS,(char *)s_FreeSpriteCache_1150_2c74);
          // String constant reference
          _local_e = (char *)CONCAT22(unaff_SS,(char *)s_image_buf_free_oldest_logic_erro_1150_2c52)
          // String constant reference
          ;
          FUN_1050_19ba();
        }
        if (((*(long *)(iVar1 + 0x10) * 8 + 0x1f) / 0x20) * 4 * *(long *)(iVar1 + 0xc) +
            *(long *)(iVar1 + 0x4c) == *(long *)0x2b4c) {
          _local_a = (char *)CONCAT22(unaff_SS,(char *)s_FreeSpriteCache_1150_2ca6);
          // String constant reference
          _local_e = (char *)CONCAT22(unaff_SS,(char *)s_image_buf_free_newest_logic_erro_1150_2c84)
          // String constant reference
          ;
          FUN_1050_19ba();
        }
      }
      *(char **)((char *)_local_e + 0x44) = _local_a;
      *(char **)((char *)_local_a + 0x48) = _local_e;
      *(undefined4 *)(iVar1 + 0x48) = 0;
      *(undefined4 *)(iVar1 + 0x44) = 0;
      *(undefined4 *)(iVar1 + 0x4c) = 0xffffffff;
    }
  }
  return;
}



