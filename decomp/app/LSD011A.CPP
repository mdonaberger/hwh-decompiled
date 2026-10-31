/*
 * LSD011A.CPP — HH16.EXE seg 28 (gid 0x10d8), the list-record family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-3 draft — the indexed field setter @ 10d8:011a (P3 census row
 * ?Fn011a).
 *
 * LEDGER app-window2 2026-10-20: switch render promoted (65.79→87.50%
 * in the -WD cell; see the ListSetField comment below).
 *
 *   span   [0x011a,0x015a) 64 B
 *   bytes  /tmp/hh16_10d8.bin (capstone CS_ARCH_X86 CS_MODE_16, base
 *          0x10d80000)
 *   census src2/target/p3-census-2026-10-20.md §10d8 row 0x011a
 *
 *   0x012b: mov ax, word [bp+0xa]          arg2 = the selector
 *   0x012e: cmp ax, 3
 *   0x0131: je  0x13a                       case 3:
 *   0x013a: mov dword es:[bx+4], eax (eax = [bp+0xc], arg3)
 *   0x0133: cmp ax, 4
 *   0x0136: je  0x148                       case 4:
 *   0x0148: mov dword es:[bx+8], eax
 *   0x0156: (done — no default store)
 * i.e. selector 3 writes the +0x04 field, selector 4 writes the +0x08
 * field (both LONG), anything else writes nothing — an indexed setter
 * over the two constructor-pinned dwords (the ctor, LSD10D8.CPP, seeds
 * +0x04 = 0xc and +0x08 = 1). The 0x0126 lcall is the compiler __stkchk
 * thunk.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* The 0x23-byte list record (see LSD10D8.CPP for the full layout). */
typedef struct {
    WORD  tag;
    WORD  methodOff;
    LONG  f04;        /* +0x04 — selector 3 target */
    LONG  f08;        /* +0x08 — selector 4 target */
    BYTE  _0d[0x17];
} LISTREC;            /* 0x23 */
typedef LISTREC far *LISTNODE;

/* Fn011a @ 10d8:011a (census ?Fn011a) — indexed setter: 3 -> +0x04,
 * 4 -> +0x08 (both LONG); no default.
 * LEDGER app-window2 2026-10-20: switch render promoted — measured
 * 65.79→87.50% (target compares AX, je-forward-into-store). */
void far ListSetField(LISTNODE node, WORD sel, LONG v)
{
    switch (sel) {
    case 3:
        node->f04 = v;
        break;
    case 4:
        node->f08 = v;
        break;
    default:
        break;
    }
}
