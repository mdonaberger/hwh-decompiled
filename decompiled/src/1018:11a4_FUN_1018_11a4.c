/* Function: FUN_1018_11a4 at 1018:11a4 */

uint __cdecl16far FUN_1018_11a4(long param_1,long param_2)

{
  uint uVar1;
  int unaff_BP;
  undefined1 uVar2;
  
  uVar1 = FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  uVar2 = (undefined1)(uVar1 >> 8);
  if ((param_1 == 0) && (param_2 == 0)) {
LAB_1018_11eb:
    return CONCAT11(uVar2,1);
  }
  if ((param_1 != 0) && (param_2 != 0)) {
    uVar1 = FUN_1000_153a((undefined2)param_1,param_1._2_2_,(undefined2)param_2,param_2._2_2_);
    uVar2 = 0;
    if (uVar1 == 0) goto LAB_1018_11eb;
  }
  return uVar1 & 0xff00;
}


