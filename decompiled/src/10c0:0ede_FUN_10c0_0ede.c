/* Function: FUN_10c0_0ede at 10c0:0ede */

char * __cdecl16far FUN_10c0_0ede(char *param_1,char *param_2)

{
  char *pcVar1;
  int iVar2;
  int unaff_BP;
  char *local_a;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  local_a = param_2;
  for (iVar2 = 0; pcVar1 = param_1, iVar2 < 0xff; iVar2 = iVar2 + 1) {
    param_1 = (char *)CONCAT22(param_1._2_2_,(char *)param_1 + 1);
    if (*pcVar1 == '\0') break;
    local_a = (char *)CONCAT22(local_a._2_2_,(char *)local_a + 1);
    *local_a = *pcVar1;
  }
  *param_2 = (char)iVar2;
  return (char *)param_2;
}


