/* asset_explorer.h — R-06: Multi-Media Asset Viewer / Editor / Exporter / Importer Window. */
#ifndef HWH_ASSET_EXPLORER_H
#define HWH_ASSET_EXPLORER_H

#include "../hal/rf_assets.h"

#ifdef __cplusplus
extern "C" {
#endif

/* Open the non-blocking native macOS Asset Explorer window. */
void hwh_app_show_asset_explorer(void);

/* Decode an audio file to 22,254 Hz mono 16-bit PCM: WAV through the std-only
 * reader, AIFF/FLAC/MP3/M4A/CAF through AVFoundation (OGG is not decodable
 * here). 1 = decoded. */
int hwh_decode_any_audio(const char *path, hwh_snd_t *out);

/* Headless round-trip self-test for R-06 codecs (RF inventory, Im08 PNG->Im08,
 * snd WAV->snd, TEXT/STR# MacRoman, Hob_Logo.wmo decode/encode, non-destructive
 * .RF overlay patch). Returns 0 on pass. */
int hwh_asset_self_test(void);

#ifdef __cplusplus
}
#endif

#endif /* HWH_ASSET_EXPLORER_H */
