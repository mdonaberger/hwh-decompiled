//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:05e4_FUN_10b0_05e4.c
// Function: 10b0:05e4_FUN_10b0_05e4
// Address: 10b0:05e4
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_05e4 at 10b0:05e4 */

undefined2 **** __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_05e4(undefined2 *****param_1,undefined2 param_2)

{
  char cVar1;
  undefined2 *****pppppuVar2;
  undefined2 uVar3;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 unaff_CS;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 ****local_8;
  
  _local_8 = (undefined2 *****)CONCAT22(unaff_CS,0x5f6);
  FUN_1000_41cb();
  _local_8 = (undefined2 *****)0x9e;
  pppppuVar2 = (undefined2 *****)FUN_10a8_054e();
  _local_8 = (undefined2 *****)CONCAT22(in_DX,pppppuVar2);
  cVar1 = '\0';
  if (_local_8 != (undefined2 *****)0x0) {
    _local_8 = (undefined2 *****)CONCAT22(param_2,param_1);
    FUN_1000_156c(param_1,param_2);
    _local_8 = (undefined2 *****)CONCAT22(param_2,param_1);
    cVar1 = '\x10';
    uVar3 = FUN_10b0_0321();
    uVar4 = (undefined2)((ulong)_local_8 >> 0x10);
    *(undefined2 *)((int)_local_8 + 0x20) = uVar3;
    if (*(int *)((int)_local_8 + 0x20) != 0) {
      _local_8 = (undefined2 *****)
                 CONCAT22(*(undefined2 *)0x615e,(undefined2 *****)*(undefined2 *)0x615c);
      cVar1 = FUN_10b0_0529((undefined2 *****)*(undefined2 *)0x615c);
    }
  }
  if (cVar1 == '\0') {
    _local_8 = (undefined2 *****)CONCAT22(unaff_SS,&local_8);
    FUN_10b0_06cc();
  }
  return local_8;
}



