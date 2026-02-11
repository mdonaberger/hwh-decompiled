//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1088:07d9_FUN_1088_07d9.c
// Function: 1088:07d9_FUN_1088_07d9
// Address: 1088:07d9
// Segment: 1088 - Unknown segment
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

/* Function: FUN_1088_07d9 at 1088:07d9 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1088_07d9(undefined4 param_1,int param_2,uint param_3)

{
  undefined2 uVar1;
  undefined2 *puVar2;
  int iVar3;
  int iVar4;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar5;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 *puVar6;
  int iVar7;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar5 = (int)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  iVar4 = iVar3 + param_2 * 4;
  uVar1 = *(undefined2 *)(iVar4 + 0x12);
  puVar2 = (undefined2 *)*(undefined2 *)(iVar4 + 0x10);
  puVar6 = (undefined2 *)0x0;
  if ((undefined2 *)CONCAT22(uVar1,puVar2) != (undefined2 *)0x0) {
    puVar6 = (undefined2 *)CONCAT22(uVar1,puVar2);
    FUN_1120_0fd1();
  }
  if ((param_3 == 0x18) && (param_2 == 0)) {
    puVar2 = (undefined2 *)(iVar3 + 0x36);
    FUN_1098_1eca(*(undefined2 *)0x6312,*(undefined2 *)0x6314,puVar2,iVar5,puVar2,iVar5,puVar2);
    puVar6 = (undefined2 *)CONCAT22(iVar5,puVar2);
    FUN_1020_0c15();
  }
  else {
    puVar2 = (undefined2 *)(iVar3 + param_2 * 8 + 0x2e);
    iVar4 = iVar5;
    iVar7 = iVar5;
    if (*(long *)(iVar3 + 0x46) != 0) {
      if ((param_3 & 1) != 0) {
        puVar6 = (undefined2 *)*(undefined4 *)(iVar3 + 0x46);
        iVar4 = iVar3 + *(int *)(iVar3 + 0xe) * 8 + 0x2e;
        FUN_1098_1fdc(*(undefined2 *)0x6312,*(undefined2 *)0x6314,iVar4,iVar5);
      }
      if ((param_3 & 2) != 0) {
        puVar6 = (undefined2 *)*(undefined4 *)(iVar3 + 0x46);
        FUN_1098_202b();
        *(undefined4 *)(iVar3 + 0x46) = 0;
      }
    }
    if (((puVar6 != (undefined2 *)0x0) && (*(char *)(iVar3 + 0xd) != '\0')) && ((param_3 & 8) != 0))
    {
      if ((param_3 & 4) != 0) {
        if (*(long *)(iVar3 + 0x46) != 0) {
          FUN_1050_1ac5((char *)s_GButtonOpForState_saving_bits_an_1150_13d6);
          // String constant reference
        }
        uVar1 = FUN_1098_1fa3(*(undefined2 *)0x6312,*(undefined2 *)0x6314,puVar2);
        *(int *)(iVar3 + 0x48) = iVar4;
        *(undefined2 *)(iVar3 + 0x46) = uVar1;
        *(int *)(iVar3 + 0xe) = param_2;
      }
      puVar6 = (undefined2 *)CONCAT22(iVar7,puVar2);
      FUN_1098_2302(*(undefined2 *)(iVar3 + param_2 * 2 + 0x28),1,*puVar6,puVar2[1]);
    }
  }
  if (puVar6 != (undefined2 *)0x0) {
    FUN_1120_0fe6((undefined2 *)puVar6);
  }
  return;
}



