//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:28db_FUN_10f0_28db.c
// Function: 10f0:28db_FUN_10f0_28db
// Address: 10f0:28db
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

/* Function: FUN_10f0_28db at 10f0:28db */

int * __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_28db(int param_1,uint param_2,int param_3)

{
  char cVar1;
  long *plVar2;
  int *piVar3;
  uint uVar4;
  undefined2 *puVar5;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar6;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int *unaff_SS;
  // Register variable - x86 register passed by caller
  char local_d;
  int *local_c;
  int iStack_a;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  plVar2 = (long *)FUN_10f0_2870();
  local_c = *(int **)CONCAT22(in_DX,plVar2);
  if (local_c == (int *)0x0) {
    if (param_3 == 0) {
      if ((param_2 & 4) == 0) {
        local_c = (int *)CONCAT22(param_1,unaff_SS);
        FUN_1050_19ba((char *)s_sprite_undefined_1150_2e2e);
        // String constant reference
      }
    }
    else {
      if ((param_2 & 2) == 0) {
        local_d = '\x01';
      }
      else {
        FUN_10c0_1473();
        FUN_10f0_1c55();
        local_d = ')';
        FUN_10c0_1473();
      }
      if (local_d == '\0') {
        local_c = (int *)0x0;
      }
      else {
        piVar3 = (int *)FUN_10f0_27cb();
        iVar6 = param_1 + -1 >> 0xf;
        uVar4 = FUN_1000_3a24();
        puVar5 = (undefined2 *)(uVar4 + *(uint *)0x884a);
        iVar6 = (iVar6 + (uint)CARRY2(uVar4,*(uint *)0x884a)) * 0x100 + *(int *)0x884c;
        puVar5[1] = in_DX;
        *puVar5 = piVar3;
        local_c = (int *)CONCAT22(in_DX,piVar3);
      }
    }
  }
  if ((((local_c != (int *)0x0) && (*local_c = param_1, (param_2 & 1) != 0)) &&
      (cVar1 = FUN_10f0_202a(), cVar1 == '\0')) && ((param_2 & 4) == 0)) {
    local_c = (int *)CONCAT22(param_1,unaff_SS);
    FUN_1050_19ba((char *)s_LoadSpritePtr_failed_1150_2e4d);
    // String constant reference
  }
  return (int *)local_c;
}



