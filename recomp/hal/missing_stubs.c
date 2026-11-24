/* missing_stubs.c — auto-generated stubs for imports without HAL implementations.
 * Each returns 0 (or 1 for BOOL-like functions) with the correct purge.
 * Auto-generated from runtime_api.h minus the HAL implementations. */

#include "cpu.h"
#include "runtime_api.h"

#include <time.h>

static uint16_t a16(CPU *cpu, int off) {
    return mem_read16(cpu, cpu->ss, (uint16_t)(cpu->sp + 4 + off));
}
static void ret(CPU *cpu, int purge) { cpu->sp += 4 + purge; }
static void ret16(CPU *cpu, uint16_t v, int purge) { cpu->ax = v; ret(cpu, purge); }

/* int 21h — bare INT-instruction call: the lifted site pushes no retaddr and
 * passes no stack args, so this must NOT touch cpu->sp (the stock host's
 * dos_int21 emulates in registers only). The +4-per-call here drained the
 * guest stack upward through UNMAIN16's C0 (two calls in its init chain)
 * and corrupted the discard-walk bounds. law: pcrecomp runtime/win16/host/
 * win16_impl.c:2370 (0x4C exit, 0x30 version, 0x2A/0x2C date-time). */
void dos_int21(CPU *cpu) {
    switch (cpu->ah) {
    case 0x4C:                              /* terminate process */
        fprintf(stderr, "[INT21/4C] program exit, code=%u\n", cpu->al);
        dump_fn_ring(40);                   /* what ran just before the exit */
        fflush(stderr);
        exit(cpu->al);
    case 0x30:                              /* DOS version -> 5.00 */
        cpu->al = 5; cpu->ah = 0;
        cpu->flags &= ~FLAG_CF;
        break;
    case 0x2A: {                            /* get date — the real date (the
             engine dates the pet from it in the save file) */
        time_t t = time(NULL);
        struct tm *st = localtime(&t);
        cpu->cx = (uint16_t)(st->tm_year + 1900);
        cpu->dh = (uint8_t)(st->tm_mon + 1);
        cpu->dl = (uint8_t)st->tm_mday;
        cpu->al = (uint8_t)st->tm_wday;
        cpu->flags &= ~FLAG_CF;
        break;
    }
    case 0x2C: {                            /* get time */
        time_t t = time(NULL);
        struct tm *st = localtime(&t);
        cpu->ch = (uint8_t)st->tm_hour;
        cpu->cl = (uint8_t)st->tm_min;
        cpu->dh = (uint8_t)st->tm_sec;
        cpu->dl = 0;
        cpu->flags &= ~FLAG_CF;
        break;
    }
    default:                                /* unhandled: registers untouched */
        break;
    }
}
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
/* InitApp(hInstance): create the app message queue. Return nonzero on success.
 * Do NOT write ds:[0xB8]: HH16's C0 treats a nonzero instance-data word at
 * [0xB8] as an init failure (seg061_0027 shows the "Message" box and exits
 * 255); the je([0xB8]==0) branch is the success path into WinMain.
 * law: pcrecomp runtime/win16/host/win16_impl.c:1987. */
void USER_INITAPP(CPU *cpu) { cpu->ax = 1; ret(cpu, 2); }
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
/* SetMessageQueue(cMsgQSize): create/resize the task message queue; returns
 * the queue handle. 0 = failure -> the engine exits "Unable to allocate
 * message queue!". law: pcrecomp runtime/win16/host/win16_impl.c:2032. */
void dump_walk_table(CPU *cpu);   /* cpu_platform.c: bring-up */
void USER_SETMESSAGEQUEUE(CPU *cpu) { dump_walk_table(cpu); ret16(cpu, 1, 2); }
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
