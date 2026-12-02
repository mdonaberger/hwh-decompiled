/* Metal presenter — C ABI over the ObjC++ implementation (PLAN §2A).
 * The CPU-authored 640x460 8-bit indexed framebuffer is the authoritative
 * artifact (the app's client area: the golden Mac window measures
 * 640 + 2×6 px borders by 460 + title bar, and the Win16 engine sizes its
 * own frame to the same client); Metal only presents it (or, headless,
 * copies it back). */
#ifndef HWH_METAL_PRESENT_H
#define HWH_METAL_PRESENT_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define HWH_PLANE_W 640
#define HWH_PLANE_H 460

/* ns_view: opaque NSView* from the AppKit shell; NULL = headless mode
 * (renders into an offscreen texture; fetch with hwh_metal_last_bgra). */
int  hwh_metal_init(void *ns_view);

/* The frame's palette: 256*4 bytes, BGRA byte order (B,G,R,A per entry),
 * alpha 0xFF — the LUT's first half. The controls the HAL draws (the Mac
 * look of the editor's dialogs, recomp/hal/controls_mac.c) carry their own
 * colours in the second half, 256 entries more, chosen per pixel by the
 * bank plane: bank[p] = 0 -> LUT[idx], 1 -> LUT[256 + idx]. */
void hwh_metal_set_palette(const uint8_t *bgra_256x4);
void hwh_metal_set_control_palette(const uint8_t *bgra_256x4);

/* bank[640*460], 0 or 1 per pixel; NULL = the frame's palette everywhere. */
void hwh_metal_set_bank(const uint8_t *bank_640x460);

/* Upload idx[640*460] (8-bit indices), render through the palette LUT,
 * present to the drawable (window mode) or copy back (headless). */
int  hwh_metal_present(const uint8_t *idx_640x460);

/* Headless only: BGRA bytes of the last rendered frame (640*460*4). */
const uint8_t *hwh_metal_last_bgra(void);

/* When on, present() also renders into the offscreen texture and copies the
 * result back, so --capture reads real rendered content in windowed mode. */
void hwh_metal_set_capture(int on);

void hwh_metal_shutdown(void);

#ifdef __cplusplus
}
#endif /* __cplusplus */

#endif /* HWH_METAL_PRESENT_H */
