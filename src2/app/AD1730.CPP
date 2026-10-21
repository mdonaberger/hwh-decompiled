/*
 * AD1730.CPP - MAIN16.DLL gid 0x10c0 ord 25 @ 0x1730 - ?ApiBufSend
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 2 (2026-10-21), the ACTR10D0 shape. Byte evidence:
 * /tmp/main16_ord25.bin (6788 B, NE file off 0x3cc00, shift 9, MD5
 * fcd1c562a6203fac8df0f62ab6f6d9ad), capstone CS_MODE_16, base
 * 0x10c00000.
 *
 * Bytes 1730-1779 (74 B). No EH. Zero-locals CHK(0) 0x0173a-0x01740.
 * One far arg ([bp+6]/[bp+8]).
 *
 * THE [0x4f0c] APIVTBL SLOT +0x54c DISPATCH (the RR0727/GF1DCB
 * "0x4f0c table dispatch rendered as named externs" law):
 * pushes: node->[0x1e] dword (66 26 ff 77 1e 0x01744), node->[0x1a]
 * dword (0x0174c), node->[0x14] word (0x01754), node->[0x12] word
 * (0x0175b), node->[0x10] word (0x01762), ds + 0x1dab (0x01766/
 * 0x01767 - the far DGROUP string arg, the SA0781 class) = 9 words;
 * les bx,[0x4f0c] (0x0176a); lcall es:[bx+0x54c] (0x0176e); add
 * sp,0x12.
 *
 * The call = apiSend54c(node->[0x1e], node->[0x1a], node->[0x14],
 * node->[0x12], node->[0x10], bufStr1dab) - the field dump (id, kind
 * word pair, the two dwords, the state word + a message cell)
 * through the APIV table's +0x54c slot. Plain pop-ds epilogue, retf
 * 0x1779.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

#ifndef MK_FP
#define MK_FP(seg,ofs) ((void far *)(((unsigned long)(seg) << 16) | \
                                     (unsigned)(ofs)))
#define FP_OFF(fp)     ((unsigned)(fp))
#define FP_SEG(fp)     ((unsigned)((unsigned long)(void far *)(fp) >> 16))
#endif

/* the [0x4f0c] near-abs table pair (the RR0727 api4f0cOff law) */
#define api4f0cOff (*(WORD near *)0x4f0c)
extern void far apiSend54c(LONG d1, LONG d2, WORD kind, WORD id,
                           WORD state, char far *msg);
                             /* the es:[bx+0x54c] slot entry; the six
                              * fields + the ds:0x1dab string (?-name:
                              * the slot's callee is a link-time
                              * surface, cf. EXT27's class-C law) */
extern char far bufStr1dab[];
                             /* the ds:0x1dab message cell */

void far ApiBufSend(WORD nodeOff, WORD nodeSeg)
{
    void far *node;
    /* CHK(0): xor ax,ax @ 0x0173a (zero-locals form) */
    node = MK_FP(nodeSeg, nodeOff);

    apiSend54c(
        *(LONG far *)((char far *)node + 0x1e),
        *(LONG far *)((char far *)node + 0x1a),
        *(WORD far *)((char far *)node + 0x14),
        *(WORD far *)((char far *)node + 0x12),
        *(WORD far *)((char far *)node + 0x10),
        bufStr1dab);
                             /* 0x01744-0x01773: the 9-word push block
                              * + the [0x4f0c]+0x54c dispatch */
}
