/* Function: FUN_1110_0362 at 1110:0362 */

undefined2 __cdecl16far FUN_1110_0362(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int unaff_BP;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  iVar1 = GETDC();
  if (iVar1 == 0) {
    FUN_1110_0000((char *)s_system_resources_have_been_used_u_1150_3460);
    return 0;
  }
  iVar2 = GETDEVICECAPS((char *)s_AppEventMessage_1150_11da + 6,0xc);
  iVar3 = GETDEVICECAPS((char *)s_AppEventMessage_1150_11da + 6,0xe);
  RELEASEDC((char *)s_AppEventMessage_1150_11da + 6,iVar1);
  if (iVar2 != 8) {
    FUN_1110_0000(0x8a4c);
    return 0;
  }
  if (iVar3 != 1) {
    FUN_1110_0000(0x8a4c);
    return 0;
  }
  return 1;
}


