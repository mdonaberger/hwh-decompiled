/* missing_stubs.c — auto-generated stubs for imports without HAL implementations.
 * Each returns 0 (or 1 for BOOL-like functions) with the correct purge.
 * Auto-generated from runtime_api.h minus the HAL implementations. */

#include "cpu.h"
#include "runtime_api.h"

static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void ret16(CPU *cpu, uint16_t v, int purge) { cpu->ax = v; ret(cpu, purge); }

void dos_int21(CPU *cpu) { ret16(cpu, 0, 0); }
void bios_int10(CPU *cpu) { ret16(cpu, 0, 0); }
void bios_int16(CPU *cpu) { ret16(cpu, 0, 0); }
void COMMDLG_COMMDLGEXTENDEDERROR(CPU *cpu) { ret16(cpu, 0, 0); }
void COMMDLG_GETOPENFILENAME(CPU *cpu) { ret16(cpu, 0, 4); }
void COMMDLG_GETSAVEFILENAME(CPU *cpu) { ret16(cpu, 0, 4); }
void COMMDLG_PRINTDLG(CPU *cpu) { ret16(cpu, 0, 4); }
void DDEML_DDECREATESTRINGHANDLE(CPU *cpu) { ret16(cpu, 0, 10); }
void DDEML_DDEFREESTRINGHANDLE(CPU *cpu) { ret16(cpu, 0, 8); }
void DDEML_DDEGETDATA(CPU *cpu) { ret16(cpu, 0, 16); }
void DDEML_DDEINITIALIZE(CPU *cpu) { ret16(cpu, 0, 16); }
void DDEML_DDENAMESERVICE(CPU *cpu) { ret16(cpu, 0, 14); }
void DDEML_DDEUNINITIALIZE(CPU *cpu) { ret16(cpu, 0, 4); }
void KERNEL_SETHANDLECOUNT(CPU *cpu) { ret16(cpu, 0, 2); }
void KERNEL_THROW(CPU *cpu) { ret16(cpu, 0, 6); }
void KERNEL_WRITEPRIVATEPROFILESTRING(CPU *cpu) { ret16(cpu, 0, 16); }
void KERNEL__HREAD(CPU *cpu) { ret16(cpu, 0, 10); }
void KERNEL__HWRITE(CPU *cpu) { ret16(cpu, 0, 10); }
void KERNEL__LLSEEK(CPU *cpu) { ret16(cpu, 0, 8); }
void KERNEL__LREAD(CPU *cpu) { ret16(cpu, 0, 8); }
void KERNEL__LWRITE(CPU *cpu) { ret16(cpu, 0, 8); }
void KERNEL___AHSHIFT(CPU *cpu) { ret16(cpu, 0, 0); }
void USER_CREATEWINDOWEX(CPU *cpu) { ret16(cpu, 0, 34); }
void USER_DIALOGBOX(CPU *cpu) { ret16(cpu, 0, 12); }
void USER_ENDDIALOG(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_GETMESSAGEPOS(CPU *cpu) { ret16(cpu, 0, 0); }
void USER_GETMESSAGETIME(CPU *cpu) { ret16(cpu, 0, 0); }
void USER_GETPARENT(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_GETSCROLLPOS(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_GETSCROLLRANGE(CPU *cpu) { ret16(cpu, 0, 12); }
void USER_GETSUBMENU(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_GETSYSTEMMETRICS(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_GETTICKCOUNT(CPU *cpu) { ret16(cpu, 0, 0); }
void USER_GETWINDOW(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_GETWINDOWLONG(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_GETWINDOWRECT(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_GETWINDOWTEXT(CPU *cpu) { ret16(cpu, 0, 8); }
void USER_GETWINDOWWORD(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_GLOBALADDATOM(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_GLOBALDELETEATOM(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_GLOBALGETATOMNAME(CPU *cpu) { ret16(cpu, 0, 8); }
void USER_INITAPP(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_INSERTMENU(CPU *cpu) { ret16(cpu, 0, 12); }
void USER_INTERSECTRECT(CPU *cpu) { ret16(cpu, 0, 12); }
void USER_INVERTRECT(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_ISCLIPBOARDFORMATAVAILABLE(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_ISDIALOGMESSAGE(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_ISRECTEMPTY(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_ISWINDOW(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_ISWINDOWENABLED(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_KILLTIMER(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_LOADACCELERATORS(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_LOADMENU(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_MESSAGEBEEP(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_MESSAGEBOX(CPU *cpu) { ret16(cpu, 0, 12); }
void USER_MOVEWINDOW(CPU *cpu) { ret16(cpu, 0, 12); }
void USER_OPENCLIPBOARD(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_POSTAPPMESSAGE(CPU *cpu) { ret16(cpu, 0, 10); }
void USER_POSTMESSAGE(CPU *cpu) { ret16(cpu, 0, 10); }
void USER_REALIZEPALETTE(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_REGISTERWINDOWMESSAGE(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_RELEASECAPTURE(CPU *cpu) { ret16(cpu, 0, 0); }
void USER_SCREENTOCLIENT(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_SCROLLDC(CPU *cpu) { ret16(cpu, 0, 20); }
void USER_SELECTPALETTE(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_SENDMESSAGE(CPU *cpu) { ret16(cpu, 0, 10); }
void USER_SETACTIVEWINDOW(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_SETCAPTURE(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_SETCLIPBOARDDATA(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_SETCURSOR(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_SETDLGITEMTEXT(CPU *cpu) { ret16(cpu, 0, 8); }
void USER_SETFOCUS(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_SETMENU(CPU *cpu) { ret16(cpu, 0, 4); }
void USER_SETMESSAGEQUEUE(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_SETRECT(CPU *cpu) { ret16(cpu, 0, 12); }
void USER_SETSCROLLPOS(CPU *cpu) { ret16(cpu, 0, 8); }
void USER_SETSCROLLRANGE(CPU *cpu) { ret16(cpu, 0, 10); }
void USER_SETWINDOWLONG(CPU *cpu) { ret16(cpu, 0, 8); }
void USER_SETWINDOWPLACEMENT(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_SETWINDOWPOS(CPU *cpu) { ret16(cpu, 0, 14); }
void USER_SHOWCURSOR(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_SWAPMOUSEBUTTON(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_TRANSLATEACCELERATOR(CPU *cpu) { ret16(cpu, 0, 8); }
void USER_UNREGISTERCLASS(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_UPDATEWINDOW(CPU *cpu) { ret16(cpu, 0, 2); }
void USER_VALIDATERECT(CPU *cpu) { ret16(cpu, 0, 6); }
void USER_WAITMESSAGE(CPU *cpu) { ret16(cpu, 0, 0); }
void USER_WINHELP(CPU *cpu) { ret16(cpu, 0, 12); }
void USER__WSPRINTF(CPU *cpu) { ret16(cpu, 0, 0); }
void WIN87EM___FPMATH(CPU *cpu) { ret16(cpu, 0, 0); }
