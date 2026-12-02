/* asset_explorer.h — R-06: Multi-Media Asset Viewer / Editor / Exporter / Importer Window. */
#ifndef HWH_ASSET_EXPLORER_H
#define HWH_ASSET_EXPLORER_H

#ifdef __cplusplus
extern "C" {
#endif

/* Open the non-blocking native macOS Asset Explorer window. */
void hwh_app_show_asset_explorer(void);

/* Headless round-trip self-test for R-06 codecs (RF inventory, Im08 PNG->Im08,
 * snd WAV->snd, TEXT/STR# MacRoman, Hob_Logo.wmo decode/encode, non-destructive
 * .RF overlay patch). Returns 0 on pass. */
int hwh_asset_self_test(void);

#ifdef __cplusplus
}
#endif

#endif /* HWH_ASSET_EXPLORER_H */
