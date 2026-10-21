/*-----------------------------------------------------------------------*
 * filename - flushall.c
 *
 * function(s)
 *        flushall - clears all buffers
 *-----------------------------------------------------------------------*/

/*
 *      C/C++ Run Time Library - Version 8.0
 *
 *      Copyright (c) 1987, 1997 by Borland International
 *      All Rights Reserved.
 *
 */
/* $Revision:   8.3  $        */

/* RTLVAR (Theatrix variant, phase 4, 2026-10-20).
 * Module: FLUSHALL (8.0 generation). Delta: the `flushall -> _flushall`
 * wrapper function is ABSENT in the target build (84B module, not 92B):
 *   target [0x2a06,0x2a5a): _flushall body only; the wrapper thunk
 *   (push si/push di/push cs/call/pop di/pop si, 8B) that the 8.0 tree
 *   appends after _flushall does not exist in the target's _TEXT before
 *   the flushout prologue at 0x2a5a.
 * Function exported as `flushall` (6.5 name; byte-identical body).
 * Windows closed: 0x2a59-0x2a62 (9B).
 */


#include <stdio.h>
#include <RtlData.h>

/*---------------------------------------------------------------------*

Name            flushall - clears all buffers

Usage           int flushall(void);

Prototype in    stdio.h

Description     clears all buffers associated with open input streams,
                and writes all buffers associated with open output streams
                to their respective files.  Any read operation following
                flushall reads new data into the buffers from the input
                files.

Return value    the number of open input and output streams

*---------------------------------------------------------------------*/
int _FARFUNC flushall(void)
{
    register FILE   *fp;
    register int    Nb;
    int     Cpt;
    _QRTLDataBlock;

    for (Cpt = 0, Nb = _QRTLInstanceData(_nfile), fp = _QRTLInstanceData(_streams);
         Nb--;
         fp++)

    if (fp->flags & _F_RDWR && fp->level)
        {
        fflush(fp);
        Cpt++;
        }

    return(Cpt);
}
