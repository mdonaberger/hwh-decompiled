//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:00a9_FUN_10d0_00a9.c
// Function: 10d0:00a9_FUN_10d0_00a9
// Address: 10d0:00a9
// Segment: 10d0 - Code segment - Additional application functions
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

/* Function: FUN_10d0_00a9 at 10d0:00a9 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10d0_00a9(int *param_1,int *param_2,int *param_3,int *param_4,undefined2 param_5,
             undefined4 param_6)

{
  char cVar1;
  int iVar2;
  int *piVar3;
  byte bVar4;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  bool bVar6;
  int local_c;
  int *local_a;
  char cVar7;
  
  piVar3 = param_3;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  bVar4 = 0;
  cVar7 = '\0';
  do {
    uVar5 = (undefined2)((ulong)param_1 >> 0x10);
    iVar2 = *param_1;
    local_c = *param_2;
    if (iVar2 == local_c) {
      if (iVar2 == 0x7fff) {
        if (param_4 <= (int *)param_3) {
          return 0;
        }
        *param_3 = 0x7fff;
        local_a = (int *)piVar3;
        return (int)(CONCAT22(-(uint)((int *)param_3 + 1 < local_a),
                              (int)((int *)param_3 + 1) - (int)local_a) / 2);
      }
      bVar4 = bVar4 ^ 3;
      param_1 = (int *)CONCAT22(uVar5,(int *)param_1 + 1);
      local_c = iVar2;
LAB_10d0_011b:
      param_2 = (int *)CONCAT22((int)((ulong)param_2 >> 0x10),(int *)param_2 + 1);
    }
    else {
      if (local_c <= iVar2) {
        bVar4 = bVar4 ^ 2;
        goto LAB_10d0_011b;
      }
      bVar4 = bVar4 ^ 1;
      param_1 = (int *)CONCAT22(uVar5,(int *)param_1 + 1);
      local_c = iVar2;
    }
    cVar1 = *(char *)((int)param_6 + (uint)bVar4);
    bVar6 = cVar1 != cVar7;
    cVar7 = cVar1;
    if (bVar6) {
      if (param_4 <= (int *)param_3) {
        return 0;
      }
      *param_3 = local_c;
      param_3 = (int *)CONCAT22(param_3._2_2_,(int *)param_3 + 1);
    }
  } while( true );
}



