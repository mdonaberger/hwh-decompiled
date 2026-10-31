/*-----------------------------------------------------------------------*
 * filename - xfclose.c
 *
 * function(s)
 *        _xfclose - closes streams
 *-----------------------------------------------------------------------*/
/* RTLVAR (Theatrix variant, phase 4, 2026-10-20).
 * Module: XFCLOSE  Delta: guard fclose with a write-mode test —
 *   target loop:  if (fp->flags & _F_RDWR) if (fp->level < 0) fclose(fp);
 *   shipped loop: if (fp->flags & _F_RDWR) fclose(fp);
 * Windows closed: 0x3551-0x3573 (34B; target adds
 *   `cmp word ptr es:[bx],0 / jge skip` = 6B inside the loop body).
 */

/*
 *      C/C++ Run Time Library - Version 6.5
 *
 *      Copyright (c) 1987, 1994 by Borland International
 *      All Rights Reserved.
 *
 */


#include <stdio.h>
#include <RtlData.h>

/*---------------------------------------------------------------------*

Name            _xfclose - closes streams

Usage           void _xfclose(void)

Description     called at exit to close open streams

*---------------------------------------------------------------------*/
void _FARFUNC _xfclose( void )
  {
  register FILE *fp;
  register int  i;
  _QRTLDataBlock;

  for( i = 0, fp = _QRTLInstanceData(_streams);
       i < _QRTLInstanceData(_nfile);
       fp++, i++ )
    {
    if( fp->flags & _F_RDWR )
        if( fp->level < 0 )
            fclose( fp );
    }
  }
