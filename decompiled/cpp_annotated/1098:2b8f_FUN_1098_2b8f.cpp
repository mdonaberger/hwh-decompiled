//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:2b8f_FUN_1098_2b8f.c
// Function: 1098:2b8f_FUN_1098_2b8f
// Address: 1098:2b8f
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

/* Function: FUN_1098_2b8f at 1098:2b8f */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_2b8f(undefined4 param_1,undefined2 param_2,undefined2 param_3,long param_4,int *param_5)

{
  int *piVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_24 [2];
  int local_22;
  int local_20;
  int local_1c;
  undefined2 uStack_12;
  undefined2 uStack_10;
  char *pcStack_e;
  char *pcStack_c;
  undefined1 *puStack_a;
  
  FUN_1000_41cb();
  if (*(int *)((int)*(undefined4 *)0x1498 + 2) != 0) {
    puStack_a = (undefined1 *)0x1000;
    pcStack_c = (char *)s_A____0___ld_1150_2ba1 + 0x17;
    // String constant reference
    FUN_1098_292c();
    piVar1 = (int *)param_5;
    uVar3 = (undefined2)((ulong)param_5 >> 0x10);
    if (param_4 < 1) {
      *param_5 = 0;
    }
    else {
      puStack_a = (undefined1 *)param_3;
      pcStack_c = (char *)param_2;
      pcStack_e = (char *)*(undefined2 *)((int)*(undefined4 *)0x1498 + 2);
      uStack_10 = 0x1000;
      uStack_12 = 0x2bd8;
      iVar2 = FUN_1098_2b69();
      *param_5 = iVar2;
    }
    puStack_a = local_24;
    pcStack_c = (char *)0x1000;
    pcStack_e = (char *)s_stored_region_size_1150_2bfc + 1;
    // String constant reference
    GETTEXTMETRICS();
    piVar1[1] = local_22;
    piVar1[2] = local_20;
    if (*(int *)((int)param_1 + 0x12) == 0) {
      piVar1[3] = local_22 + local_1c;
      iVar2 = (int)(((long)piVar1[3] * 0x48 + (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2d) + -1
                    ) / (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2d));
    }
    else {
      iVar2 = *(int *)((int)param_1 + 0x12) -
              (int)(((long)local_20 * 0x48 + (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2d) + -1)
                   / (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2d));
    }
    piVar1[3] = iVar2;
    *param_5 = (int)(((long)*param_5 * 0x48 + (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2b) + -1
                     ) / (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2b));
    piVar1[1] = (int)(((long)piVar1[1] * 0x48 + (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2d) +
                      -1) / (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2d));
    piVar1[2] = (int)(((long)piVar1[2] * 0x48 + (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2d) +
                      -1) / (long)*(int *)((int)*(undefined4 *)0x1498 + 0x2d));
  }
  return;
}



