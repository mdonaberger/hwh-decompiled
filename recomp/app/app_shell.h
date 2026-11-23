/* AppKit shell — window + run-loop pump + PNG writer (ImageIO).
 * C ABI so the lifted-C/HAL side never touches ObjC. */
#ifndef HWH_APP_SHELL_H
#define HWH_APP_SHELL_H

#ifdef __cplusplus
extern "C" {
#endif

int  hwh_app_open_window(int w, int h, const char *title); /* 0 = ok */
void hwh_app_pump(double seconds);   /* run the NSRunLoop briefly */
void *hwh_app_view(void);            /* the content NSView* (for Metal init) */
int  hwh_write_png(const char *path, const uint8_t *rgb, int w, int h);

#ifdef __cplusplus
}
#endif /* __cplusplus */

#endif /* HWH_APP_SHELL_H */
