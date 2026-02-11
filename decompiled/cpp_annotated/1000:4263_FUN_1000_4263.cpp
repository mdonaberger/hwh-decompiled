//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4263_FUN_1000_4263.c
// Function: 1000:4263_FUN_1000_4263
// Address: 1000:4263
// Segment: 1000 - Main code segment - Core application logic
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

/* Function: FUN_1000_4263 at 1000:4263 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4263(void)

{
  undefined4 *puVar1;
  int iVar2;
  int *piVar3;
  uint in_AX;
  // Register variable - x86 register passed by caller
  uint uVar4;
  int iVar5;
  uint uVar6;
  int *piVar7;
  int in_DX;
  // Register variable - x86 register passed by caller
  int iVar8;
  int *unaff_DI;
  // Register variable - x86 register passed by caller
  undefined4 *puVar9;
  int unaff_ES;
  // Register variable - x86 register passed by caller
  int iVar10;
  int iVar11;
  bool bVar12;
  int *piVar13;
  
  if (((DAT_1150_0045 & 0xdfbf) == 0) &&
  // Data reference: segment 1150 (Data segment - Global data and strings)
     (uVar4 = in_AX + 7 & 0xfffc, in_DX + (uint)(0xfff8 < in_AX) == 0)) {
    FUN_1000_41fe();
    piVar13 = (int *)CONCAT22(unaff_ES,unaff_DI);
    if (unaff_ES != 0 || unaff_DI != (int *)0x0) {
      do {
        puVar9 = (undefined4 *)*(undefined4 **)piVar13;
        iVar10 = (int)((ulong)*(undefined4 **)piVar13 >> 0x10);
        uVar6 = uVar4;
        while (iVar10 != 0 || puVar9 != (undefined4 *)0x0) {
          bVar12 = *(uint *)(puVar9 + 3) < uVar6;
          if ((!bVar12) && (uVar6 = FUN_1000_43f5(), bVar12)) {
            piVar7 = (int *)*(int *)((int)puVar9 + -2);
            if ((iVar10 == unaff_DI[1]) && (piVar7 == (int *)*piVar13)) {
              return iVar10;
            }
            iVar8 = piVar7[1];
            iVar11 = *piVar7;
            iVar5 = 0;
            if (iVar8 != 0 || iVar11 != 0) {
              iVar5 = piVar7[2];
              *(int *)(iVar11 + 6) = piVar7[3];
              *(int *)(iVar11 + 4) = iVar5;
            }
            iVar2 = piVar7[3];
            piVar3 = (int *)piVar7[2];
            piVar3[1] = iVar8;
            *piVar3 = iVar11;
            piVar7[3] = 0;
            piVar7[2] = 0;
            iVar8 = unaff_DI[1];
            iVar11 = *piVar13;
            piVar7[1] = iVar8;
            *piVar7 = iVar11;
            *(int *)(iVar11 + 6) = iVar10;
            *(int *)(iVar11 + 4) = (int)piVar7;
            unaff_DI[1] = iVar10;
            *piVar13 = (int)piVar7;
            return iVar5;
          }
          puVar1 = puVar9;
          puVar9 = (undefined4 *)(undefined4 *)*puVar1;
          iVar10 = (int)((ulong)*puVar1 >> 0x10);
        }
        if (uVar4 < 0xff1) {
          uVar6 = 0x1000;
        }
        else {
          if (0xfef0 < uVar4) break;
          uVar6 = uVar4 + 0x10f & 0xff00;
        }
        iVar10 = 0;
        piVar7 = (int *)FUN_1000_4533();
        if (iVar10 == 0 && piVar7 == (int *)0x0) {
          return 0;
        }
        iVar11 = (int)((ulong)*(undefined4 *)piVar13 >> 0x10);
        iVar8 = (int)*(undefined4 *)piVar13;
        *piVar7 = iVar8;
        piVar7[1] = iVar11;
        if (iVar11 != 0 || iVar8 != 0) {
          *(int *)(iVar8 + 4) = (int)piVar7;
          *(int *)(iVar8 + 6) = iVar10;
        }
        unaff_DI[2] = unaff_DI[2] + 1;
        *piVar13 = (int)piVar7;
        unaff_DI[1] = iVar10;
        piVar7[2] = 0;
        piVar7[3] = 0;
        *(undefined2 *)((int)piVar7 + (uVar6 - 2)) = 0;
        piVar7[4] = uVar6;
        piVar7[6] = uVar6 - 0x10;
        piVar7[5] = (int)(piVar7 + 7);
        piVar7[7] = uVar6 - 0xf;
        piVar7[8] = 0;
      } while( true );
    }
  }
  iVar10 = FUN_1000_4533();
  if (iVar10 != 0) {
    FUN_1000_456d();
  }
  return 0;
}



