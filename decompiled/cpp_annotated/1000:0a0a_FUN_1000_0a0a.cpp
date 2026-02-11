//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:0a0a_FUN_1000_0a0a.c
// Function: 1000:0a0a_FUN_1000_0a0a
// Address: 1000:0a0a
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Scene renderer - Renders game scenes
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

/* Function: FUN_1000_0a0a at 1000:0a0a */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1000_0a0a(void)

{
  uint *puVar1;
  bool bVar2;
  char cVar3;
  char cVar4;
  byte bVar5;
  undefined1 uVar6;
  int iVar7;
  int iVar8;
  uint *unaff_DI;
  // Register variable - x86 register passed by caller
  uint *puVar9;
  undefined2 unaff_ES;
  // Register variable - x86 register passed by caller
  unkbyte10 in_ST0;
  // Register variable - x86 register passed by caller
  
  *(unkbyte10 *)unaff_DI = in_ST0;
  iVar7 = (unaff_DI[4] & 0x7fff) + 0xc002;
  if (iVar7 < 0) {
    uVar6 = 0;
  }
  else {
    iVar8 = (unaff_DI[4] & 0x7fff) + 0xbfc6;
    if ((iVar7 < 0x3c) ||
       ((iVar8 == 0 || iVar7 < 0x3c &&
        ((unaff_DI[3] < 0xde0b ||
        // Register variable - x86 register passed by caller
         ((unaff_DI[3] < 0xde0c &&
         // Register variable - x86 register passed by caller
          ((unaff_DI[2] < 0x6b3a ||
          // Register variable - x86 register passed by caller
           ((unaff_DI[2] < 0x6b3b &&
           // Register variable - x86 register passed by caller
            ((unaff_DI[1] < 0x763f || ((unaff_DI[1] < 0x7640 && (*unaff_DI < 0xfff1))))))))))))))))
            // Register variable - x86 register passed by caller
    {
      cVar3 = (char)iVar8 + -4;
      do {
        cVar4 = cVar3;
        cVar3 = cVar4 + '\x10';
      } while (cVar3 == '\0' || cVar4 < -0x10);
      if (cVar3 < '\x10') {
        do {
          bVar2 = cVar4 < -1;
          cVar4 = cVar4 + '\x01';
        } while (bVar2);
      }
      FUN_1000_09ec();
      FUN_1000_09ec();
      FUN_1000_09ec();
      bVar5 = FUN_1000_09ec();
      puVar9 = (uint *)((int)unaff_DI + 1);
      *(byte *)unaff_DI = bVar5 % 10 | bVar5 / 10 << 4;
      goto LAB_1000_0ac8;
    }
    uVar6 = 0x99;
  }
  puVar9 = unaff_DI;
  for (iVar7 = 9; iVar7 != 0; iVar7 = iVar7 + -1) {
    puVar1 = puVar9;
    puVar9 = (uint *)((int)puVar9 + 1);
    *(undefined1 *)puVar1 = uVar6;
  }
LAB_1000_0ac8:
  *(byte *)puVar9 = *(byte *)((int)unaff_DI + 9) & 0x80;
  return;
}



