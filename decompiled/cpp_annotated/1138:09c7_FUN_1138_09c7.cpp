//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1138:09c7_FUN_1138_09c7.c
// Function: 1138:09c7_FUN_1138_09c7
// Address: 1138:09c7
// Segment: 1138 - Runtime segment - Windows runtime and utility functions
//
// Description:
//   Exception handler - Handles runtime exceptions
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

/* Function: FUN_1138_09c7 at 1138:09c7 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1138_09c7(int *param_1,int *param_2)

{
  char cVar1;
  char cVar2;
  undefined4 local_a;
  undefined4 local_6;
  
  if ((param_1._2_2_ != param_2._2_2_) || ((int *)param_1 != (int *)param_2)) {
    if ((((int *)param_1)[1] != ((int *)param_2)[1]) ||
       ((*param_1 != *param_2 || (((((int *)param_1)[1] | ((int *)param_2)[1]) & 0x80U) != 0)))) {
      return 0;
    }
    local_6 = (char *)CONCAT22(param_1._2_2_,(char *)((int)(int *)param_1 + ((int *)param_1)[2]));
    local_a = (char *)CONCAT22(param_2._2_2_,(char *)((int)(int *)param_2 + ((int *)param_2)[2]));
    do {
      cVar1 = *local_6;
      local_6 = (char *)CONCAT22(local_6._2_2_,(char *)local_6 + 1);
      cVar2 = *local_a;
      local_a = (char *)CONCAT22(local_a._2_2_,(char *)local_a + 1);
      if (cVar1 != cVar2) {
        return 0;
      }
    } while (cVar1 != '\0');
  }
  return 1;
}



