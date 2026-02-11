/* Function: FUN_1000_12cc at 1000:12cc */

char * __cdecl16far FUN_1000_12cc(char *param_1,int param_2,char *param_3,undefined2 param_4)

{
  char *pcVar1;
  undefined4 local_6;
  
  if (param_1 != (char *)0x0 || param_2 != 0) {
    DAT_1150_8e04 = (char *)CONCAT22(param_2,param_1);
  }
  while (pcVar1 = (char *)DAT_1150_8e04, *DAT_1150_8e04 != '\0') {
    local_6 = (char *)CONCAT22(param_4,param_3);
    while ((*local_6 != '\0' && (*local_6 != *DAT_1150_8e04))) {
      local_6 = (char *)CONCAT22(local_6._2_2_,(char *)local_6 + 1);
    }
    if (*local_6 == '\0') break;
    DAT_1150_8e04 = (char *)CONCAT22(DAT_1150_8e04._2_2_,(char *)DAT_1150_8e04 + 1);
  }
  if (*DAT_1150_8e04 == '\0') {
    pcVar1 = (char *)0x0;
  }
  else {
    while (*DAT_1150_8e04 != '\0') {
      local_6 = (char *)CONCAT22(param_4,param_3);
      while (*local_6 != '\0') {
        if (*local_6 == *DAT_1150_8e04) {
          *DAT_1150_8e04 = '\0';
          DAT_1150_8e04 = (char *)CONCAT22(DAT_1150_8e04._2_2_,(char *)DAT_1150_8e04 + 1);
          return pcVar1;
        }
        local_6 = (char *)CONCAT22(local_6._2_2_,(char *)local_6 + 1);
      }
      DAT_1150_8e04 = (char *)CONCAT22(DAT_1150_8e04._2_2_,(char *)DAT_1150_8e04 + 1);
    }
  }
  return pcVar1;
}


