/*------------------------------------------------------------------------
 * filename - exit.c  (rtlvar variant v1, 001-ord1-parity 2026-10-23)
 *
 * VARIANT LAW (ticket 001-ord1-parity, measured on the 20:25 boot + the
 * pinned target): the C0D startup call at seg1 0x00f0 resolves to the
 * TARGET's __cexit = the 14-B wrapper ___exit(0,1,0) at seg1 0x499a,
 * INSIDE the S1EXIT.ASM cell span [0x48ef,0x49d0) - the cell now
 * publishes it (PUBLIC __cexit at the F499A_EXITWEP seam). This variant
 * DROPS the module's own _cexit definition so the link has exactly one
 * __cexit provider (duplicate-public fatal otherwise) and the 0x00f0
 * rewritten-lcall rel16 operand heals to the target bytes (a8 48).
 * EXIT.OBJ's code re-homes to the SEG53C vacate carrier (-zCSEG53C), so
 * the wrapper would otherwise bind cross-segment and the 0x00f0 site
 * would render the 5-B 9a form - a 5-B ledgered drift. Byte-identical
 * to the RTLSRC body otherwise (data segs untouched: _exitbuf/
 * _exitfopen/_exitopen pointer publics and DGROUP stay byte-exact).
 *-----------------------------------------------------------------------*/

/*
 *      C/C++ Run Time Library - Version 8.0
 *
 *      Copyright (c) 1987, 1997 by Borland International
 *      All Rights Reserved.
 *
 */
/* $Revision:   8.2  $        */


#ifdef _Windows
#include <windows.h>
#endif
#include <stdlib.h>

extern  int         _atexitcnt;    /* count of atexit function pointers */
extern  atexit_t    _atexittbl[];  /* array of atexit function pointers */

extern  int         _hInstance;

void _terminate( int );                 /* terminate program */
void _cleanup( void );                  /* call #pragma exit routines */
void _checknull( void );                /* check for null pointer usage */
void _restorezero( void );              /* restore interrupt vectors */

static  void    dummy(void)
{
}

void    (*_exitbuf)(void)   = dummy;
void    (*_exitfopen)(void) = dummy;
void    (*_exitopen)(void)  = dummy;

/*---------------------------------------------------------------------------*

Name            ___exit - perform cleanup and optionally terminate the program

Usage           void ___exit(int quick, int dontexit, int errcode);

Prototype in    local

Description     ___exit is an internal routine used by the various flavors
                of exit.  If the "quick" flag is false, buffered output
                (waiting to be output) is written to files, any registered
                "exit functions"  (posted with atexit) are called, and
                #pragma exit functions are called.

                In all cases, interrupt vectors taken by the RTL are
                restored, and in small and medium models, stray NULL pointers
                are checked for by seeing if the copyright message
                got zapped.

                Finally, if the "dontexit" flag is false, all files
                are closed, and the program is terminated with the
                error code "errcode".

Return value    If dontexit is false, ___exit never returns; otherwise
                it returns no value.

*----------------------------------------------------------------------------*/
static void pascal near ___exit(int quick, int dontexit, int errcode)
{
#ifdef _Windows
    static int  destructed = 0;
#endif

#if defined(_Windows) && defined(__LARGE__)
void __pascal __CG_QUIET(void);

    __CG_QUIET();
#endif
    
    if (!quick)
        {
#ifdef _Windows
        if ((_DS == _SS) || (GetModuleUsage(_hInstance) <= 1) && !destructed)
            {
            destructed = 1;
#endif

            /* Execute "atexit" functions
             */
            while (_atexitcnt)
                (*_atexittbl[--_atexitcnt])();

            /* Run #pragma exit routines
             */
            _cleanup();

            /* Flush files.
             */
            (*_exitbuf)();
#ifdef _Windows
            }
#endif
        }


    /* Restore interrupt vectors.
     */
    _restorezero();

    /* Check for stray NULL pointers zapping the copyright message.
     */
    _checknull();

    if (!dontexit)
        {
        if (!quick)
            {
            (*_exitfopen)();    /* close stream files */
            (*_exitopen)();     /* close handle files */
            }
        _terminate(errcode);    /* terminate program */
        }
}

/*---------------------------------------------------------------------------*

Name            exit - terminates program

Usage           void exit(int status);

Prototype in    process.h and stdlib.h

Related
functions usage void _exit(int status);
                void _c_exit(void);

Description     exit  terminates the  calling process.  Before exiting, all
                files are closed, buffered output is written, interrupt
                vectors taken by the startup code are restored, and any
                registered "exit functions" are called.

                _exit is "quick" version of exit.  It does everything that
                exit does, except that it doesn't flush files or call
                atexit or #pragma exit routines.

                _c_exit is a non-terminating version of _exit().  It
                restores interrupt vectors taken by the startup code, but
                does no other cleanup and does not terminate the program.

                (rtlvar v1: the _cexit wrapper's documentation retires with
                its definition - the provider is S1EXIT.ASM's cell public.)

Return value    exit and _exit never return.  _c_exit does not return.

*----------------------------------------------------------------------------*/
void    exit(int c)
{
    ___exit(0,0,c);
}

void    _exit(int c)
{
    ___exit(1,0,c);
}

void    _c_exit(void)
{
    ___exit(1,1,0);
}
