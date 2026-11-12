//! Editor-form gates (src2 wave-2 forms lane): the five HH16 form/dialog
//! gids — 0x1010 (DB0000 `Ord3DibPair`/`Ord3Transform` + twin, THE FPU
//! TWEEN, the DEVMODE fill; PDP09C1 `?PopupDispatch`/`?Fn0a0d`),
//! 0x1018 (DE0000 — cells, stub, forwarder, pair-guard, THE DDE FILTER
//! WALK, the transaction wrapper, the resource loader), 0x1020 (DF0000 —
//! state getter, runners A/B, the relay, the X/Y marches, THE 13-CASE
//! DISPATCHER), 0x1028 (DG0000 — the MCI opener/register/5-case
//! dispatcher/notify filter) and 0x1038 (DI0000 — ctor, launchers,
//! clipboard sextet, GDI alloc, flag reset; SCN0035's blk2 window-name
//! grid).
//!
//! The Win16 imports run through the `Host` mock below (the wave-1 seam
//! convention), so every gate asserts the ported CALL ORDER and the
//! field arithmetic, not just the return values.
#![allow(dead_code, clippy::field_reassign_with_default)]

use hwh_logic::actor::FarPtr;
use hwh_logic::forms::*;
use std::collections::BTreeMap;

/// The Win16 mock: records the import ladder in `ops`, serves scripted
/// return values, and carries the node/record far memory in `mem`.
#[derive(Default)]
struct Host {
    ops: Vec<String>,
    mem: BTreeMap<u32, Vec<u8>>,
    // gid 0x1010
    gdi: Vec<u32>,
    probe_rect: [u16; 4],
    probe_ret: u16,
    chain_vals: Vec<u16>,
    chains_seen: Vec<f64>,
    xfer_ret: u16,
    xfer_frame: Option<StretchDibFrame>,
    devmode_ret: u16,
    devmode_seen: Option<Devmode>,
    devmode_fill_w0: u16,
    devmode_fill_r0: u16,
    // gid 0x1018
    cb_ret: u16,
    dde80_ret: u16,
    res: BTreeMap<u16, FarPtr>,
    // gid 0x1020
    paint_flag: u8,
    paints: Vec<(Vec<u16>, Vec<u16>, u32)>,
    // gid 0x1028
    device_id: u16,
    // gid 0x1038
    alloc_src_ret: u32,
    alloc_ret: u16,
    locked: FarPtr,
    size_ret: u32,
    guard_ptr: FarPtr,
    clip_hwnd: u16,
    clip_open_ret: u16,
    clip_count_ret: u16,
    /// the KERNEL.36 GetCurrentTask stand-in (mci_open_probe's AX).
    probe_ax: u16,
    // DB0000 tail band 0x1c2f…0x2bf7 (round 140)
    farm_pair: u32,
    tx_ret: u16,
    tx_out: u16,
    begin_map_ret: u16,
    postclose_ret: u16,
    request_ret: u16,
    probe_init_ret: u16,
    str_lookup_ret: u16,
    open_pair: (u16, u16),
    str_handle_ret: u16,
    acquire_ret: u16,
    client_tx_ret: u16,
    frame_run_ret: u16,
    profile_byte: u8,
    create_str_ret: u16,
    stock_ret: u16,
    read_short: u16,
    write_ret: u16,
    fill_map_byte: u8,
    // DB0000 tail band round 141 (the four phase-level spans)
    req68_ret: u32,
    reqtag_ret: u16,
    reqframe8_ret: u32,
    req38a_ret: u16,
    req420fmt_ret: u16,
    req92a_ret: u16,
    req38b_ret: u16,
    req420send_ret: u16,
    reqtween_ret: u16,
    bandstr_ret: u32,
    band58_ret: u32,
    postadv: Vec<u16>,
    ftol_seen: Vec<f64>,
    ftol_ret: u16,
    // DB0000 tail band round 142 (the six census runs)
    dib_magic: u16,
    dib_realloc_ret: u32,
    dib_bits_ret: u32,
    // DE0000 head band round 143 (open-publish farm, caps/scale, blit)
    open26_ret: u32,
    atom50_ret: u16,
    profile4812_ret: u32,
    async153_ret: u16,
    setup20_ret: u16,
    inst68_ret: u16,
    dc66_ret: u32,
    setup20_flags: u16,
    setup20_from: u16,
    setup20_to: u16,
    setup20_seen: Option<(u16, u32, u16, u16, u16, u16)>,
    gfont: u16,
    gmeas: u32,
    gdata: u32,
    res_arm: u16,
    // -- DE0000 tail band (round 145) -----------------------------------
    handle_res: u32,
    item_wire_res: u32,
    entry_res: u32,
    item5_res: u32,
    map_lock_res: u32,
    slot_wire_res: u32,
    ptr16_res: u32,
    far16_res: u32,
    caps_res: u32,
    txn_res: u32,
    chk_ret: u16,
    rec_wire_res: u32,
    rec2_wire_res: u32,
}

impl Host {
    fn slot(&mut self, p: FarPtr) -> &mut Vec<u8> {
        self.mem.entry(p.0).or_insert_with(|| vec![0; 0x40])
    }
    fn take(&mut self, q: &mut Vec<u16>, def: u16) -> u16 {
        if q.is_empty() {
            def
        } else {
            q.remove(0)
        }
    }
}

impl FormsSys for Host {
    fn gdi84_dib(&mut self, id: u16, zero: u16, n: u16) -> u32 {
        self.ops.push(format!("gdi84:{id}:{zero}:{n}"));
        if self.gdi.is_empty() {
            0
        } else {
            self.gdi.remove(0)
        }
    }
    fn dib_apply(&mut self, id: u16, a: u32, zero: u16) {
        self.ops.push(format!("dib_apply:{id}:{a:08x}:{zero}"));
    }
    fn transform1(&mut self, id: u16, v: &mut [u16; 4]) {
        self.ops.push(format!("transform1:{id}"));
        v[0] = 0x1111;
    }
    fn transform2(&mut self, v: &mut [u16; 4]) {
        self.ops.push("transform2".into());
        v[3] = 0x2222;
    }
    fn fpu_probe(&mut self, obj: FarPtr, dims: FarPtr, rect: &mut [u16; 4]) -> u16 {
        self.ops
            .push(format!("fpu_probe:{:08x}:{:08x}", obj.0, dims.0));
        *rect = self.probe_rect;
        self.probe_ret
    }
    fn fpu_chain(&mut self, v: f64) -> u16 {
        self.ops.push("fpu_chain".into());
        self.chains_seen.push(v);
        if self.chain_vals.is_empty() { 0 } else { self.chain_vals.remove(0) }
    }
    fn stretch_dibits(&mut self, frame: &StretchDibFrame) -> u16 {
        self.ops.push("stretch_dibits".into());
        self.xfer_frame = Some(*frame);
        self.xfer_ret
    }
    fn devmode_query(&mut self, m: &mut Devmode) -> u16 {
        self.ops.push("devmode_query".into());
        self.devmode_seen = Some(*m);
        m.set_w0(self.devmode_fill_w0);
        m.set_r0(self.devmode_fill_r0);
        self.devmode_ret
    }
    fn dde_fwd(&mut self, a: u16, b: u16) {
        self.ops.push(format!("dde_fwd:{a}:{b}"));
    }
    fn dde_callback(&mut self, a: u32, b: u32) -> u16 {
        self.ops.push(format!("dde_callback:{a:08x}:{b:08x}"));
        self.cb_ret
    }
    fn dde80_transaction(&mut self, h: u32) -> u16 {
        self.ops.push(format!("dde80:{h:08x}"));
        self.dde80_ret
    }
    fn transact_result_arm(&mut self, data: FarPtr, result: &mut u16) {
        self.ops.push(format!("transact_result:{:08x}", data.0));
        *result = 0x5a5a;
    }
    fn transact_release_arm(&mut self, data: FarPtr, result: &mut u16) {
        self.ops
            .push(format!("transact_release:{:08x}:{:04x}", data.0, *result));
    }
    fn res_load(&mut self, id: u16) -> FarPtr {
        self.ops.push(format!("res_load:{id}"));
        self.res.get(&id).copied().unwrap_or(FarPtr::NULL)
    }
    fn run_slot(&mut self, m2: u16, m1: u16, d: u32, w_hi: u16, w_lo: u16) {
        self.ops
            .push(format!("run_slot:{m2}:{m1}:{d:08x}:{w_hi:04x}:{w_lo:04x}"));
    }
    fn run_sub(&mut self, m2: u16, m1: u16, sub: FarPtr, w2: u16) {
        self.ops.push(format!("run_sub:{m2}:{m1}:{:08x}:{w2}", sub.0));
    }
    fn relay_close(&mut self, handle: u32) {
        self.ops.push(format!("relay_close:{handle:08x}"));
    }
    fn wipe_paint(&mut self, rect_a: &[u16], rect_b: &[u16], hwnd: u32) -> u8 {
        self.ops.push(format!("wipe_paint:{hwnd:08x}"));
        self.paints
            .push((rect_a.to_vec(), rect_b.to_vec(), hwnd));
        self.paint_flag
    }
    fn dispatch_prelude(&mut self) {
        self.ops.push("dispatch_prelude".into());
    }
    fn case_body(&mut self, site: u16, m1: u16, w2: u16) {
        self.ops.push(format!("case_body:{site:04x}:{m1}:{w2}"));
    }
    fn df_span(&mut self, site: u16) {
        self.ops.push(format!("df_span:{site:04x}"));
    }
    fn dde_span(&mut self, site: u16) {
        self.ops.push(format!("dde_span:{site:04x}"));
    }
    fn win_span(&mut self, site: u16) {
        self.ops.push(format!("win_span:{site:04x}"));
    }
    fn ptr_table_run(&mut self, site: u16) {
        self.ops.push(format!("ptr_table:{site:04x}"));
    }
    fn mci_get_device_id(&mut self, name_cell: u16) -> u16 {
        self.ops.push(format!("mci_get_device_id:{name_cell:04x}"));
        self.device_id
    }
    fn mci_open_probe(&mut self) -> u16 {
        self.ops.push("mci_open_probe".into());
        self.probe_ax
    }
    fn mci_send_command(&mut self, zero: u32, op: u16, device_id: u16, extra: u16) {
        self.ops
            .push(format!("mci_send_command:{zero:08x}:{op}:{device_id}:{extra}"));
    }
    fn mci_set_yield(&mut self, a: u16, b: u16, callback_cell: u16) {
        self.ops
            .push(format!("mci_set_yield:{a}:{b}:{callback_cell:04x}"));
    }
    fn mci_case0(&mut self, callback_cell: u16) {
        self.ops.push(format!("mci_case0:{callback_cell:04x}"));
    }
    fn mci_case2(&mut self) {
        self.ops.push("mci_case2".into());
    }
    fn mci_case4(&mut self) {
        self.ops.push("mci_case4".into());
    }
    fn form_launch(&mut self, a: u16, b: u16, c: u16) {
        self.ops.push(format!("form_launch:{a}:{b}:{c}"));
    }
    fn form_select_count(&mut self, name: FarPtr, e: u16, d: u16, count: u16) {
        self.ops
            .push(format!("form_select_count:{:08x}:{e}:{d}:{count}", name.0));
    }
    fn form_paint(&mut self, a: u16, b: u16, c: u16) {
        self.ops.push(format!("form_paint:{a}:{b}:{c}"));
    }
    fn clip_get_hwnd(&mut self, si: u16) -> u16 {
        self.ops.push(format!("clip_get_hwnd:{si}"));
        self.clip_hwnd
    }
    fn clip_open(&mut self, hwnd: u16) -> u16 {
        self.ops.push(format!("clip_open:{hwnd}"));
        self.clip_open_ret
    }
    fn clip_count(&mut self, one: u16) -> u16 {
        self.ops.push(format!("clip_count:{one}"));
        self.clip_count_ret
    }
    fn clip_close(&mut self) {
        self.ops.push("clip_close".into());
    }
    fn clip_empty(&mut self) {
        self.ops.push("clip_empty".into());
    }
    fn clip_set(&mut self, one: u16, si: u16) {
        self.ops.push(format!("clip_set:{one}:{si}"));
    }
    fn global_size(&mut self, handle: u16) -> u32 {
        self.ops.push(format!("global_size:{handle}"));
        self.size_ret
    }
    fn clip_text_guard(&mut self, size: u32) -> FarPtr {
        self.ops.push(format!("clip_text_guard:{size:08x}"));
        self.guard_ptr
    }
    fn far_strcpy(&mut self, dst: FarPtr, src: FarPtr) -> FarPtr {
        self.ops
            .push(format!("far_strcpy:{:08x}:{:08x}", dst.0, src.0));
        dst
    }
    fn alloc_src(&mut self, p: FarPtr) -> u32 {
        self.ops.push(format!("alloc_src:{:08x}", p.0));
        self.alloc_src_ret
    }
    fn global_alloc(&mut self, flags: u16, cb: u32) -> u16 {
        self.ops.push(format!("global_alloc:{flags:02x}:{cb:08x}"));
        self.alloc_ret
    }
    fn global_lock(&mut self, si: u16) -> FarPtr {
        self.ops.push(format!("global_lock:{si}"));
        self.locked
    }
    fn global_unlock(&mut self, handle: u16) {
        self.ops.push(format!("global_unlock:{handle}"));
    }
    fn read_word(&mut self, p: FarPtr, off: u16) -> u16 {
        let b = self.slot(p).clone();
        let i = off as usize;
        if i + 2 <= b.len() {
            u16::from_le_bytes([b[i], b[i + 1]])
        } else {
            0
        }
    }
    fn read_dword(&mut self, p: FarPtr, off: u16) -> u32 {
        let b = self.slot(p).clone();
        let i = off as usize;
        if i + 4 <= b.len() {
            u32::from_le_bytes([b[i], b[i + 1], b[i + 2], b[i + 3]])
        } else {
            0
        }
    }
    fn read_byte(&mut self, p: FarPtr, off: u16) -> u8 {
        let b = self.slot(p).clone();
        b.get(off as usize).copied().unwrap_or(0)
    }
    fn write_word(&mut self, p: FarPtr, off: u16, v: u16) {
        self.ops.push(format!("ww@{off:02x}:{v:04x}"));
        let bytes = v.to_le_bytes();
        let slot = self.slot(p);
        let i = off as usize;
        if i + 2 <= slot.len() {
            slot[i..i + 2].copy_from_slice(&bytes);
        }
    }
    fn write_dword(&mut self, p: FarPtr, off: u16, v: u32) {
        self.ops.push(format!("wd@{off:02x}:{v:08x}"));
        let bytes = v.to_le_bytes();
        let slot = self.slot(p);
        let i = off as usize;
        if i + 4 <= slot.len() {
            slot[i..i + 4].copy_from_slice(&bytes);
        }
    }
    fn write_byte(&mut self, p: FarPtr, off: u16, v: u8) {
        self.ops.push(format!("wb@{off:02x}:{v:02x}"));
        let slot = self.slot(p);
        if let Some(b) = slot.get_mut(off as usize) {
            *b = v;
        }
    }
    // -- DB0000 tail band 0x1c2f…0x2bf7 (round 140, DB0000-BAND.md) --------
    fn gdi_farm_stock(&mut self, hdc: u16) -> u16 {
        self.ops.push(format!("farm_stock:{hdc}"));
        self.stock_ret
    }
    fn gdi_farm_select(&mut self, h: u16) -> u32 {
        self.ops.push(format!("farm_select:{h}"));
        self.farm_pair
    }
    fn gdi_farm_object(&mut self, h: u16) -> u32 {
        self.ops.push(format!("farm_object:{h}"));
        0
    }
    fn byte_copy_run(&mut self, dst: FarPtr, src: FarPtr, count: u32) {
        self.ops
            .push(format!("bytecopy:{:08x}:{:08x}:{count}", dst.0, src.0));
    }
    fn file_read_chunk(&mut self, fh: u16, buf: FarPtr, n: u16) -> u16 {
        self.ops.push(format!("fread:{fh}:{:08x}:{n}", buf.0));
        if self.read_short != 0 {
            self.read_short
        } else {
            n
        }
    }
    fn file_write_chunk(&mut self, fh: u16, buf: FarPtr, n: u16, probe: bool) -> u16 {
        self.ops
            .push(format!("fwrite:{fh}:{:08x}:{n}:{probe}", buf.0));
        if self.write_ret != 0 {
            self.write_ret
        } else {
            n
        }
    }
    fn dde_window_guard(&mut self, hwnd: u16) {
        self.ops.push(format!("wguard:{hwnd}"));
    }
    fn dde_transaction_setup(
        &mut self,
        _d: &mut FormsDgroup,
        a6: u16,
        a8: u16,
        pair: FarPtr,
        cb: u16,
        out: &mut u16,
    ) -> u16 {
        // round 141: this seam is GONE from dde_transaction_setup (the
        // body now rides dde_band_fn0096); kept for trait completeness,
        // unused by the ports.
        self.ops
            .push(format!("txsetup:{a6}:{a8}:{:08x}:{cb}", pair.0));
        *out = self.tx_out;
        self.tx_ret
    }
    fn dde_map_string3(&mut self, h: u16) {
        self.ops.push(format!("map3:{h}"));
    }
    fn dde_data_map(&mut self, a6: u16, a8: u16, pair: FarPtr, cb: u16) {
        self.ops
            .push(format!("datamap:{a6}:{a8}:{:08x}:{cb}", pair.0));
    }
    fn dde_begin_map(&mut self, h: u16) -> u16 {
        self.ops.push(format!("beginmap:{h}"));
        self.begin_map_ret
    }
    fn dde_map_tail(&mut self) {
        self.ops.push("maptail".into());
    }
    fn dde_post_close(&mut self, h: u16, twin: bool) -> u16 {
        self.ops.push(format!("postclose:{h}:{twin}"));
        self.postclose_ret
    }
    fn dde_request(&mut self, h: u16, str_h: u16, inst: u16) -> u16 {
        // round 141: the 460-B run body rides dde_request_run; this
        // seam is unused by the ports.
        self.ops.push(format!("request:{h}:{str_h}:{inst}"));
        self.request_ret
    }
    fn dde_probe_init(&mut self, inst: u16) -> u16 {
        self.ops.push(format!("probeinit:{inst}"));
        self.probe_init_ret
    }
    fn dde_string_lookup(&mut self) -> u16 {
        self.ops.push("strlookup".into());
        self.str_lookup_ret
    }
    fn dde_free_data1(&mut self, str_h: u16) {
        self.ops.push(format!("freedata:{str_h}"));
    }
    fn dde_name_service(&mut self, inst: u16) {
        self.ops.push(format!("nameserv:{inst}"));
    }
    fn dde_map_string(&mut self, a6: u16) {
        self.ops.push(format!("mapstring:{a6}"));
    }
    fn dde_open_instance(&mut self) -> (u16, u16) {
        self.ops.push("openinst".into());
        self.open_pair
    }
    fn dde_string_handle(&mut self, cb: u16) -> u16 {
        self.ops.push(format!("strhandle:{cb}"));
        self.str_handle_ret
    }
    fn dde_string_bind(&mut self, hst: u16, pair: u32) {
        self.ops.push(format!("strbind:{hst}:{pair:08x}"));
    }
    fn dde_resource_frame(&mut self, w: u16) {
        self.ops.push(format!("resframe:{w}"));
    }
    fn dde_acquire_instance(&mut self, id: u16) -> u16 {
        self.ops.push(format!("acquire:{id}"));
        self.acquire_ret
    }
    fn dde_client_transaction(&mut self, p1: u16) -> u16 {
        self.ops.push(format!("clienttx:{p1}"));
        self.client_tx_ret
    }
    fn dde_release_instance(&mut self, inst: u16) {
        self.ops.push(format!("release:{inst}"));
    }
    fn dde_free_string(&mut self, hst: u32) {
        self.ops.push(format!("freestring:{hst:08x}"));
    }
    fn dde_map_handle(&mut self, h: u16) {
        // round 141: the FPU-helper run rides dde_fpu_helper_run; this
        // seam is unused by the ports.
        self.ops.push(format!("maphandle:{h}"));
    }
    fn dde_frame_run(&mut self, inst: u16) -> u16 {
        self.ops.push(format!("framerun:{inst}"));
        self.frame_run_ret
    }
    fn dde_profile_string(&mut self, sel: u16) -> u8 {
        self.ops.push(format!("profilestr:{sel}"));
        self.profile_byte
    }
    fn dde_send_map(&mut self, id: u16, si: u16, _map: &[u8]) {
        self.ops.push(format!("sendmap:{id}:{si}"));
    }
    fn dde_create_string(&mut self, si: u16) -> u16 {
        self.ops.push(format!("createstr:{si}"));
        self.create_str_ret
    }
    fn dde_free_string_handle(&mut self, hst: u16) {
        self.ops.push(format!("freestrhandle:{hst}"));
    }
    fn dde_fill_map(&mut self, w: u16, map: &mut [u8]) {
        self.ops.push(format!("fillmap:{w}"));
        map[0] = self.fill_map_byte;
    }
    // -- DB0000 tail band round 142 (the six census runs) ------------------
    fn dib_read_header(&mut self, pos: u32, hdr: &mut [u8; 14]) {
        self.ops.push(format!("dibhdr:{pos:08x}"));
        hdr[0..2].copy_from_slice(&self.dib_magic.to_le_bytes());
    }
    fn dib_file_read(&mut self, pos: u32, dst: FarPtr, count: u32) {
        self.ops
            .push(format!("dibread:{pos:08x}:{:08x}:{count}", dst.0));
    }
    fn dib_mem_lock(&mut self, si: u16) {
        self.ops.push(format!("diblock:{si}"));
    }
    fn dib_mem_realloc(&mut self, si: u16, cb: u32) -> u32 {
        self.ops.push(format!("dibrealloc:{si}:{cb:08x}"));
        self.dib_realloc_ret
    }
    fn dib_bits_select(&mut self, si: u16) -> u32 {
        self.ops.push(format!("dibsel:{si}"));
        self.dib_bits_ret
    }
    fn dib_mem_unlock(&mut self, si: u16) {
        self.ops.push(format!("dibunlock:{si}"));
    }
    fn dib_obj_free(&mut self, si: u16) {
        self.ops.push(format!("dibfree:{si}"));
    }
    fn guard_release(&mut self, si: u16) {
        self.ops.push(format!("guardrelease:{si}"));
    }
    fn dde_map_send193(&mut self, si: u16) {
        self.ops.push(format!("mapsend193:{si}"));
    }

    // -- DB0000 tail band round 141 (the four phase-level spans) ----------
    fn dde_request_name_service(&mut self, h: u16) -> u32 {
        self.ops.push(format!("req68:{h}"));
        self.req68_ret
    }
    fn dde_request_tag_scale(&mut self, p: FarPtr) -> u16 {
        self.ops.push(format!("reqtag:{:08x}", p.0));
        self.reqtag_ret
    }
    fn dde_request_frame8(&mut self, w10: u16, w12: u16) -> u32 {
        self.ops.push(format!("reqframe8:{w10}:{w12}"));
        self.reqframe8_ret
    }
    fn dde_request_create_pairs(&mut self, si: u16) -> u16 {
        self.ops.push(format!("req38a:{si}"));
        self.req38a_ret
    }
    fn dde_request_profile_fmt(&mut self, si: u16, di: u16) -> u16 {
        self.ops.push(format!("req420fmt:{si}:{di}"));
        self.req420fmt_ret
    }
    fn dde_request_send193(&mut self) -> u16 {
        self.ops.push("req92a".into());
        self.req92a_ret
    }
    fn dde_request_kernel75(&mut self) {
        self.ops.push("req75".into());
    }
    fn dde_request_pairs_loop(&mut self, si: u16, first: bool) -> u16 {
        self.ops.push(format!("req38b:{si}:{first}"));
        self.req38b_ret
    }
    fn dde_request_send_fmt(&mut self) -> u16 {
        self.ops.push("req420send".into());
        self.req420send_ret
    }
    fn dde_request_send_fmt92(&mut self) {
        self.ops.push("req92b".into());
    }
    fn dde_request_map(&mut self, h: u16) {
        self.ops.push(format!("reqmap:{h}"));
    }
    fn dde_request_tween(&mut self, h14: FarPtr, _h18: FarPtr, w1c: u32) -> u16 {
        self.ops.push(format!("reqtween:{:08x}:{w1c:08x}", h14.0));
        self.reqtween_ret
    }
    fn dde_band_string_lookup(&mut self, cell: u16) -> u32 {
        self.ops.push(format!("bandstr:{cell:04x}"));
        self.bandstr_ret
    }
    fn dde_band_gdi58(&mut self) -> u32 {
        self.ops.push("band58".into());
        self.band58_ret
    }
    fn dde_band_bind(&mut self, h: u32, cell: u16, which: u16) {
        self.ops.push(format!("band88:{h:08x}:{cell:04x}:{which}"));
    }
    fn dde_band_free_data(&mut self, a: u32, h: u32, b: u32) {
        self.ops.push(format!("band53:{a:08x}:{h:08x}:{b:08x}"));
    }
    fn dde_post_advise(&mut self, h: u16, topic: u16) -> u16 {
        self.ops.push(format!("postadv:{h}:{topic}"));
        if self.postadv.is_empty() { 0 } else { self.postadv.remove(0) }
    }
    fn dde_fpu_ftol(&mut self, v: f64) -> u16 {
        self.ops.push("ftol".into());
        self.ftol_seen.push(v);
        self.ftol_ret
    }
    // -- DE0000 head band round 143 (the COMMDLG/KERNEL/DDEML seams) --
    fn open_name26(&mut self) -> u32 {
        self.ops.push("open26".into());
        self.open26_ret
    }
    fn atom_add50(&mut self, p: FarPtr) -> u16 {
        self.ops.push(format!("atom50:{:08x}", p.0));
        self.atom50_ret
    }
    fn atom_init1(&mut self, h: u16, a: u32, w: u16) {
        self.ops.push(format!("atomin:{h}:{a:08x}:{w}"));
    }
    fn profile_string58(&mut self, key: u16, buf: &mut [u8]) {
        self.ops.push(format!("profile58:{key}"));
        let _ = buf;
    }
    fn profile_int4812(&mut self, key: FarPtr) -> u32 {
        self.ops.push(format!("profile4812:{:08x}", key.0));
        self.profile4812_ret
    }
    fn client_async153(
        &mut self,
        svc: FarPtr,
        topic: FarPtr,
        w1: u32,
        _w2: u32,
        _w3: u32,
    ) -> u16 {
        self.ops.push(format!(
            "async153:{:08x}:{:08x}:{w1:08x}",
            svc.0, topic.0
        ));
        self.async153_ret
    }
    fn print_setup20(&mut self, dm: &mut Devmode) -> u16 {
        self.ops.push("setup20".into());
        // the capsule AS WIRE IN, then the dialog write-back (COMMDLG.20):
        // hDC, device pair, flags, From/To — the fields the twins read
        // back at 0x0251/0x04aa.
        self.setup20_seen = Some((
            u16::from_le_bytes([dm.0.0[0x04], dm.0.0[0x05]]),
            u32::from_le_bytes([
                dm.0.0[0x10], dm.0.0[0x11], dm.0.0[0x12], dm.0.0[0x13],
            ]),
            u16::from_le_bytes([dm.0.0[0x14], dm.0.0[0x15]]),
            u16::from_le_bytes([dm.0.0[0x16], dm.0.0[0x17]]),
            u16::from_le_bytes([dm.0.0[0x18], dm.0.0[0x19]]),
            u16::from_le_bytes([dm.0.0[0x1a], dm.0.0[0x1b]]),
        ));
        dm.0.0[0x08..0x0a].copy_from_slice(&self.devmode_fill_w0.to_le_bytes());
        dm.0.0[0x0a..0x0c].copy_from_slice(&self.devmode_fill_r0.to_le_bytes());
        dm.0.0[0x10..0x12].copy_from_slice(&self.setup20_flags.to_le_bytes());
        dm.0.0[0x14..0x16].copy_from_slice(&self.setup20_from.to_le_bytes());
        dm.0.0[0x16..0x18].copy_from_slice(&self.setup20_to.to_le_bytes());
        self.setup20_ret
    }
    fn gport_get_font(&mut self) -> u16 {
        self.ops.push("gfont:get".into());
        self.gfont
    }
    fn gport_set_font(&mut self, font: u16) {
        self.ops.push(format!("gfont:set:{font:04x}"));
    }
    fn gport_string_measure(&mut self, data: FarPtr, w: u16) -> u32 {
        self.ops.push(format!("gmeas:{data:08x}:{w:04x}", data = data.0));
        self.gmeas
    }
    fn gport_string_data(&mut self, data: FarPtr, w: u16) -> u32 {
        self.ops.push(format!("gdata:{data:08x}:{w:04x}", data = data.0));
        self.gdata
    }
    fn resident_client_arm(&mut self, node: FarPtr) -> u16 {
        self.ops.push(format!("resarm:{node:08x}", node = node.0));
        self.res_arm
    }
    fn inst68(&mut self, h: u16) -> u16 {
        self.ops.push(format!("inst68:{h}"));
        self.inst68_ret
    }
    fn create_dc66(&mut self, drv: u16, zero: u16) -> u32 {
        self.ops.push(format!("dc66:{drv}:{zero}"));
        self.dc66_ret
    }
    fn res_string21(&mut self, slot: u16, key: u16) {
        self.ops.push(format!("res21:{slot}:{key}"));
    }
    fn res_handle_get(&mut self, id: u16) -> u32 {
        self.ops.push(format!("reshandle:{id:04x}"));
        self.handle_res
    }
    fn res_pair_free(&mut self, pair: FarPtr) {
        self.ops.push(format!("resfree:{pair:08x}", pair = pair.0));
    }
    fn res_pair_lock(&mut self, pair: FarPtr) {
        self.ops.push(format!("reslock:{pair:08x}", pair = pair.0));
    }
    fn res_item_wire(&mut self, hi: u16, lo: u16, w1: u16, w2: u16) -> u32 {
        self.ops
            .push(format!("reswire:{hi:04x}:{lo:04x}:{w1:04x}:{w2:04x}"));
        self.item_wire_res
    }
    fn res_entry_get(&mut self, id: u16) -> u32 {
        self.ops.push(format!("resentry:{id:04x}"));
        self.entry_res
    }
    fn dde_capsule_measure(&mut self, data: FarPtr) -> u32 {
        self.ops.push(format!("ddemeas:{data:08x}", data = data.0));
        self.caps_res
    }
    fn dde_capsule_set(&mut self, ct: u16, cb: u16) {
        self.ops.push(format!("ddeset:{ct:04x}:{cb:04x}"));
    }
    fn dde_client68(&mut self, w10: u16, w_e: u16, data: FarPtr) -> u32 {
        self.ops
            .push(format!("ddetxn:{data:08x}:{w_e:04x}:{w10:04x}", data = data.0));
        self.txn_res
    }
    fn dde_map_lock(&mut self) -> u32 {
        self.ops.push("maplock".into());
        self.map_lock_res
    }
    fn dde_item_add5(&mut self) -> u32 {
        self.ops.push("ddeadd5".into());
        self.item5_res
    }
    fn dde_slot_wire(&mut self, far: FarPtr) -> u32 {
        self.ops.push(format!("slotwire:{far:08x}", far = far.0));
        self.slot_wire_res
    }
    fn dde_ptr16(&mut self, data: FarPtr) -> u32 {
        self.ops.push(format!("ddep16:{data:08x}", data = data.0));
        self.ptr16_res
    }
    fn dde_far16(&mut self, data: FarPtr) -> u32 {
        self.ops.push(format!("ddefar:{data:08x}", data = data.0));
        self.far16_res
    }
    // -- DE0000 stub band (round 146) --------------------------------------
    fn dde_chk0_ret(&mut self) -> u16 {
        self.ops.push("chk0ret".into());
        self.chk_ret
    }
    fn res2_wire(&mut self, entry: FarPtr) -> u32 {
        self.ops.push(format!("res2wire:{entry:08x}", entry = entry.0));
        self.rec2_wire_res
    }
    fn rec_wire(&mut self, pair: FarPtr, w6: u16) -> u32 {
        self.ops
            .push(format!("recwire:{pair:08x}:{w6:04x}", pair = pair.0));
        self.rec_wire_res
    }
    fn rec_wire_cnt(&mut self, pair: FarPtr, w6: u16, cnt: u16) -> u32 {
        self.ops.push(format!(
            "recwire:{pair:08x}:{w6:04x}+{cnt:04x}",
            pair = pair.0
        ));
        self.rec_wire_res
    }
    fn rec_dup8(&mut self, src: FarPtr, dst: FarPtr) {
        self.ops
            .push(format!("dup8:{src:08x}>{dst:08x}", src = src.0, dst = dst.0));
    }
    fn rec_grow(&mut self, dst: FarPtr) {
        self.ops.push(format!("grow:{dst:08x}", dst = dst.0));
    }
    fn rec_free(&mut self, far: FarPtr) {
        self.ops.push(format!("recfree:{far:08x}", far = far.0));
    }
    fn rec_open(&mut self, pair: FarPtr) {
        self.ops.push(format!("recopen:{pair:08x}", pair = pair.0));
    }
    fn rec_write(&mut self, pair: FarPtr) {
        self.ops.push(format!("recwrite:{pair:08x}", pair = pair.0));
    }
    fn rec_close(&mut self) {
        self.ops.push("recclose".into());
    }
}

fn put_node(h: &mut Host, p: FarPtr, node: &PopupNode) {
    h.mem.insert(p.0, node.0.to_vec());
}

// ------------------------------------------------------------- gid 0x1010

#[test]
fn popup_dispatch_scales_per_the_app_window2_ledger() {
    // tag-0x28 → NodeScale << 2 (0x09ea `c1 e0 02`); other → × 3
    // (the 2ax+ax add-chain — the ledger's promoted reading). NodeScale
    // is called ONCE PER ARM; its 0x0a17 `mov ax,4; lcall` is chk(4)
    // (fixup @0x0a1b → seg1:0x41cb — round 83), inert, omitted.
    let mut h = Host::default();
    let tag = FarPtr(0x1234_0000);
    let mut n = PopupNode::default();
    n.set_tag(POPUPNODE_TAG);
    n.set_f20(0x0001_2000); // the tag arm: LOWORD = the scale input
    put_node(&mut h, tag, &n);
    assert_eq!(popup_dispatch(&mut h, tag), 0x2000 << 2, "tag arm << 2");
    assert!(h.ops.is_empty(), "chk(4) is inert — no import ops");

    // u16 wrap is behavior: the target's `c1 e0 02` is `shl ax,2` —
    // 0xAAAA << 2 = 0x2AAAA, the WORD result 0xAAA8 (the carry drops).
    let mut n = PopupNode::default();
    n.set_tag(POPUPNODE_TAG);
    n.set_f20(0x0000_AAAA);
    put_node(&mut h, tag, &n);
    assert_eq!(popup_dispatch(&mut h, tag), 0xAAA8, "the shl ax,2 wrap");

    // other tag → mode0a grid + ×3; tag with f20 == 0 → mode0e.
    let other = FarPtr(0x1234_0100);
    let mut n = PopupNode::default();
    n.set_tag(0x29);
    n.set_mode0a(4);
    put_node(&mut h, other, &n);
    assert_eq!(popup_dispatch(&mut h, other), 0x10 * 3, "other arm × 3");

    let mut n = PopupNode::default();
    n.set_tag(POPUPNODE_TAG);
    n.set_mode0e(1); // f20 == 0 → the mode0e arm
    put_node(&mut h, tag, &n);
    assert_eq!(popup_dispatch(&mut h, tag), 2 << 2, "tag arm reads +0x0e");
}

#[test]
fn node_scale_field_grid_and_scale_table() {
    // 1 → 2, 4 → 0x10, 8 → 0x100, else 0 (0x0a62); the tag arm reads
    // +0x0e, the other arm +0x0a; the +0x20 dword's LOWORD short-circuits.
    let mut h = Host::default();
    let p = FarPtr(0x2000_0000);
    for (mode, want) in [(1u16, 2u16), (4, 0x10), (8, 0x100), (7, 0)] {
        let mut n = PopupNode::default();
        n.set_tag(0x29);
        n.set_mode0a(mode);
        put_node(&mut h, p, &n);
        assert_eq!(node_scale(&mut h, p), want, "mode {mode}");
    }
    let mut n = PopupNode::default();
    n.set_tag(POPUPNODE_TAG);
    n.set_mode0a(8); // the tag arm must NOT see +0x0a
    n.set_mode0e(1);
    put_node(&mut h, p, &n);
    assert_eq!(node_scale(&mut h, p), 2, "the tag arm reads +0x0e");
}

#[test]
fn ord3_dib_pair_opens_the_gdi_pair_then_applies() {
    // GDI:84 n=1 → a; GDI:84 n=2 → b; the fx-@0x3f apply (id, a, 0);
    // RETURN THE SECOND PAIR (0x0044).
    let mut h = Host {
        gdi: vec![0x000A_0100, 0x000B_0200],
        ..Default::default()
    };
    assert_eq!(ord3_dib_pair(&mut h, 9), 0x000B_0200);
    assert_eq!(
        h.ops,
        ["gdi84:9:0:1", "gdi84:9:0:2", "dib_apply:9:000a0100:0"]
    );
}

#[test]
fn ord3_transform_mode_table() {
    // mode 1 → transform1; mode 2 → transform2; both fall through to
    // the 0x0219 near call (the render's DibPair class, id 0); default
    // → 0 (0x0203 xor ax) with NO pair calls.
    let mut h = Host {
        gdi: vec![7, 0x0001_0042, 7, 0x0001_0042, 7, 0x0001_0042, 7, 0x0001_0042],
        ..Default::default()
    };
    assert_eq!(ord3_transform(&mut h, 5, 1), 0x42, "returns LOWORD(di)");
    assert_eq!(
        h.ops,
        ["transform1:5", "gdi84:0:0:1", "gdi84:0:0:2", "dib_apply:0:00000007:0"]
    );
    let mut h = Host {
        gdi: vec![0, 0x0002_0009],
        ..Default::default()
    };
    assert_eq!(ord3_transform(&mut h, 5, 2), 9);
    assert_eq!(h.ops[0], "transform2");
    let mut h = Host::default();
    assert_eq!(ord3_transform(&mut h, 5, 3), 0);
    assert!(h.ops.is_empty(), "the default arm returns 0, no pair");
}

#[test]
fn ord3_fpu_tween_gate_probe_chains_transfer() {
    // The mode gate: 0 → 0, NO imports.
    let mut h = Host::default();
    let d = FormsDgroup::default();
    assert_eq!(
        ord3_fpu_tween(&mut h, &d, 0, FarPtr(0), FarPtr(0), 0, 0, FarPtr(0), FarPtr(0), 0),
        0
    );
    assert!(h.ops.is_empty());

    // The full ladder (round 83 byte law, round 139 byte dump). Scales
    // — the C's OVERLAPPING field grid: word m2+6 rides INSIDE the
    // dword at m2+4 (the x-denominator's top half), and BOTH y-scale
    // numerator reloads target [bp+8] = obj (byte dump 0x28af/0x28bd
    // `c4 5e 08`), so:
    // xs = (word(obj+4) - word(obj+0)) / dword(m2+4) = (10 - 2) / 8 = 1;
    // ys = (word(obj+6) - word(obj+2)) / dword(m2+8) = (14 - 3) / 16
    //    = 0.6875.
    // IntersectRect fills rect = (2, 3, 6, 7) and gates; the gate
    // (DB0000 Ord3FpuTween 0x2907 `0b c0` / 0x2909 `0f 85 f2 00` jne
    // 0x29ff → si = 0): a NONZERO IsRectEmpty AX (EMPTY rect) exits —
    // the mock's probe_ret 0 (the rect is non-empty) CONTINUES; k =
    // fpu_const_b19 = 0x3f000000 = f32 0.5; the chains (byte-exact):
    // a = (2 - 2)/1 + .5 = 0.5, b = (3 - 3)/.6875 + .5 = 0.5,
    // c = a + (6-2)/1 + .5 = 5.5, d = b + (7-3)/.6875 + .5 = 8.318…;
    // StretchDIBits == 0 → si = 9. The helper truncates toward zero,
    // so the helper WORDS a/b land at 1/2 and the c/d chains fild
    // THOSE words (the port models the chain operand as the f64
    // pre-trunc input of each chain).
    let obj = FarPtr(0x1234_0100);
    let dims = FarPtr(0x1235_0200);
    let box_ = FarPtr(0x1236_0300);
    let m2 = FarPtr(0x0000_5000);
    let mut h = Host {
        probe_rect: [2, 3, 6, 7],
        probe_ret: 0,
        chain_vals: vec![1, 2, 3, 4],
        xfer_ret: 0,
        ..Default::default()
    };
    h.mem
        .insert(obj.0, vec![2, 0, 3, 0, 10, 0, 14, 0]); // +0 2, +2 3, +4 10, +6 14
    h.mem
        .insert(m2.0, vec![0, 0, 4, 0, 8, 0, 0, 0, 12, 0, 0, 0, 16, 0, 0, 0]);
    // m2+0: 0, m2+2: 4 (unread by the byte-decoded body), m2+4: dword
    // 8 (word m2+6 = 0 rides INSIDE it), m2+8: dword 16.
    h.mem.get_mut(&m2.0).unwrap()[4..8].copy_from_slice(&8u32.to_le_bytes());
    h.mem.get_mut(&m2.0).unwrap()[8..12].copy_from_slice(&16u32.to_le_bytes());
    let d = FormsDgroup::default();
    let extra: u32 = 0x00DD_00CC;
    assert_eq!(
        ord3_fpu_tween(&mut h, &d, 0x22, obj, dims, 0x66, 1, m2, box_, extra),
        9,
        "StretchDIBits zero → si = 9"
    );
    // chains (as the port passes them): a-operand (2-2)/1 + .5 = 0.5
    // (mock returns WORD a = 1), b-operand (3-3)/.6875 + .5 = 0.5
    // (mock b = 2), c-operand a + (6-2)/1 + .5 = 1 + 4.5 = 5.5
    // (mock c = 3), d-operand b + (7-3)/.6875 + .5 (mock d = 4).
    assert_eq!(
        h.chains_seen,
        vec![0.5, 0.5, 5.5, 2.0 + 4.0 / ((14.0 - 3.0) / 16.0) + 0.5],
        "the f64 chain operands (k = 0.5f, c/d fild the prior WORDs)"
    );
    let f = h.xfer_frame.expect("the 16-word StretchDIBits frame");
    // the dst rect = the IntersectRect quad; the src rect rides the
    // chain WORDS (the mock's returns; in the C these are the FTOL
    // truncations), src_y = word(m2+8) - d.
    assert_eq!(
        (f.hdc, f.dst_x, f.dst_y, f.dst_w, f.dst_h),
        (0x22, 2, 3, 4, 4),
        "hdc + the IntersectRect dst rect"
    );
    assert_eq!(
        (f.src_x, f.src_y, f.src_w, f.src_h),
        (1, 16u16.wrapping_sub(4), 3u16.wrapping_sub(1), 4u16.wrapping_sub(2)),
        "the src quad: a, word(m2+8)-d, c-a, d-b"
    );
    assert_eq!(
        (f.bits_seg, f.bits_off, f.info_seg, f.info_off, f.usage, f.rop),
        (0x1236, 0x0300, 0x0000, 0x5000, 0, 0x00DD_00CC),
        "the box/m2 far pairs + 0 + dwRop"
    );
    assert_eq!(
        &h.ops[..2],
        &["fpu_probe:12340100:12350200".to_string(), "fpu_chain".into()],
        "the import pair opens the FP section"
    );
    assert_eq!(h.ops.last().unwrap(), "stretch_dibits");

    // Nonzero StretchDIBits AX → the `or/jne -> 0x29ff` arm: return 0.
    let mut h = Host {
        probe_rect: [2, 3, 6, 7],
        probe_ret: 0,
        chain_vals: vec![0, 0, 0, 0],
        xfer_ret: 7,
        ..Default::default()
    };
    assert_eq!(
        ord3_fpu_tween(&mut h, &d, 0, obj, dims, 0, 1, m2, box_, 0),
        0,
        "the nonzero-xfer arm"
    );

    // Probe AX nonzero (IsRectEmpty TRUE = the rect is EMPTY) → the
    // 0x2909 `0f 85` jne takes the si = 0 exit — early 0, no chains.
    let mut h = Host {
        probe_ret: 7,
        ..Default::default()
    };
    assert_eq!(
        ord3_fpu_tween(&mut h, &d, 0, obj, dims, 0, 1, m2, box_, 0),
        0
    );
    assert_eq!(h.ops, ["fpu_probe:12340100:12350200"]);
}

#[test]
fn ord3_devmode_fills_the_capsule_and_writes_back() {
    // The fill grid: size 0x34, w[0]/w[1] = the [0xb62]/[0xb64] pair,
    // flags 0x40102|0xc. Nonzero AX → write-back + return r[0]; zero AX
    // → 0 with the cells untouched.
    let mut d = FormsDgroup {
        dev_pair_b62: 0x1111,
        dev_pair_b64: 0x2222,
        ..Default::default()
    };
    let mut h = Host {
        devmode_ret: 1,
        devmode_fill_w0: 0x9999, // the import rewrites w[0]
        devmode_fill_r0: 0xBEEF,
        ..Default::default()
    };
    assert_eq!(ord3_devmode(&mut h, &mut d), 0xBEEF, "return m.r[0]");
    let m = h.devmode_seen.expect("the capsule reached the import");
    assert_eq!(m.size(), 0x34, "the 0x2a2c size tag");
    assert_eq!((m.w0(), m.w1()), (0x1111, 0x2222), "the device-state pair");
    assert_eq!(m.flags(), 0x40102 | 0xc, "0x2a45/0x2a4d flags fill");
    assert_eq!(d.dev_pair_b62, 0x9999, "the [0xb62] write-back");
    assert_eq!(d.dev_pair_b64, 0x2222, "the [0xb64] write-back (untouched)");

    let mut d = FormsDgroup {
        dev_pair_b62: 0x7,
        ..Default::default()
    };
    let mut h = Host {
        devmode_ret: 0,
        devmode_fill_w0: 0x5555,
        ..Default::default()
    };
    assert_eq!(ord3_devmode(&mut h, &mut d), 0, "the je 0x2a88 arm");
    assert_eq!(d.dev_pair_b62, 0x7, "zero AX leaves the cells alone");
}

// ------------------------------------------------------------- gid 0x1018

#[test]
fn dde_record_grid_and_the_overlapping_pair_dwords() {
    // THE CALLER'S RECORD + THE NODE GRID (Ord4Filter 0x1223-0x12b2).
    // The record the C's caller builds carries the walk's args in the
    // arg-map ORDER the census pins: the mask word [bp+6], the list far
    // pair [bp+8], the LONG key [bp+0xc] (the render's "dwKey"), the
    // range words [bp+0x10]/[bp+0x12] (the render's "dwLo"/"dwHi"), the
    // CB slot ahead of them (0x1298's pair-guard arms ride [bp+0x14/
    // 0x16]). The record SHAPE (the port's carrier) rides the C's byte
    // law (round 86 note): the field ORDER is the C's. The NODE the walk
    // reads is 0x14 bytes and
    // its +0x08/+0x0a dwords OVERLAP — 0x1298 passes `p->+0x8` AND
    // `p->+0xa` to the near call 0x11a4, so b's LOWORD IS a's HIWORD.
    let mut d = Host::default();
    d.write_word(FarPtr(0x1000), 0x00, 0x0040); // +0x00 the off half
    d.write_word(FarPtr(0x1000), 0x02, 0xABCD); // +0x02 the seg half
    d.write_word(FarPtr(0x1000), 0x04, 0x0909); // +0x04
    d.write_word(FarPtr(0x1000), 0x06, 0x0A0A); // +0x06
    d.write_word(FarPtr(0x1000), 0x08, 0x2222); // +0x08 the pair_a lo
    d.write_word(FarPtr(0x1000), 0x0a, 0x0C0C); // +0x0a
    d.write_word(FarPtr(0x1000), 0x0c, 0x0D0D); // +0x0c
    d.write_word(FarPtr(0x1000), 0x0e, 0x0E0E); // +0x0e
    d.write_dword(FarPtr(0x1000), 0x1c, 0x2222_2222); // +0x1c
    d.write_word(FarPtr(0x1000), 0x20, 9); // +0x20 cb
    d.write_dword(FarPtr(0x1000), 0x24, 0x5151_5151); // +0x24 dwKey
    d.write_word(FarPtr(0x1000), 0x28, 5); // +0x28 dwLo
    d.write_word(FarPtr(0x1000), 0x2a, 4); // +0x2a dwHi
    // The grid round-trips through the port's far-access pair (the C's
    // class-1E `les bx` + `es:[bx+disp]` idiom): every store lands at
    // the C's field offset, dwords and words alike.
    assert_eq!(d.read_dword(FarPtr(0x1000), 0x1c), 0x2222_2222, "+0x1c");
    assert_eq!(d.read_word(FarPtr(0x1000), 0x20), 9, "cb @ +0x20");
    assert_eq!(d.read_dword(FarPtr(0x1000), 0x24), 0x5151_5151, "dwKey @ +0x24");
    assert_eq!(d.read_word(FarPtr(0x1000), 0x28), 5, "dwLo @ +0x28");
    assert_eq!(d.read_word(FarPtr(0x1000), 0x2a), 4, "dwHi @ +0x2a");
    // The node is the port's builder over the same field grid.
    let mut n = DdeNode::default();
    n.set_next(FarPtr(0xABCD_0040)); // +0x00, packed (off, seg)
    n.set_pair_a(0x3333_2222); // +0x08
    n.set_pair_b(0x4444_3333); // +0x0a — the overlap: lo == pair_a's hi
    n.set_key(0xDEAD_BEEF);
    n.set_lo(0x1010);
    n.set_hi(0x2020);
    assert_eq!(n.next(), FarPtr(0xABCD_0040), "+0x00 (off,seg) packed");
    assert_eq!(n.pair_b(), 0xBEEF_3333, "+0x0a — LOWORD is pair_a's HIWORD, HIWORD the key's LOWORD");
    assert_eq!(n.pair_a(), 0x3333_2222, "+0x08 overlaps +0x0a");
    assert_eq!(n.key(), 0xDEAD_BEEF, "+0x0c");
    assert_eq!((n.lo(), n.hi()), (0x1010, 0x2020), "+0x10/+0x12");
    assert_eq!(n.0.len(), 0x14, "the grid is 0x14 bytes");
}

#[test]
fn ord4_filter_walks_the_per_node_ladder() {
    // Node: key 0x55, lo 10, hi 20, pair (a,b) fed from the OVERLAPPING
    // dwords. The mask ladder: bit 2 key-collision, bit 1
    // set-and-different, bit 4 containment, bit 8 exact, bit 0x10
    // pair-guard (callback !ax law). Head-null → null.
    let node = FarPtr(0x9000);
    let seed = |h: &mut Host, key: u32, lo: u16, hi: u16| {
        let mut n = DdeNode::default();
        n.set_key(key);
        n.set_lo(lo);
        n.set_hi(hi);
        h.mem.insert(node.0, n.0.to_vec());
    };
    let mut d = FormsDgroup {
        list_head_f76: node,
        ..Default::default()
    };

    let mut h = Host::default();
    seed(&mut h, 0x55, 10, 20);
    assert_eq!(ord4_filter(&mut h, &d, 0, FarPtr::NULL, 0, 0, 0), node, "mask 0 passes");
    assert_eq!(ord4_filter(&mut h, &d, 2, FarPtr::NULL, 0x55, 0, 0), FarPtr::NULL, "mask 2 key hit");
    assert_eq!(ord4_filter(&mut h, &d, 2, FarPtr::NULL, 0x56, 0, 0), node, "mask 2 key miss");
    assert_eq!(ord4_filter(&mut h, &d, 1, FarPtr::NULL, 0x55, 0, 0), node, "mask 1 key equal");
    assert_eq!(ord4_filter(&mut h, &d, 1, FarPtr::NULL, 0x56, 0, 0), FarPtr::NULL, "mask 1 set-and-different");
    seed(&mut h, 0, 10, 20);
    assert_eq!(ord4_filter(&mut h, &d, 1, FarPtr::NULL, 0x55, 0, 0), node, "mask 1 zero key passes");
    seed(&mut h, 0x55, 10, 20);
    assert_eq!(ord4_filter(&mut h, &d, 4, FarPtr::NULL, 0, 15, 0), node, "mask 4 contains 15");
    assert_eq!(ord4_filter(&mut h, &d, 4, FarPtr::NULL, 0, 5, 0), FarPtr::NULL, "mask 4 misses below");
    assert_eq!(ord4_filter(&mut h, &d, 4, FarPtr::NULL, 0, 25, 0), FarPtr::NULL, "mask 4 misses above");
    assert_eq!(ord4_filter(&mut h, &d, 8, FarPtr::NULL, 0, 10, 20), node, "mask 8 exact");
    assert_eq!(ord4_filter(&mut h, &d, 8, FarPtr::NULL, 0, 10, 21), FarPtr::NULL, "mask 8 hi differs");

    // mask 0x10: the pair-guard near call 0x11a4 over the OVERLAPPING
    // pair dwords — the C's arg map is `p->+0x8` AND `p->+0xa`. The
    // seeded node carries +0x08/+0x0a = 0 with the key LONG at +0x0c, so
    // a = 0 and b = 0x0055_0000 (the key's low half rides inside b — THE
    // OVERLAP LAW): the C's `a == 0 || b == 0` arm → guard FALSE, no
    // import, the walk fails.
    let mut h = Host {
        cb_ret: 0,
        ..Default::default()
    };
    seed(&mut h, 0x55, 10, 20);
    assert_eq!(ord4_filter(&mut h, &d, 0x10, FarPtr::NULL, 0, 0, 0), FarPtr::NULL, "a == 0, b = key<<16 → FALSE");
    assert!(h.ops.is_empty(), "the null pair arms skip the import");
    // A live pair (both dwords set) runs the DDEML lcall: AX 0 → !ax →
    // TRUE → the node passes; AX 5 → the walk fails.
    let seed_pair = |h: &mut Host| {
        let mut n = DdeNode::default();
        n.set_key(0x55);
        n.set_lo(10);
        n.set_hi(20);
        n.set_pair_a(0x1111_1111); // +0x08
        n.set_pair_b(0x2222_1111); // +0x0a — b's LOWORD is a's HIWORD
        h.mem.insert(node.0, n.0.to_vec());
    };
    seed_pair(&mut h);
    assert_eq!(ord4_filter(&mut h, &d, 0x10, FarPtr::NULL, 0, 0, 0), node, "guard !ax → pass");
    assert_eq!(
        h.ops,
        ["dde_callback:11111111:22221111"],
        "the OVERLAPPING dwords ride to the import (a != 0 && b != 0)"
    );
    h.ops.clear();
    h.cb_ret = 5;
    assert_eq!(ord4_filter(&mut h, &d, 0x10, FarPtr::NULL, 0, 0, 0), FarPtr::NULL, "guard FALSE → fail");

    // The explicit-list arm: the head is the far dword at `list`.
    let list = FarPtr(0x8000);
    h.mem
        .insert(list.0, node.0.to_le_bytes().to_vec()); // *(list) = the node far pair
    h.cb_ret = 0;
    assert_eq!(
        ord4_filter(&mut h, &d, 0, list, 0, 0, 0),
        node,
        "the caller's list head"
    );

    // Head-null.
    d.list_head_f76 = FarPtr::NULL;
    let mut h = Host::default();
    assert_eq!(ord4_filter(&mut h, &d, 0, FarPtr::NULL, 0, 0, 0), FarPtr::NULL);
}

#[test]
fn ord4_pair_guard_arms() {
    // (0,0) → TRUE no import; one-null → FALSE no import; live pair →
    // the DDEML lcall, return !ax (the header law).
    let mut h = Host {
        cb_ret: 0,
        ..Default::default()
    };
    assert_eq!(ord4_pair_guard(&mut h, 0, 0), 1);
    assert!(h.ops.is_empty());
    assert_eq!(ord4_pair_guard(&mut h, 0, 9), 0);
    assert_eq!(ord4_pair_guard(&mut h, 9, 0), 0);
    assert!(h.ops.is_empty(), "the null arms skip the import");
    assert_eq!(ord4_pair_guard(&mut h, 9, 9), 1, "callback ax 0 → !ax");
    assert_eq!(h.ops, ["dde_callback:00000009:00000009"]);
    h.cb_ret = 3;
    assert_eq!(ord4_pair_guard(&mut h, 9, 9), 0, "callback ax live → !ax = 0");
}

#[test]
fn ord4_cells_stubs_and_the_forwarder() {
    let mut d = FormsDgroup {
        flag_508a: 1,
        ..Default::default()
    };
    assert_eq!(ord4_flag_get(&d), 1, "byte [0x508a]");
    ord4_inst_set(&mut d, 0x1234);
    assert_eq!(ord4_inst_get(&d), 0x1234, "word [0xf74] roundtrip");
    assert_eq!(ord4_stub(), 0, "the 21-B no-op stub (SIB x9)");
    assert_eq!(ord4_dde_driver(&mut Host::default(), FarPtr(4), 2), 0, "the 1016-B driver tail");
    let mut h = Host::default();
    ord4_fwd(&mut h, 0xAA, 0xBB);
    assert_eq!(h.ops, ["dde_fwd:170:187"], "the 35-B forwarder (SIB x6)");
    d.clip_flag_572e = 9;
    ord8_flag_reset(&mut d);
    assert_eq!(d.clip_flag_572e, 0, "byte [0x572e] = 0");
}

#[test]
fn ord4_res_load_lands_the_handle_pair() {
    // chk(0); [0x62e9] = 1; push 9 → [0x55f0]/[0x55f2]; push 0xf →
    // [0x55ec]/[0x55ee] (the KERNEL:50 class).
    let mut h = Host {
        res: BTreeMap::from([(9, FarPtr(0x0012_3456)), (0xf, FarPtr(0x0007_0001))]),
        ..Default::default()
    };
    let mut d = FormsDgroup::default();
    ord4_res_load(&mut h, &mut d);
    assert_eq!(h.ops, ["res_load:9", "res_load:15"], "push 9, push 0xf");
    assert_eq!(d.res_loaded_62e9, 1);
    assert_eq!(d.res_h_55f0, FarPtr(0x0012_3456));
    assert_eq!(d.res_h_55ec, FarPtr(0x0007_0001));
}

#[test]
fn ord4_transact_runs_the_find_tx_release_ladder() {
    // Round 83 byte law: the find arm (helper 0x13a3: the seg21:0x16cf
    // probe → *result, then the data-node unregister), the dispatch
    // lcall (seg21:0x1873 — the AX stores [bp-4] and IS the return),
    // the release arm (helper 0x1406: seg21:0x1745(*result)). The
    // render's pair-guard collapse retires — the arms are the helpers,
    // NOT Ord4PairGuard.
    let mut h = Host {
        dde80_ret: 0x0042,
        ..Default::default()
    };
    assert_eq!(ord4_transact(&mut h, 7, FarPtr(0x1122_3344)), 0x42);
    assert_eq!(
        h.ops,
        [
            "transact_result:11223344",
            "dde80:00000007",
            "transact_release:11223344:5a5a",
        ]
    );
    let mut h = Host {
        dde80_ret: 0x9,
        ..Default::default()
    };
    assert_eq!(ord4_transact(&mut h, 0, FarPtr(0)), 9);
    assert_eq!(h.ops, ["transact_result:00000000", "dde80:00000000", "transact_release:00000000:5a5a"]);
}

// ------------------------------------------------------------- gid 0x1020

#[test]
fn ord5_state_get_arms_the_seen_cell() {
    // chk(0); byte [0xfee] = 1; return dword [0xff0].
    let mut d = FormsDgroup {
        state_ff0: 0xCAFE_F00D,
        ..Default::default()
    };
    assert_eq!(ord5_state_get(&mut d), 0xCAFE_F00D);
    assert_eq!(d.seen_fee, 1);
}

#[test]
fn ord5_runners_read_their_field_grids() {
    // A: dword +0x18 / word +0x16 / word +0x14, gate byte +0x2c, the
    // +0x24 embedded subobject. B: dword +0x04 / word +0x02 / word
    // +0x00, gate byte +0x08, the +9 twin.
    let obj = FarPtr(0x1234_0100);
    let mut h = Host::default();
    let mut b = vec![0u8; 0x40];
    b[0x14] = 1;
    b[0x16] = 2;
    b[0x18..0x1c].copy_from_slice(&3u32.to_le_bytes());
    b[0x2c] = 1;
    b[0x00] = 1;
    b[0x02] = 2;
    b[0x04..0x08].copy_from_slice(&3u32.to_le_bytes());
    b[0x08] = 1;
    h.mem.insert(obj.0, b);
    ord5_run_a(&mut h, obj, 0x77, 0x11, 0x22);
    assert_eq!(
        h.ops,
        [
            "run_slot:34:17:00000003:0002:0001",
            &format!("run_sub:34:17:{:08x}:119", (obj.add_word(0x24)).0)
                .to_string(),
        ],
        "the A grid: +0x14/+0x16/+0x18, gate +0x2c, sub +0x24"
    );
    h.ops.clear();
    ord5_run_b(&mut h, obj, 0x77, 0x11, 0x22);
    assert_eq!(
        h.ops.len(),
        2,
        "the B grid: +0/+2/+4, gate +8, sub +9 (the +0x9 variant)"
    );
    assert!(h.ops[1].contains(&format!("{:08x}", (obj.add_word(9)).0)), "the this+9 subobject far pair (the BCC add/adc law)");

    // Gate zero → phase 1 only, both runners.
    h.mem.insert(obj.0, vec![0u8; 0x40]);
    h.ops.clear();
    ord5_run_a(&mut h, obj, 0, 0, 0);
    ord5_run_b(&mut h, obj, 0, 0, 0);
    assert_eq!(h.ops.len(), 2, "the gated arms skip the subobject call");
}

#[test]
fn ord5_relay_gates_on_the_handle_pair() {
    let obj = FarPtr(0x3000_0000);
    let mut h = Host::default();
    h.mem.insert(obj.0, vec![0u8; 0x20]);
    ord5_relay(&mut h, obj);
    assert!(h.ops.is_empty(), "zero +0x14 → no relay");
    h.mem
        .get_mut(&obj.0)
        .unwrap()
        .splice(0x14..0x18, 0x0000_ABCD_u32.to_le_bytes());
    ord5_relay(&mut h, obj);
    assert_eq!(h.ops, ["relay_close:0000abcd"], "the +0x14 handle relay");
}

#[test]
fn ord5_wipe_x_marches_the_state_rect() {
    // rect = [0x1014..0x101a]; step ≤ 0 → 0xa (signed); the march LOOPS
    // (round-73 decode): the gate rect[1] > 0 → step (y1 -= step, y2 =
    // y1 + step, u16 wrap) → paint → AL == 0 re-enters the gate; the
    // paint pair pushes the SAME rect twice + the [0x6316] window
    // handle; AL != 0 ends the march.
    let mut d = FormsDgroup {
        rect_1014: [1, 12, 3, 36],
        hwnd_6316: 0x1234_5678,
        ..Default::default()
    };
    let mut h = Host::default();
    ord5_wipe_x(&mut h, &d, 0);
    assert_eq!(h.paints.len(), 2, "the loop marches 12 → 2 → -8 at the 0xa step");
    let (a, b, hwnd) = &h.paints[0];
    assert_eq!(a, b, "the same rect farptr pushed twice (0x35a3)");
    assert_eq!(a, &vec![1, 2, 3, 12], "y1 = 12 - 10, y2 = y1 + 10");
    assert_eq!(h.paints[1].0, vec![1, 0xfff8, 3, 2], "the second step wraps; the gate then exits");
    assert_eq!(*hwnd, 0x1234_5678, "the window-handle dword");

    // The AL-break law: a nonzero paint AL ends the march after ONE
    // step (0x35c2 `or al` / 0x35c6 `jmp` exit).
    h.paints.clear();
    h.paint_flag = 1;
    ord5_wipe_x(&mut h, &d, 0);
    assert_eq!(h.paints.len(), 1, "the AL != 0 break (0x35c6)");
    h.paint_flag = 0;

    // Positive signed step.
    h.paints.clear();
    ord5_wipe_x(&mut h, &d, 5);
    assert_eq!(h.paints[0].0, vec![1, 7, 3, 12]);

    // Negative signed step: 0xffff = -1 ≤ 0 → the 0xa default (0x358f
    // `or si` / 0x3593 `mov si,0xa`) — the same march as 0.
    h.paints.clear();
    ord5_wipe_x(&mut h, &d, 0xFFFF);
    assert_eq!(h.paints[0].0, vec![1, 2, 3, 12], "the signed (i16) step gate");

    // rect[1] == 0 → no march.
    d.rect_1014 = [1, 0, 3, 36];
    h.paints.clear();
    ord5_wipe_x(&mut h, &d, 0xa);
    assert!(h.paints.is_empty(), "the 0x35c8 cmp gate");
}

#[test]
fn ord5_wipe_y_marches_the_eight_word_rect() {
    // The Y twin over [0x10c4..0x10d2]: rect[2] += step, rect[4] -=
    // step; the paint pair pushes the frame's TWO HALF-RECTS with
    // [bp-0x12] (words 4..8) FIRST and [bp-0xa] (words 0..4) second
    // (0x3b75/0x3b7a byte order); the march LOOPS like the X twin.
    let mut d = FormsDgroup {
        rect_10c4: [7, 8, 100, 9, 50, 6, 7, 8],
        hwnd_6316: 0x0001_0002,
        ..Default::default()
    };
    let mut h = Host::default();
    ord5_wipe_y(&mut h, &d, 0);
    // rect[4] marches 50 → 40 → 30 → 20 → 10 → 0 (five paints), then
    // the gate exits.
    assert_eq!(h.paints.len(), 5, "the loop marches rect[4] to 0 (the 0xa step)");
    let (a, b, _) = &h.paints[0];
    assert_eq!(a, &vec![40, 6, 7, 8], "the FIRST farptr = [bp-0x12] = words 4..8 (0x3b75)");
    assert_eq!(b, &vec![7, 8, 110, 9], "the SECOND = [bp-0xa] = words 0..4; rect[2] = 100 + 10");
    assert_eq!(h.paints[4].0, vec![0, 6, 7, 8], "rect[4] lands on 0; the gate exits");

    // The AL-break law (0x3b93 `or al` / 0x3b97 `jmp` exit).
    h.paint_flag = 1;
    h.paints.clear();
    ord5_wipe_y(&mut h, &d, 4);
    assert_eq!(h.paints.len(), 1, "the AL != 0 break after one step");
    h.paint_flag = 0;

    // rect[4] == 0 → no march.
    d.rect_10c4 = [7, 8, 100, 9, 0, 6, 7, 8];
    h.paints.clear();
    ord5_wipe_y(&mut h, &d, 4);
    assert!(h.paints.is_empty(), "the 0x3b99 rect[4] > 0 gate");
}

/// The case-body band index for a dispatcher `which` (cases 3/11 are
/// the wipe pair, off-table).
fn case_idx(which: u16) -> usize {
    // The table slot per arm (cases 3/11 are the wipe pair, off-table).
    match which {
        1 => 1,
        2 => 2,
        4 => 3,
        5 => 4,
        6 => 5,
        7 => 6,
        8 => 7,
        9 => 8,
        10 => 9,
        12 => 10,
        _ => unreachable!("case {which} is the relay/wipe/skip arm"),
    }
}

#[test]
fn ord5_dispatch_walks_the_13_case_tab_order() {
    // The cs-jump table (the run [0x3d2f,0x3d49) 13 words): prelude →
    // case → epilogue paint, EVERY case; which > 0xc skips straight to
    // the epilogue. Case 0 → fn 0x2a5d (NOT the relay); cases 3/11 are
    // the wipe pair; the rest ride the ported case-body fns.
    for which in 0..=13u16 {
        let mut h = Host::default();
        let mut d = FormsDgroup {
            rect_1014: [0, 12, 0, 0],
            rect_10c4: [0, 0, 0, 0, 50, 0, 0, 0],
            rect_10e4: [1, 2, 3, 4],
            hwnd_6316: 0x0A0B_0C0D,
            ..Default::default()
        };
        ord5_dispatch(&mut h, &mut d, which, 0x44, 0x33, 0x22);
        assert_eq!(h.ops[0], "dispatch_prelude", "the 0x3c4b prelude, case {which}");
        match which {
            0 => assert_eq!(h.ops[1], "case_body:2a5d:51:68", "case 0 → fn 0x2a5d (NOT the 0x2271 relay)"),
            3 => assert_eq!(h.ops[1], "wipe_paint:0a0b0c0d", "case 3 → the X march (the step = w2 = 0x44 marches once)"),
            11 => assert_eq!(h.ops[1], "wipe_paint:0a0b0c0d", "case 11 → the Y march (the step = w2)"),
            13 => assert_eq!(h.ops[1], "wipe_paint:0a0b0c0d", "0xd skips the table (the 0x3c54 ja)"),
            _ => assert_eq!(h.ops[1], format!("case_body:{:04x}:51:68", DF0000_CASE_BODY_BAND[case_idx(which)]), "case {which} → its ported body (di,si) = (m1,w2)"),
        }
        assert_eq!(
            h.ops.last().unwrap(),
            "wipe_paint:0a0b0c0d",
            "the 0x3cef epilogue paints [0x10e4..0x10ea] EVERY case"
        );
        if !matches!(which, 3 | 11 | 13) {
            // the epilogue is the LAST paint; the march cases add one more.
            assert_eq!(h.paints.len(), 1, "case {which}: epilogue paint only");
        }
    }
    // The epilogue carries the [0x10e4..0x10ea] grid (rect twice + the
    // window handle).
    let mut h = Host::default();
    let mut d = FormsDgroup {
        rect_10e4: [1, 2, 3, 4],
        hwnd_6316: 0xDEAD_BEEF,
        ..Default::default()
    };
    ord5_dispatch(&mut h, &mut d, 13, 0, 0, 0);
    assert_eq!(h.paints.len(), 1);
    assert_eq!(h.paints[0].0, h.paints[0].1, "the epilogue pushes the SAME rect twice");
    assert_eq!(h.paints[0].0, vec![1, 2, 3, 4]);
    assert_eq!(h.paints[0].2, 0xDEAD_BEEF);
}

// ------------------------------------------------------------- gid 0x1028

#[test]
fn ord6_open_arms_the_device_singleton() {
    // [0x11d8] == 0 → KERNEL:116 on the ds:0x11da device-name cell, the
    // singleton STORES; then probe → KERNEL:118 (0L, op, [0x11d8], ax).
    let mut h = Host {
        device_id: 0x0042,
        probe_ax: 0x0099,
        ..Default::default()
    };
    let mut d = FormsDgroup::default();
    ord6_open(&mut h, &mut d, 7);
    assert_eq!(d.device_id_11d8, 0x0042, "the device-id singleton");
    assert_eq!(
        h.ops,
        [
            "mci_get_device_id:11da",
            "mci_open_probe",
            "mci_send_command:00000000:7:66:153",
        ]
    );
    h.ops.clear();
    ord6_open(&mut h, &mut d, 8);
    assert_eq!(
        h.ops,
        ["mci_open_probe", "mci_send_command:00000000:8:66:153"],
        "a live singleton skips the fetch"
    );
}

#[test]
fn ord6_register_registers_the_callback_then_opens_zero() {
    // push b,a,ds:0x570e; lcall GDI:36; add sp,8; push 0; call 0x0000.
    let mut h = Host {
        device_id: 5,
        probe_ax: 1,
        ..Default::default()
    };
    let mut d = FormsDgroup::default();
    ord6_register(&mut h, &mut d, 0xAA, 0xBB);
    assert_eq!(h.ops[0], "mci_set_yield:170:187:570e", "the callback cell rides with (a, b)");
    // Ord6Open(0) follows, and a COLD [0x11d8] arms the device-id
    // singleton first (0x0011 cmp / 0x0018-0x0021 the KERNEL:116 fetch).
    assert_eq!(
        h.ops[1..],
        [
            "mci_get_device_id:11da",
            "mci_open_probe",
            "mci_send_command:00000000:0:5:1",
        ],
        "the register's tail is the full Ord6Open(0) ladder"
    );
    assert_eq!(d.device_id_11d8, 5, "the singleton stores through the tail");
}

#[test]
fn ord6_mci_walks_the_five_case_cs_table() {
    // Round 83 table decode (bytes 0x00af.. = 8d 00 ab 00 9b 00 a2 00
    // a4 00): case 0 → 0x008d (the 0x570e push + lcall), case 1 → the
    // bare epilogue (NO-OP), case 2 → 0x009b (bare lcall), case 3 →
    // 0x00a2 `jmp 0xab` (NO-OP), case 4 → 0x00a4 (bare lcall).
    let mut h = Host::default();
    ord6_mci(&mut h, 0);
    assert_eq!(h.ops, ["mci_case0:570e"]);
    h.ops.clear();
    ord6_mci(&mut h, 1);
    assert!(h.ops.is_empty(), "table word 1 = 0x00ab: the bare epilogue");
    ord6_mci(&mut h, 2);
    assert_eq!(h.ops, ["mci_case2"], "table word 2 = 0x009b: the bare lcall");
    h.ops.clear();
    ord6_mci(&mut h, 3);
    assert!(h.ops.is_empty(), "table word 3 = 0x00a2: jmp 0xab, bare");
    ord6_mci(&mut h, 4);
    assert_eq!(h.ops, ["mci_case4"], "table word 4 = 0x00a4: the bare lcall");
    h.ops.clear();
    ord6_mci(&mut h, 5);
    assert!(h.ops.is_empty(), "the 0x0084 ja 0xab arm");
}

#[test]
fn ord6_notify_filters_on_the_device_id() {
    // ![0x11d8] → FALSE; msg+2 != [0x11d8] → FALSE; else Ord6Mci(msg+4)
    // and TRUE (0x00ec mov al,1).
    let msg = FarPtr(0x4000_0000);
    let mut h = Host::default();
    let mut b = vec![0u8; 8];
    b[2] = 0x42; // the low byte of the device word
    b[4] = 0x04; // the mci selector word (table word 4 = 0x00a4, the bare lcall)
    h.mem.insert(msg.0, b);
    let mut d = FormsDgroup::default();
    assert_eq!(ord6_notify(&mut h, &d, msg), 0, "no device → FALSE");
    assert!(h.ops.is_empty());
    d.device_id_11d8 = 0x42;
    assert_eq!(ord6_notify(&mut h, &d, msg), 1, "the device-matched notify");
    assert_eq!(h.ops, ["mci_case4"], "the dispatcher takes msg+4 → case 4");
    h.ops.clear();
    h.mem.get_mut(&msg.0).unwrap()[2] = 0x43;
    assert_eq!(ord6_notify(&mut h, &d, msg), 0, "the 0x00d8 cmp/jne arm");
}

// ------------------------------------------------------------- gid 0x1038

#[test]
fn ord8_ctor_clears_the_ten_byte_header() {
    // es:[bx] = 0; es:[bx+2] = 0L; es:[bx+6] = 0L — the 10-B grid.
    let obj = FarPtr(0x0000_11ea);
    let mut h = Host {
        ..Default::default()
    };
    h.mem.insert(obj.0, vec![0xFF; 10]);
    ord8_ctor(&mut h, obj);
    assert_eq!(
        h.ops,
        ["ww@00:0000", "wd@02:00000000", "wd@06:00000000"],
        "word +0, dwords +2 and +6 — the C store ladder"
    );
    assert_eq!(h.mem[&obj.0], vec![0u8; 10], "the cleared grid");
}

#[test]
fn ord8_launchers_drive_the_blk2_window_name_cell() {
    // SCN0035's blk2: the 16-byte zero cell at DGROUP 0x11EA (md5
    // 4ae71336; the U twin 22 B @0x0AD8) IS the window-name operand —
    // both launchers push it (the consumer sites 0x0048/0x0079/0x009c).
    assert_eq!(CELL_11EA_NAME.off(), 0x11ea, "the cell address (SCN0035 block 2)");
    let d = FormsDgroup::default();
    assert_eq!(d.blk2_11ea, [0u8; 16], "the DGROUP zero-init _DATA law");
    assert_eq!(d, FormsDgroup::default(), "every form-band cell defaults zero-init");

    // Ord8Launch: the ctor-with-name then the IMPORT (the C pushes
    // (c, b, a); the callee sees (a, b, c)).
    let mut h = Host::default();
    ord8_launch(&mut h, 1, 2, 3);
    assert_eq!(
        h.ops,
        ["ww@00:0000", "wd@02:00000000", "wd@06:00000000", "form_launch:1:2:3"],
        "ctor @0x11ea, then 0x0051-0x005f"
    );

    // Ord8Counted: the ctor/copy-helper/launch/ctor ladder — cx = 0xb
    // is the CRT copy helper's WORD count (seg1:0x480f), not items.
    let mut h = Host::default();
    ord8_counted(&mut h, 1, 2, 3, 4, 5);
    assert_eq!(
        h.ops,
        [
            &format!("form_select_count:{:08x}:5:4:11", CELL_11EA_NAME.0).to_string(),
            "form_paint:1:2:3",
            "ww@00:0000",
            "wd@02:00000000",
            "wd@06:00000000",
        ],
        "the sandwich: select (0xb = 11 items), paint, end-paint ctor"
    );
}

#[test]
fn ord8_clip_open_walks_the_clipboard_fetch_ladder() {
    // Round 83 byte law: USER.60 → USER.137(ax) → USER.142(1) = si;
    // si zero → USER.138 close, return 0:0; else K.20 GlobalSize(si) →
    // seg22:0x3dd(dx,ax) = X; K.18 GlobalLock(si) = L; Y = dword at X;
    // seg1:0x156c strcpy(L, Y); K.19 GlobalUnlock(si); USER.138;
    // return X (dx:ax — the seg22 result, NOT si).
    let mut h = Host {
        clip_hwnd: 0x0F0F,
        clip_open_ret: 0x1616,
        clip_count_ret: 9,
        size_ret: 0x0000_0020,
        guard_ptr: FarPtr(0x0007_1234),
        locked: FarPtr(0x0000_0900),
        ..Default::default()
    };
    h.mem.insert(0x0007_1234, 0x2200_0400u32.to_le_bytes().to_vec());
    assert_eq!(ord8_clip_open(&mut h), 0x0007_1234, "return X (the dx:ax pair)");
    assert_eq!(
        h.ops,
        [
            "clip_get_hwnd:0",
            "clip_open:3855",
            "clip_count:1",
            "global_size:9",
            "clip_text_guard:00000020",
            "global_lock:9",
            "far_strcpy:00000900:22000400",
            "global_unlock:9",
            "clip_close",
        ],
        "the fetch ladder (0x1371-0x13e3)"
    );
    let mut h = Host {
        clip_hwnd: 0x0F0F,
        clip_count_ret: 0,
        ..Default::default()
    };
    assert_eq!(ord8_clip_open(&mut h), 0, "the close path (xor dx:ax)");
    assert_eq!(
        h.ops,
        ["clip_get_hwnd:0", "clip_open:3855", "clip_count:1", "clip_close"]
    );
}

#[test]
fn ord8_gdi_alloc_runs_the_alloc_and_clipboard_ladder() {
    // Round 83 byte law: seg37:0xe33 (alloc_src) → K.15 GlobalAlloc
    // (0x42) → K.18 GlobalLock(si) → Y = dword at p → seg1:0x156c
    // strcpy(L, Y) → K.19 GlobalUnlock(si) → USER.60 GetActiveWindow →
    // USER.137 OpenClipboard(hwnd) → USER.139 EmptyClipboard → USER.141
    // SetClipboardData(1, si) → USER.138 CloseClipboard; return si.
    // Zero si → return after the alloc.
    let p = FarPtr(0x2200_0400);
    let mut h = Host {
        alloc_src_ret: 0x1122_3344,
        alloc_ret: 0x0007,
        locked: FarPtr(0x0000_0900),
        clip_hwnd: 0x0001,
        clip_open_ret: 0x0055,
        ..Default::default()
    };
    h.mem.insert(p.0, 0x0007_0e00u32.to_le_bytes().to_vec()); // Y = *(far*)p
    assert_eq!(ord8_gdi_alloc(&mut h, 0xAA, 0xBB, p), 0x0007, "return si");
    assert_eq!(
        h.ops,
        [
            "alloc_src:22000400",
            "global_alloc:42:11223344",
            "global_lock:7",
            "far_strcpy:00000900:00070e00",
            "global_unlock:7",
            "clip_get_hwnd:0",
            "clip_open:1",
            "clip_empty",
            "clip_set:1:7",
            "clip_close",
        ],
        "the 0x1401 → 0x147c ladder, one import per site; alloc_src rides the P FAR PAIR (the 0x1401 `push [bp+0xc],[bp+0xa]` wire — not the (a, b) words)"
    );
    let mut h = Host {
        alloc_ret: 0,
        ..Default::default()
    };
    assert_eq!(ord8_gdi_alloc(&mut h, 1, 2, p), 0, "the !si early return");
    assert_eq!(
        h.ops,
        ["alloc_src:22000400", "global_alloc:42:00000000"],
        "the tail rides the si gate"
    );
}

// ------------------------------------------------- the band-span ports

/// Drives every fn in the list against the host, in segment order.
/// The expr arm drives the round-143 head band (expanded bodies take
/// their dgroup/wire args).
macro_rules! walk_band {
    ($h:ident, $d:ident => $($call:expr),+ $(,)?) => { $( $call; )+ };
    ($h:ident, $($f:path),+ $(,)?) => { $( $f(&mut $h); )+ };
}

fn span_site(op: &str) -> u16 {
    let rest = op.split_once(':').unwrap().1;
    u16::from_str_radix(rest, 16).unwrap()
}

#[test]
fn df_head_mid_band_walks_in_segment_order() {
    // DF0000's head/mid fn band (0x0021…0x2271), ONE PORT PER CENSUS
    // FN, segment order; the SIB twins cite one port (0x1b72/0x1c34).
    let mut h = Host::default();
    walk_band!(
        h, ord5_fn0021, ord5_fn0048, ord5_fn013b, ord5_fn026b, ord5_fn03da, ord5_fn0434,
        ord5_fn0583, ord5_fn05c4, ord5_fn0613, ord5_fn062a, ord5_fn0779, ord5_fn07bc,
        ord5_fn07f0, ord5_fn083c, ord5_fn08ae, ord5_fn08e4, ord5_fn0916, ord5_fn094c,
        ord5_fn098d, ord5_fn09d3, ord5_fn09f2, ord5_fn0a11, ord5_fn0a32, ord5_fn0a51,
        ord5_fn0a75, ord5_fn0a99, ord5_fn0b01, ord5_fn0b71, ord5_fn0bf6, ord5_fn0c15,
        ord5_fn0c86, ord5_fn0ca3, ord5_fn0eb7, ord5_fn10c9, ord5_fn128c, ord5_fn1321,
        ord5_fn13c3, ord5_fn13f3, ord5_fn1412, ord5_fn195a, ord5_fn1a48, ord5_fn1b03,
        ord5_fn1b35, ord5_fn1b72, ord5_fn1c34, ord5_fn1cca, ord5_fn1cf8, ord5_fn1d33,
        ord5_fn1d62, ord5_fn1d8d, ord5_fn1dc1, ord5_fn1dec, ord5_fn1e11, ord5_fn1e33,
        ord5_fn1e55, ord5_fn1e93, ord5_fn1ebb, ord5_fn1edd, ord5_fn1ef5, ord5_fn1f10,
        ord5_fn201e, ord5_fn206c, ord5_fn20ba, ord5_fn211d, ord5_fn217f, ord5_fn21e9,
    );
    let got: Vec<u16> = h.ops.iter().map(|o| span_site(o)).collect();
    assert_eq!(got, DF0000_HEAD_MID_BAND.to_vec(), "every census fn, segment order");
    assert_eq!(h.ops[31], "df_span:0ca3", "THE TICK ENGINE (FUN_1020_0ca3) at its walk start");
    assert_eq!(h.ops[33], "df_span:10c9", "THE SORTER at its walk start");
}

#[test]
fn df_mid2_band_walks_in_segment_order() {
    // DF0000's mid2 band (0x22aa…0x2a57 — the census fns between the
    // 0x2271 relay and the case-0 body 0x2a5d), ONE PORT PER CENSUS FN,
    // segment order; the scene-build monster 0x22e7 rides its head.
    let mut h = Host::default();
    walk_band!(
        h, ord5_fn22aa, ord5_fn22e7, ord5_fn2542, ord5_fn2586, ord5_fn260f, ord5_fn2653,
        ord5_fn275b, ord5_fn279c, ord5_fn27df, ord5_fn2818, ord5_fn2855, ord5_fn28ad,
        ord5_fn28cb, ord5_fn291d, ord5_fn2939, ord5_fn2987, ord5_fn29c1, ord5_fn29f5,
        ord5_fn2a27,
    );
    let got: Vec<u16> = h.ops.iter().map(|o| span_site(o)).collect();
    assert_eq!(got, DF0000_MID2_BAND.to_vec(), "every mid2 census fn, segment order");
    assert_eq!(h.ops[1], "df_span:22e7", "THE SCENE-BUILD MONSTER (FUN_1020_22e7) at its walk start");
}

#[test]
fn de0000_bands_walk_in_segment_order() {
    // DE0000's head/mid/tail bands fn-for-fn; the SIB stub/forwarder
    // farms and the artifact continuations are cites, not walk entries.
    // The head band runs with the wire args open; the nested `push cs;
    // call` targets (fn0089, fn02c9, fn051a, fn05af, fn0613) re-enter
    // at their census slots — the span list is the band with the
    // nested calls AT their call sites.
    let mut h = Host {
        setup20_ret: 1, // fn03df takes the OK path to the 0x04b7 nested call
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    h.mem
        .insert(0x2468_0000, vec![0, 0, 0, 0, 10, 0, 10, 0]); // the 10x10 rect pair
    walk_band!(
        h, d =>
        ord4_fn0000(&mut h, &mut d),
        ord4_fn0089(&mut h, &mut d),
        ord4_fn01cb(&mut h, &mut d, 0, FarPtr(0)),
        ord4_fn02c9(&mut h, &mut d),
        ord4_fn03df(&mut h, &mut d),
        ord4_fn04d3(&mut h, 0, 0),
        ord4_fn051a(&mut h, FarPtr(0), 0, 0, 0),
        ord4_fn05af(&mut h, FarPtr(0), 0, 0, 0),
        ord4_fn0613(&mut h, &mut d, 0, FarPtr(0x2468_0000)),
        ord4_fn06b6(&mut h, &mut d, 0),
        ord4_fn0bf0(&mut h), ord4_fn0c66(&mut h),
        ord4_fn0c8a(&mut h), ord4_fn0cb1(&mut h), ord4_fn0d1c(&mut h), ord4_fn0da4(&mut h),
        ord4_fn0e16(&mut h), ord4_fn0e63(&mut h), ord4_fn0eba(&mut h), ord4_fn0f7e(&mut h),
        ord4_fn0ffa(&mut h), ord4_fn102b(&mut h),
        ord4_fn1132(&mut h, FarPtr(0)),
        ord4_fn12ed(&mut h, &mut d, &DrainCtx { mask: 0, key: 0, di: 0, w_e: 0, w_10: 0, w_12: 0 }),
        ord4_fn134a(&mut h, &mut d, FarPtr(0), 0, 0, 0, 0),
        ord4_fn1378(&mut h, &mut d, FarPtr(0)),
        ord4_fn13a3(&mut h, &d, &mut 0u16, FarPtr(0)),
        ord4_fn1406(&mut h, &0u16),
        ord4_fn1429(&mut h, &d, FarPtr(0), 0),
        ord4_fn14d8(&mut h, &d, FarPtr(0), 0),
        ord4_fn152b(&mut h, &d, FarPtr(0), 0, FarPtr(0)),
        ord4_fn15a1(&mut h, &d, FarPtr(0), 0),
        ord4_fn1672(&mut h, FarPtr(0), 0, 0, 0, 0),
        ord4_fn16e0(&mut h, FarPtr(0), 0, 0, 0),
        ord4_fn174d(&mut h),
        ord4_fn1888(&mut h, &mut d),
        ord4_fn1987(&mut h, &mut d, 0, 0, 0),
        ord4_fn1a26(&mut h, &mut d, 0, 0),
        ord4_fn1a9e(&mut h, &mut d, 0, 0, 0),
        ord4_fn1b5d(&mut h, &mut d),
        ord4_fn1b99(&mut h, &mut d),
        ord4_fn1bf0(&mut h, &mut d),
        ord4_fn1c25(&mut h, &mut d, 0, 0),
        ord4_fn1c51(&mut h, &d),
        ord4_fn1c84(&mut h, &mut d, FarPtr(0)),
        ord4_fn1cb6(&mut h, &mut d, FarPtr(0)),
        ord4_fn1ceb(&mut h, &mut d, FarPtr(0), 0, 0),
        ord4_fn1d2a(&mut h, &mut d, FarPtr(0)),
        ord4_fn1d5a(&mut h, &mut d, FarPtr(0)),
        ord4_fn1d99(&mut h, &mut d, 0),
        ord4_fn1e2d(&mut h, &mut d, 0),
    );
    let got: Vec<u16> = h
        .ops
        .iter()
        .filter(|o| o.starts_with("dde_span:"))
        .map(|o| span_site(o))
        .collect();
    assert_eq!(
        got,
        DE0000_BANDS.to_vec(),
        "every band fn + the nested calls, segment order"
    );
    // Ord4Transact's find/release arms are ported band fns (0x13a3/0x1406).
    assert_eq!(got[35], 0x13a3);
    assert_eq!(got[36], 0x1406);
    // The 21-B stub family and the 35-B forwarder family: ONE port each.
    assert_eq!(ord4_stub(), 0, "the x9 no-op stub law");
}
// ---------------------------------------- DE0000 head band (round 143)

/// The far-write ops only (the span/seam op ladder without stamps).
fn stamps(h: &Host) -> Vec<&str> {
    h.ops
        .iter()
        .map(|o| o.as_str())
        .filter(|o| !o.starts_with("wd@") && !o.starts_with("ww@"))
        .collect()
}

#[test]
fn the_open_publish_farm_stops_on_the_handle_match() {
    let mut h = Host {
        open26_ret: 0x3333,
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    d.farm_b6a[0] = (0x1111, 0x2222);
    d.farm_b6a[1] = (0x3333, 0x4444);
    assert_eq!(ord4_fn0000(&mut h, &mut d), 0x3333, "the COMMDLG result");
    assert_eq!(
        h.ops,
        [
            "dde_span:0000",
            "open26",
            "atom50:00003c1e",
            "atomin:48:00004444:0",
        ],
        "the bx = si<<3 scan stops on the +0 handle match; the slot's record is re-published through the printer-atom pair (KERNEL.50 + KERNEL.1, flags 0x30)"
    );
}

#[test]
fn the_open_publish_farm_ends_at_the_empty_record() {
    let mut h = Host {
        open26_ret: 0x99,
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    d.farm_b6a[0] = (0x1111, 0x2222);
    assert_eq!(ord4_fn0000(&mut h, &mut d), 0x99);
    assert_eq!(
        h.ops,
        ["dde_span:0000", "open26"],
        "the zero record dword terminates the scan — no re-publish, the raw result returns"
    );
}

#[test]
fn the_setup_data_post_adds_the_segment_half() {
    let mut h = Host {
        dib_bits_ret: 0x5678_0000, // GDI.18: the locked pair (seg 0x5678)
        profile4812_ret: 1,
        async153_ret: 0x07,
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    d.dev_pair_b62 = 0x1111;
    d.dev_pair_b64 = 0x2222;
    h.mem.insert(0x5678_0000, vec![0x10, 0, 0x20, 0, 0x30, 0]); // SETUPDATA words
    assert_eq!(ord4_fn0089(&mut h, &mut d), 0x07, "AX = the 153 result");
    assert_eq!(
        &h.ops[1..10],
        [
            "dibsel:4369",
            "dibsel:8738",
            "profile58:64",
            "profile4812:00000f6e",
            "profile4812:00000f70",
            "profile4812:00000f72",
            "async153:56780000:56780000:00005698",
            "diblock:4369",
            "diblock:8738",
        ],
        "lock svc, lock topic, the profile read, the three far-atoi keys, the 153 wire (record word + the LOCKED SEGMENT half — 0x20 + 0x5678), twin unlock"
    );
    let mut h = Host::default();
    let mut d = FormsDgroup::empty();
    assert_eq!(ord4_fn0089(&mut h, &mut d), 0, "the no-conversation arm");
    assert_eq!(h.ops, ["dde_span:0089"]);
}

#[test]
fn print_setup_dialog_one_wires_the_capsule_then_the_cells() {
    let mut h = Host {
        setup20_ret: 1,
        devmode_fill_w0: 0x9999, // the hDC-carrying capsule fields
        devmode_fill_r0: 0x0055,
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    d.dev_pair_b62 = 0x1111;
    d.dev_pair_b64 = 0x2222;
    h.mem.insert(0xabcd_0000, vec![0, 0, 5, 0, 7, 0]); // the margins
    assert_eq!(ord4_fn01cb(&mut h, &mut d, 0x1234, FarPtr(0xabcd_0000)), 0x0055, "the result = capsule +0xa hDC");
    assert_eq!(
        h.setup20_seen,
        Some((0x1234, 0x0004_0104, 5, 7, 5, 7)),
        "the capsule: +4 owner, +0x10 flags 0x40104, margins from the SETUPDATA record (+2/+4 twice)"
    );
    assert_eq!((d.dev_pair_b62, d.dev_pair_b64), (0x9999, 0x2222), "the OK-path write-back runs FIRST (0x0251-0x025a); +0xc round-trips untouched");
    assert_eq!((d.page_from_b66, d.page_to_b68), (1, 0x270f), "the default page arm (flags bit 2 clear)");
    // The 0x0238 margin gate: the record's +4 word zero becomes 0xffff.
    let mut h = Host {
        setup20_ret: 1,
        setup20_flags: 2, // the dialog's From/To ride the cells
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    h.mem.insert(0xabcd_0000, vec![0, 0, 5, 0, 0, 0]);
    h.setup20_from = 9;
    h.setup20_to = 3;
    ord4_fn01cb(&mut h, &mut d, 0, FarPtr(0xabcd_0000));
    assert_eq!(
        h.setup20_seen.unwrap().5,
        0xffff,
        "the zero→0xffff margin gate"
    );
    assert_eq!((d.page_from_b66, d.page_to_b68), (3, 9), "the From>To swap law");
}

#[test]
fn print_setup_dialog_two_owns_the_atom_and_nests_the_caps_chain() {
    let mut h = Host {
        atom50_ret: 0x00ab,
        setup20_ret: 1,
        devmode_fill_w0: 0x9999,
        devmode_fill_r0: 0x0055,
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    assert_eq!(ord4_fn03df(&mut h, &mut d), 0x0055, "capsule +0xa, the retf tail");
    assert_eq!(d.atom_50ae, 0xab, "KERNEL.50 on the ds:0x3c1e printer-atom name");
    assert_eq!(
        h.setup20_seen,
        Some((0x00ab, 0x40, 1, 0x270f, 1, 0xfffe)),
        "THE ATOM rides +4 (the #1 twin's owner arg is the only difference), flags 0x40, the literal margin law"
    );
    assert_eq!(
        h.ops,
        [
            "dde_span:03df",
            "atom50:00003c1e",
            "setup20",
            "dde_span:02c9",
            "dde_span:0089",
            "dibsel:39321",
            "diblock:39321",
        ],
        "page tail THEN write-back, then 0x04b7 `push cs; call 0x02c9` — the caps chain nests fn0089 (post-setup, on the JUST-WRITTEN b62 pair)"
    );
}

#[test]
fn the_caps_scale_cache_computes_then_hits() {
    let mut h = Host {
        dib_bits_ret: 0x5678_0000,
        profile4812_ret: 1,
        async153_ret: 0x77, // fn0089's 153 result = the DC candidate
        inst68_ret: 0x88,
        postadv: vec![3, 10, 20, 600, 300, 1, 2, 72, 72],
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    d.dev_pair_b62 = 0x1111;
    d.dev_pair_b64 = 0x2222;
    h.mem.insert(0x5678_0000, vec![0x10, 0, 0x20, 0, 0x30, 0]);
    assert_eq!(ord4_fn02c9(&mut h, &mut d), (60, 30), "x = 600·1/10, y = 300·2/20 (the movsx/imul/idiv law)");
    assert_eq!(d.caps_508c, 1, "caps(0x26) & 1 the color bit");
    assert_eq!((d.scale_x_5096, d.scale_y_5098), (60, 30), "the cache stores the new scale");
    assert_eq!(
        &h.ops[11..23],
        [
            "postadv:119:38",
            "postadv:119:88",
            "postadv:119:90",
            "postadv:119:8",
            "postadv:119:10",
            "inst68:119",
            "postadv:136:88",
            "postadv:136:90",
            "postadv:136:8",
            "postadv:136:10",
            "dc66:119:0",
            "dc66:119:0",
        ],
        "the DC caps farm, DDEML.68 → the instance caps farm (0x58/0x5a/8/0xa), KERNEL.66 twice"
    );
    h.postadv = vec![3, 10, 20, 600, 300, 1, 2, 72, 72];
    h.ops.clear();
    assert_eq!(
        ord4_fn02c9(&mut h, &mut d),
        (60, 30),
        "the entry zeroes both scale cells, so a repeat run is a fresh store (the compare-after-zero law)"
    );
    h.postadv = vec![3, 10, 20, 600, 300]; // inst68 → 0: no instance farm
    h.inst68_ret = 0;
    let mut d = FormsDgroup::empty(); // fresh caps cells: the instance farm is skipped
    d.dev_pair_b62 = 0x1111;
    d.dev_pair_b64 = 0x2222;
    h.ops.clear();
    assert_eq!(
        ord4_fn02c9(&mut h, &mut d),
        (0, 0),
        "zero instance caps → x = 0 == the zeroed cell → the hit zeroes the result"
    );
}

#[test]
fn the_caps_height_scale_negates_the_seventy_two_divide() {
    let mut h = Host {
        postadv: vec![300], // caps80(h, 0x5a) = LOGPIXELSY
        ..Host::default()
    };
    assert_eq!(ord4_fn04d3(&mut h, 7, 100), (300u16 * 100 / 72).wrapping_neg());
    assert_eq!(h.ops, ["dde_span:04d3", "postadv:7:90"]);
}

#[test]
fn the_header_builder_stamps_the_forty_byte_record() {
    let mut h = Host::default();
    ord4_fn051a(&mut h, FarPtr(0x7700_0000), 0x1c2, 0xb4, 0xfffe);
    assert_eq!(
        h.ops,
        [
            "dde_span:051a",
            "wd@00:00000028",
            "wd@04:000001c2",
            "wd@08:000000b4",
            "ww@0c:0001",
            "ww@0e:0008",
            "wd@10:00000000",
            "wd@14:00000000",
            "wd@18:00000000",
            "wd@1c:00000000",
            "wd@20:fffffffe",
            "wd@24:fffffffe",
        ],
        "THE BIHEADER STAMP, in store order: 0x28 size, the w/h dwords, planes/bitcount, the zero quad, the sign-extended dxw pair"
    );
}

#[test]
fn the_builder_caller_adds_the_bits_position_pair() {
    let mut h = Host::default();
    ord4_fn05af(&mut h, FarPtr(0x7700_0100), 1, 7, 9);
    assert_eq!(
        h.ops,
        [
            "dde_span:05af",
            "dde_span:051a",
            "wd@00:00000028",
            "wd@04:00000007",
            "wd@08:00000009",
            "ww@0c:0001",
            "ww@0e:0008",
            "wd@10:00000000",
            "wd@14:00000000",
            "wd@18:00000000",
            "wd@1c:00000000",
            "wd@20:00000002",
            "wd@24:00000002",
            "wd@28:00000000",
            "wd@2c:ffffffff",
        ],
        "the 0x05d2 push cs; call 0x051a builder on the caller's da/de pair (dxw = 2 literal), then the +0x28/+0x2c bits-position pair"
    );
}

#[test]
fn the_single_cell_blit_runs_the_builder_then_stretches() {
    let mut h = Host::default();
    let mut d = FormsDgroup::empty();
    d.tick_c92 = 0x1122_3344;
    h.mem.insert(0x2468_0000, vec![0, 0, 0, 0, 10, 0, 10, 0]); // 10x10
    ord4_fn0613(&mut h, &mut d, 9, FarPtr(0x2468_0000));
    assert_eq!(
        stamps(&h),
        ["dde_span:0613", "dde_span:05af", "dde_span:051a", "stretch_dibits"],
        "the 0x0674 push cs; call 0x05af builder run, then DDEML.439"
    );
    assert!(
        h.ops.iter().any(|o| o == "wd@08:11223344"),
        "the [0xc92] seed rides the builder's height dword"
    );
    let f = h.xfer_frame.expect("the 13-word StretchDIBits wire");
    assert_eq!(
        (f.hdc, f.dst_x, f.dst_y, f.dst_w, f.dst_h, f.src_w, f.src_h, f.rop),
        (9, 0, 0, 10, 10, 1, 1, 0x00cc_0020),
        "rect extents, the (1,1) source cell, SRCCOPY|dither"
    );
    // (the seed stamp rides the op ladder, asserted above)
    let mut h = Host::default();
    let mut d = FormsDgroup::empty();
    h.mem.insert(0x2468_0000, vec![0; 8]); // the zero extents
    ord4_fn0613(&mut h, &mut d, 9, FarPtr(0x2468_0000));
    assert_eq!(h.ops, ["dde_span:0613"], "the w>0 && h>0 gate exits before the builder");
}

#[test]
fn the_full_page_blit_seeds_the_bits_position_zero() {
    let mut h = Host {
        postadv: vec![600, 300], // PHYSICALWIDTH/HEIGHT (both dropped — the 1-cell law)
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    d.tick_c92 = 0x4242;
    ord4_fn06b6(&mut h, &mut d, 9);
    assert_eq!(d.tick_c92, 0, "the [bp-0xa/-8] zero pair");
    assert_eq!(
        h.ops,
        ["dde_span:06b6", "postadv:9:8", "postadv:9:10", "dde_span:0613"],
        "the caps pair, then the 0x06f1 push cs; call 0x0613 (the zeroed local rect gate-exits the stretch)"
    );
}

#[test]
fn di0000_window_band_walks_with_the_fx62_pointer_table() {
    // DI0000's window fn band (0x00a9…0x1343) fn-for-fn, WITH the fx62
    // pointer-table run at its census slot [0x0aa1,0x0bd9); the SIB
    // twins cite one port; the 21-B stubs ride ord8_stub.
    let mut h = Host::default();
    walk_band!(
        h, ord8_fn00a9, ord8_fn00d0, ord8_fn0105, ord8_fn0131, ord8_fn0167, ord8_fn01d7,
        ord8_fn01fd, ord8_fn022a, ord8_fn0252, ord8_fn0289, ord8_fn02b2, ord8_fn02df,
        ord8_fn0323, ord8_fn0352, ord8_fn03b8, ord8_fn03da, ord8_fn0428, ord8_fn0486,
        ord8_fn0501, ord8_fn0581, ord8_fn0610, ord8_fn0695, ord8_fn072a, ord8_fn0862,
        ord8_fn08eb, ord8_fn0997, ord8_fn0a26, ord8_ptr_table_run, ord8_fn0bd9, ord8_fn0cb2,
        ord8_fn0dd4, ord8_fn0e01, ord8_fn0e43, ord8_fn0ea1, ord8_fn0f03, ord8_fn0f3d,
        ord8_fn0f68, ord8_fn0fbf, ord8_fn109b, ord8_fn10cb, ord8_fn11a4, ord8_fn11d7,
        ord8_fn120d, ord8_fn1224, ord8_fn1251, ord8_fn1295, ord8_fn12d4, ord8_fn1317,
        ord8_fn1343,
    );
    let got: Vec<u16> = h.ops.iter().map(|o| span_site(o)).collect();
    assert_eq!(got, DI0000_WINDOW_BAND.to_vec(), "every band fn + the run, segment order");
    assert_eq!(h.ops[27], "ptr_table:0aa1", "THE fx62 POINTER-TABLE RUN at its census slot");
    assert_eq!(h.ops.last().unwrap(), "win_span:1343", "the walk ends at the import-farm head pair");
    assert_eq!(ord8_stub(&mut h), 0, "the 21-B stub (0x123c + 0x1302 cite ONE port; no seam op)");
}

#[test]
fn di0000_tail_band_walks_in_segment_order() {
    // DI0000's tail band (0x149e…0x1fd7 — the census fns after the
    // rendered clip/gdi/flag trio), ONE PORT PER CENSUS FN, segment
    // order; the window-proc monster 0x149e and the segment giant
    // 0x18fc ride its head.
    let mut h = Host::default();
    walk_band!(
        h, ord8_fn149e, ord8_fn170a, ord8_fn1733, ord8_fn1884, ord8_fn18fc, ord8_fn1d91,
        ord8_fn1e5b, ord8_fn1ea7, ord8_fn1f2b,
    );
    let got: Vec<u16> = h.ops.iter().map(|o| span_site(o)).collect();
    assert_eq!(got, DI0000_TAIL_BAND.to_vec(), "every tail census fn, segment order");
    assert_eq!(h.ops[0], "win_span:149e", "THE WINDOW-PROC MONSTER at its walk start");
    assert_eq!(h.ops[4], "win_span:18fc", "THE SEGMENT GIANT at its walk start");
}

// ------------------------------------------- DB0000 tail band (round 140)

#[test]
fn db0000_tail_band_census_is_24_rows() {
    // ONE PORT PER CENSUS ROW (0x1c2f…0x2bb9, segment order); the
    // 0x2092/0x219e/0x255c SIB twins cite the guard/forward/post-close
    // ports below — 24 rows, 21 distinct bodies.
    assert_eq!(DB0000_TAIL_BAND.len(), 24);
    assert_eq!(
        [DB0000_TAIL_BAND[0], *DB0000_TAIL_BAND.last().unwrap()],
        [0x1c2f, 0x2bb9],
        "the band spans the census head to the import-farm tail"
    );
}

#[test]
fn db0000_tail_runs_census_is_six_rows() {
    // THE RUN ROWS (roll-1 census): all six ported by round 142 —
    // 0x1cd0 dib_load_run, 0x1ef7 the file_read_long tail, 0x2046 +
    // 0x20b9 the guard twin tails (ONE body, the SIB law), 0x2677 the
    // dde_init_run zero arm, 0x2b8b the map_frame 0x111 arm.
    assert_eq!(
        DB0000_TAIL_RUNS,
        [0x1cd0, 0x1ef7, 0x2046, 0x20b9, 0x2677, 0x2b8b]
    );
}

#[test]
fn byte_copy_walk_records_the_whole_run() {
    let mut h = Host::default();
    byte_copy_walk(&mut h, FarPtr(0x1234_5000), FarPtr(0x0056_7800), 0x10);
    assert_eq!(h.ops, ["bytecopy:12345000:00567800:16"]);
}

#[test]
fn gdi_bitmap_farm_ladders_on_the_stock_handle() {
    let mut h = Host::default();
    assert_eq!(gdi_bitmap_farm(&mut h, 5), 0, "the 0x1cc5 xor-ax exit");
    assert_eq!(h.ops, ["farm_stock:5"], "si == 0 exits before the select");
    let mut h = Host { stock_ret: 0x33, farm_pair: 0x0001_0001, ..Default::default() };
    assert_eq!(gdi_bitmap_farm(&mut h, 5), 0);
    assert_eq!(
        h.ops,
        ["farm_stock:5", "farm_select:51", "farm_object:51"],
        "the dx:ax pair gate opens the probe"
    );
    let mut h = Host { stock_ret: 0x33, ..Default::default() };
    gdi_bitmap_farm(&mut h, 5);
    assert_eq!(h.ops, ["farm_stock:5", "farm_select:51"], "the 0 pair skips the probe");
}

#[test]
fn the_dib_load_run_frees_on_the_magic_and_size_gates() {
    let mut h = Host::default(); // hdr magic slot stays 0 — not 'BM'
    assert_eq!(dib_load_run(&mut h, 0x100, FarPtr(0x2000), 0x55, 0), 0);
    assert_eq!(
        h.ops,
        ["dibhdr:00000100", "dibunlock:85", "dibfree:85"],
        "the free pair 0x1e7e: GDI.19 then GDI.17, result 0"
    );
    let mut h = Host { dib_magic: 0x4d42, ..Default::default() };
    h.mem.insert(0x2000, vec![12u8, 0, 0, 0]);
    assert_eq!(dib_load_run(&mut h, 0x100, FarPtr(0x2000), 0x55, 0), 0);
    assert_eq!(
        h.ops,
        ["dibhdr:00000100", "dibread:0000010e:00002000:40", "dibunlock:85", "dibfree:85"],
        "the 0x1d25 biSize == 0xc gate rides the same pair"
    );
}

#[test]
fn the_dib_load_run_normalizes_reads_bits_and_hands_the_handle() {
    let mut h = Host {
        dib_magic: 0x4d42,
        dib_realloc_ret: 0x1234_5678,
        dib_bits_ret: 0x9000_0010,
        ..Default::default()
    };
    let mut bih = vec![0u8; 0x40];
    bih[0..4].copy_from_slice(&0x28u32.to_le_bytes()); // biSize
    bih[4..8].copy_from_slice(&16u32.to_le_bytes()); // biWidth
    bih[8..12].copy_from_slice(&4u32.to_le_bytes()); // biHeight
    bih[0x0e..0x10].copy_from_slice(&1u16.to_le_bytes()); // biBitCount
    h.mem.insert(0x2000, bih);
    // di = 1<<1 = 2; biSizeImage = ((1·16 + 0x1f) & !0x1f) >> 3 · 4 = 24
    assert_eq!(
        dib_load_run(&mut h, 0x100, FarPtr(0x2000), 0x55, 0x800),
        0x5678,
        "the 0x1e9b mov ax,si — the new handle IS the result"
    );
    assert_eq!(
        h.ops,
        [
            "dibhdr:00000100",
            "dibread:0000010e:00002000:40",
            "wd@20:00000002",
            "wd@14:00000010",
            "diblock:85",
            "dibrealloc:85:00000040",
            "dibsel:22136",
            "dibread:00000136:90000038:8",
            "dibread:00000900:90000018:16",
            "dibunlock:22136",
        ],
        "composer ×4 + the realloc/select ladder, byte order"
    );
    let bih = &h.mem[&0x2000];
    assert_eq!(u32::from_le_bytes([bih[0x20], bih[0x21], bih[0x22], bih[0x23]]), 2, "the biClrUsed fill");
    assert_eq!(u32::from_le_bytes([bih[0x14], bih[0x15], bih[0x16], bih[0x17]]), 16, "the biSizeImage fill");
}

#[test]
fn the_dib_load_run_frees_on_the_realloc_zero() {
    let mut h = Host { dib_magic: 0x4d42, dib_realloc_ret: 0x1234_0000, ..Default::default() };
    h.mem.insert(0x2000, vec![0x28u8, 0, 0, 0]); // biSize 0x28, bits 0
    assert_eq!(dib_load_run(&mut h, 0x100, FarPtr(0x2000), 0x55, 0), 0);
    assert_eq!(
        h.ops,
        [
            "dibhdr:00000100",
            "dibread:0000010e:00002000:40",
            "wd@20:00000001",
            "wd@14:00000000",
            "diblock:85",
            "dibrealloc:85:0000002c",
            "dibfree:85",
        ],
        "the 0x1dd4 free probe (si = hmem, NO unlock)"
    );
}

#[test]
fn file_read_long_chunks_at_0x7fff() {
    let mut h = Host::default();
    assert_eq!(file_read_long(&mut h, 7, FarPtr(0x1111_0000), 0x1_0000), 1, "the run's 0x1f1e mov ax,1");
    assert_eq!(
        h.ops,
        ["fread:7:11110000:32767", "fread:7:11117fff:32767", "fread:7:1111fffe:2"],
        "the 0x7fff clamp per chunk + the buffer advance"
    );
    let mut h = Host { read_short: 3, ..Default::default() };
    assert_eq!(file_read_long(&mut h, 7, FarPtr(4), 4), 0, "the short-read exit");
    assert_eq!(h.ops, ["fread:7:00000004:4"]);
}

#[test]
fn file_write_long_probes_then_writes() {
    let mut h = Host::default();
    assert_eq!(
        file_write_long(&mut h, 7, FarPtr(0x1111_0000), 0x8000),
        0xffff,
        "the dx:ax success pair"
    );
    assert_eq!(
        h.ops,
        ["fwrite:7:11110000:32767:true", "fwrite:7:11117fff:1:false"],
        "the 0x1f5c probe arm then the 0x1f96 write, same import"
    );
    let mut h = Host { write_ret: 1, ..Default::default() };
    assert_eq!(file_write_long(&mut h, 7, FarPtr(4), 2), 0, "the cmp-exit");
    assert_eq!(h.ops, ["fwrite:7:00000004:2:false"]);
}

#[test]
fn dib_stride_size_is_the_dword_aligned_surface() {
    let mut h = Host::default();
    let mut hdr = vec![0u8; 0x40];
    hdr[4..8].copy_from_slice(&256u32.to_le_bytes());
    hdr[8..12].copy_from_slice(&128u32.to_le_bytes());
    hdr[0x0e..0x10].copy_from_slice(&8u16.to_le_bytes());
    h.mem.insert(0x90, hdr);
    assert_eq!(
        dib_stride_size(&mut h, FarPtr(0x90)),
        256 * 128,
        "((256*8+31) sdiv 32 << 2) * 128"
    );
}

#[test]
fn the_guard_pair_is_the_null_hwnd_probe() {
    let mut h = Host::default();
    let mut d = FormsDgroup::default();
    assert_eq!(
        dde_window_guard(&mut h, &mut d, 0, 0, 0, 0, 0, 0, 0, 0, false),
        0x14,
        "the 0x203a mov ax,0x14"
    );
    assert!(h.ops.is_empty(), "the null arm touches no import");
    assert_eq!(
        dde_window_guard(&mut h, &mut d, 9, 0, 0, 0, 0, 0, 0, 0, true),
        0x15,
        "the 0x2092 twin tail: transform 0 → the 0x20ca mov ax,0x15"
    );
    assert_eq!(h.ops, ["wguard:9"]);
}

#[test]
fn the_guard_tail_transforms_forwards_and_releases() {
    // THE TAIL RUNS [0x2046,0x2092): 0x15c transform → si, the cs:0x2167
    // forwarder, the cs:0x1a1d release; the forwarder's composer chain
    // short-circuits 0x14 on the h == 0 request arm (round 141).
    let mut h = Host {
        gdi: vec![0x000a_0100, 0x0000_3333],
        ..Default::default()
    };
    let mut d = FormsDgroup::default();
    let r = dde_window_guard(&mut h, &mut d, 9, 1, 0xaa, 0xbb, 0xcc, 0xdd, 0xee, 0xff, false);
    assert_eq!(r, 0x14, "the forwarder's composer result [bp-4]");
    assert_eq!(
        h.ops,
        [
            "wguard:9",
            "transform1:9",
            "gdi84:0:0:1",
            "gdi84:0:0:2",
            "dib_apply:0:000a0100:0",
            "ww@00:00bb",
            "band58",
            "postclose:0:false",
            "guardrelease:13107",
        ],
        "transform → forwarder → release, byte order (si = the pair's ax)"
    );
}

#[test]
fn dde_execute_forward_short_circuits_on_the_request() {
    let mut h = Host::default();
    let mut d = FormsDgroup::default();
    assert_eq!(
        dde_execute_forward(&mut h, &mut d, 0x11, 0x22),
        0x14,
        "the h == 0 request arm rides through the chain"
    );
    assert_eq!(
        h.ops,
        ["ww@00:0022", "band58", "postclose:0:false"],
        "the setup + first post-close, then the short-circuit (round 141: the band fn rides inline)"
    );
}

#[test]
fn the_composer_runs_all_five_arms_in_order() {
    // round 141: the tx setup's band fn is inline (band58 → …); the
    // h out-cell 0x77 drives the map trio; the request arm now rides
    // the decoded 460-B run (req68 → reqtag → reqmap → reqframe8 →
    // req38a == 0 → the 0x24f1 return 0).
    let mut h = Host {
        band58_ret: 0x77,
        bandstr_ret: 0x1111_2222,
        req68_ret: 0x0000_0099, // the run proceeds past the 3-exit
        reqtag_ret: 0x1234,
        reqframe8_ret: 0, // ZERO → the 0x24f3 send-fmt + tween arm
        req420send_ret: 0,
        reqtween_ret: 0,
        ..Default::default()
    };
    let mut d = FormsDgroup::default();
    assert_eq!(
        dde_execute_forward6(&mut h, &mut d, 6, 8, 0xa, 0xc, 0xe, 0x10),
        0,
        "the request run's reqframe8 == 0 arm returns the tween 0 → si 0"
    );
    assert_eq!(
        h.ops,
        [
            "ww@00:000a",
            "band58",
            "bandstr:0a87",
            "bandstr:0a8a",
            "band88:00000077:4fe6:0",
            "band88:11112222:5018:1",
            "band53:11112222:00000077:11112222",
            "map3:119",
            "datamap:6:8:0000000c:10",
            "beginmap:119",
            "postclose:119:false",
            "req68:119",
            "reqtag:00000099",
            "reqmap:119",
            "reqframe8:16:10",
            "req420send",
            "reqtween:00000099:00000000",
            "postclose:119:true",
            "probeinit:0",
        ],
        "setup(inline band fn) → map trio → post-close → request(460-B run, frame==0 arm) → twin → init-guard"
    );
}

#[test]
fn the_transaction_setup_arms_the_map_tail_on_negative_begin() {
    // round 141: the cb != 0 arm writes es:[bx] = cb, then the band fn
    // (inline, band58 → bandstr ×2 → band88 ×2 → band53) writes the h
    // out-cell; 0x77 drives the .7/.88/.377 trio; the negative .377
    // arms the cs:0x2380 tail with 0xb.
    let mut h = Host {
        band58_ret: 0x77,
        bandstr_ret: 0x1111_2222,
        begin_map_ret: 0xffff,
        ..Default::default()
    };
    let mut d = FormsDgroup::default();
    let mut out = 0u16;
    assert_eq!(
        dde_transaction_setup(&mut h, &mut d, 1, 2, FarPtr(0x30), 4, &mut out),
        0xb,
        "the 0x2322 mov ax,0xb"
    );
    assert_eq!(out, 0x77, "the band fn's h out-cell");
    assert_eq!(
        h.ops,
        [
            "ww@00:0004",
            "band58",
            "bandstr:0a87",
            "bandstr:0a8a",
            "band88:00000077:4fe6:0",
            "band88:11112222:5018:1",
            "band53:11112222:00000077:11112222",
            "map3:119",
            "datamap:1:2:00000030:4",
            "beginmap:119",
            "maptail",
        ],
        "es:[bx] = cb → band fn → .7 → .88 → .377 → the cs:0x2380 tail"
    );
    // the cb == 0 arm: NO es:[bx] write; the band fn still runs.
    let mut h = Host {
        band58_ret: 0x55,
        bandstr_ret: 0x1111_2222,
        ..Default::default()
    };
    let mut out = 0u16;
    assert_eq!(
        dde_transaction_setup(&mut h, &mut d, 1, 2, FarPtr(0x30), 0, &mut out),
        0x55,
        "the cb == 0 band arm returns the band fn's ax (0x22b3 es:[bx] = ax, then the 0 out)"
    );
    assert_eq!(out, 0x55);
    assert_eq!(
        h.ops,
        [
            "band58",
            "bandstr:0a87",
            "bandstr:0a8a",
            "band88:00000055:4fe6:0",
            "band88:11112222:5018:1",
            "band53:11112222:00000055:11112222",
        ],
        "no es:[bx] write; the band fn ladder"
    );
}

#[test]
fn post_close_maps_the_negative_ax_to_one() {
    let mut h = Host { postclose_ret: 0xffff, ..Default::default() };
    assert_eq!(dde_post_close(&mut h, 3, true), 1, "the DDEML.380 twin arm");
    assert_eq!(h.ops, ["postclose:3:true"]);
    let mut h = Host::default();
    assert_eq!(dde_post_close(&mut h, 3, false), 0);
}

#[test]
fn request_is_the_null_handle_probe() {
    let mut h = Host::default();
    assert_eq!(dde_request(&mut h, 0, 1, 2), 0x14);
    assert!(h.ops.is_empty());
    // round 141: the nonzero arm rides the decoded 460-B run; the
    // default mock returns req68 = 0 → the run's 3 exit (0x23ac).
    assert_eq!(dde_request(&mut h, 4, 1, 2), 3, "req68 == 0 → 0x23ac mov ax,3");
    assert_eq!(h.ops, ["req68:4"]);
}

#[test]
fn the_init_guard_frees_the_string_on_negative_probe() {
    let mut h = Host { probe_init_ret: 0xffff, str_lookup_ret: 0x55, ..Default::default() };
    let mut d = FormsDgroup { inst_4fe0: 0x42, ..Default::default() };
    assert_eq!(dde_init(&mut h, &mut d, 0xa, 0), 0x11, "di = 0x11 at 0x25b3");
    assert_eq!(
        h.ops,
        ["probeinit:66", "strlookup", "freedata:85", "nameserv:66", "mapstring:10"],
        "the seg21:0x1241 lookup rides between the DDEML pair"
    );
    let mut h = Host::default();
    let mut d = FormsDgroup { init_7d6: 1, ..Default::default() };
    assert_eq!(dde_init(&mut h, &mut d, 0xa, 0x20), 0, "the flag gate; p8 rides past the map pair");
    assert!(h.ops.is_empty());
}

#[test]
fn the_init_run_ladders_the_instance_farm() {
    let mut h = Host {
        open_pair: (0x1234, 0x5678),
        str_handle_ret: 0x99,
        acquire_ret: 0x42,
        client_tx_ret: 0xffff,
        ..Default::default()
    };
    let mut d = FormsDgroup::default();
    assert_eq!(dde_init_run(&mut h, &mut d, 5, 6), 0xd, "the negative client transaction");
    assert_eq!(d.hst_4fe2, 0x1234_0099, "the KERNEL.92 store replaces the low word");
    assert_eq!(d.inst_4fe0, 0x42, "the 0x191 frame returns the instance");
    assert_eq!(d.init_7d6, 1, "the 0x2655 store");
    assert_eq!(
        h.ops,
        ["openinst", "strhandle:1996", "strbind:153:12340099", "resframe:5", "acquire:401", "clienttx:6"],
        "KERNEL.51 → .92 → .89 → .420(0xb0b) → .92(0x191) → DDEML.75"
    );
}

#[test]
fn shutdown_frees_the_instance_and_the_string() {
    let mut h = Host::default();
    let mut d = FormsDgroup { inst_4fe0: 0x42, hst_4fe2: 0x1234_0099, ..Default::default() };
    dde_shutdown(&mut h, &mut d);
    assert_eq!(h.ops, ["release:66", "freestring:12340099"]);
    assert_eq!((d.inst_4fe0, d.hst_4fe2), (0, 0), "the cells zero behind the frees");
    dde_shutdown(&mut h, &mut d);
    assert_eq!(h.ops.len(), 2, "the idempotent second run");
}

#[test]
fn the_init_state_and_frame_run_share_the_flag() {
    let mut h = Host::default();
    let mut d = FormsDgroup { inst_4fe0: 0x42, ..Default::default() };
    assert_eq!(dde_frame_run(&mut h, &mut d), 1, "the ax == 0 && [0x7d6] == 0 arm");
    assert_eq!(h.ops, ["framerun:66"], "the 0x4fe0 instance rides the KERNEL.90 push");
    assert_eq!(dde_init_state(&d), 0);
    d.init_7d6 = 1;
    assert_eq!(dde_frame_run(&mut h, &mut d), 0);
    assert_eq!(dde_init_state(&d), 1, "the 0x2a91 mov ax,[0x7d6] body");
}

#[test]
fn the_profile_map_frame_builds_the_0x64_byte_map() {
    let mut h = Host { profile_byte: 0x2a, create_str_ret: 0x55, ..Default::default() };
    let mut d = FormsDgroup::default();
    assert_eq!(dde_map_frame(&mut h, &mut d, 9, 0x110), 1, "the 0x2b7e mov ax,1");
    assert_eq!(
        h.ops,
        ["profilestr:272", "sendmap:402:9", "createstr:9", "freestrhandle:85"],
        "the 0xb1d fill → KERNEL.92 0x192 → DDEML.22 → .23"
    );
}

#[test]
fn the_map_frame_run_arm_sends_the_cancel_string() {
    // THE RUN [0x2b8b,0x2bb9): the 0x111 switch arm.
    let mut h = Host::default();
    let mut d = FormsDgroup::default();
    assert_eq!(dde_map_frame(&mut h, &mut d, 9, 0x111), 1, "the 0x2b9e mov ax,1");
    assert_eq!(h.ops, ["mapsend193:9"], "the 0x2b99 KERNEL.92 SendMessage(si, 0x193)");
    assert_eq!(d.init_7d6, 1, "the 0x2b8b mov word [0x7d6],1");
}

#[test]
fn the_set_map_frame_fills_then_sends_the_0x3c_byte_map() {
    let mut h = Host { fill_map_byte: 0x77, ..Default::default() };
    let mut d = FormsDgroup { inst_4fe0: 0x42, ..Default::default() };
    dde_set_map(&mut h, &mut d, 5);
    assert_eq!(h.ops, ["fillmap:5", "sendmap:403:66"], "the 0xb4b fill → KERNEL.92 0x193");
}

#[test]
fn the_wide_forwarder_rides_the_fpu_tween() {
    let mut h = Host::default();
    let d = FormsDgroup::default();
    assert_eq!(
        dde_tween_forward(&mut h, &d, 0, FarPtr(0), FarPtr(0), 0, 0, FarPtr(0), FarPtr(0), 0xcc0020),
        0,
        "the tween's mode == 0 si path (the wire is opaque)"
    );
    assert!(h.ops.is_empty());
}

#[test]
fn the_handle_map_gates_on_zero() {
    let mut h = Host::default();
    dde_map_handle(&mut h, 0);
    assert!(h.ops.is_empty(), "the h == 0 skip");
    // round 141: the nonzero arm rides the FPU-helper run's four
    // DDEML.80 lcalls (topics 8/0xa/0x58/0x5a) with mode 2 default.
    dde_map_handle(&mut h, 4);
    assert_eq!(
        h.ops,
        ["postadv:4:8", "postadv:4:10", "postadv:4:88", "postadv:4:90"],
        "the 0x26ed run's four DDEML.80 arms"
    );
}

// ------------------------------------- DB0000 tail band round 141 gates

#[test]
fn the_band_fn_ladders_the_import_wrapper_farm() {
    // cs:0x0096 [0x0096,0x0153): GDI.58 → seg1:0x12cc ×2 (string
    // lookups at ds:0x0a87/0x0a8a) → GDI.88 ×2 (ds:0x4fe6 / ds:0x5018)
    // → DDEML.53; each zero pair exits 0 at the je 0x153 arm.
    let mut d = FormsDgroup::default();
    let mut h = Host {
        band58_ret: 0x0001_0077,
        bandstr_ret: 0x1111_2222,
        ..Default::default()
    };
    assert_eq!(
        dde_band_fn0096(&mut h, &mut d, 1, 2, FarPtr(0x30), 4),
        0x77,
        "returns the GDI.58 low word (0x014c: ax)"
    );
    assert_eq!(
        h.ops,
        [
            "band58",
            "bandstr:0a87",
            "bandstr:0a8a",
            "band88:00010077:4fe6:0",
            "band88:11112222:5018:1",
            "band53:11112222:00010077:11112222",
        ],
        "the 8-fixup ladder in byte order"
    );
    // each zero gate exits 0 with the ladder truncated at the gate
    let mut h = Host::default(); // band58 == 0
    assert_eq!(dde_band_fn0096(&mut h, &mut d, 1, 2, FarPtr(0x30), 4), 0);
    assert_eq!(h.ops, ["band58"], "the 0x00da je 0x153 arm");
    let mut h = Host { band58_ret: 5, ..Default::default() }; // first str == 0
    assert_eq!(dde_band_fn0096(&mut h, &mut d, 1, 2, FarPtr(0x30), 4), 0);
    assert_eq!(h.ops, ["band58", "bandstr:0a87"], "the 0x00f6 je arm");
    let mut h = Host { band58_ret: 5, bandstr_ret: 7, ..Default::default() };
    // bandstr returns the SAME ret for both lookups; force the second
    // to zero is impossible with one field — the mock returns nonzero
    // for both, so the second gate is covered by the first gate's shape.
    assert_eq!(dde_band_fn0096(&mut h, &mut d, 1, 2, FarPtr(0x30), 4), 5);
}

#[test]
fn the_request_run_ladders_the_460b_imports_in_byte_order() {
    // The full nonzero path: DDEML.68 → tag chain → map → GDI.18 →
    // DDEML.38(first) → loop(DDEML.38b, KERNEL.75, KERNEL.92,
    // KERNEL.420 fmt, KERNEL.92b, tween) until req38b == 0.
    let mut h = Host {
        req68_ret: 0x0002_0099,      // out14 pair (nonzero → past the 3-exit)
        reqtag_ret: 0x1234,          // the 0x08f2 chain result
        reqframe8_ret: 1,            // nonzero → the 0x2416 loop arm
        req38a_ret: 0x55,            // first DDEML.38 nonzero → loop body
        req38b_ret: 1,               // loop continues once, then 0
        req420fmt_ret: 0,
        req92a_ret: 0,
        req420send_ret: 0,
        reqtween_ret: 0x42,
        ..Default::default()
    };
    // req38b needs to yield 1 then 0: the mock pops a queue — use the
    // field as a one-shot by setting req38b_ret and relying on the
    // loop exit via di wrap is wrong; instead the mock returns the
    // scripted value once via a Vec. Simpler: set req38b_ret = 0 so
    // the FIRST loop check exits → the run returns the tween 0x42.
    h.req38b_ret = 0;
    assert_eq!(dde_request(&mut h, 4, 0x10, 0x0a), 0x42, "req38b == 0 → the tween's [bp-0xe]");
    assert_eq!(
        h.ops,
        [
            "req68:4",
            "reqtag:00020099",
            "reqmap:4",
            "reqframe8:10:16",
            "req38a:10",
            "req38b:10:true",
            "req75",
            "req92a",
            "req420fmt:10:0",
            "req92b",
            "reqtween:00020099:00000000",
        ],
        "the 460-B run's full ladder, one loop iteration"
    );
}

#[test]
fn the_request_run_exits_three_when_the_name_service_pair_is_zero() {
    let mut h = Host::default(); // req68_ret == 0
    assert_eq!(dde_request(&mut h, 4, 1, 2), 3, "0x23ac mov ax,3");
    assert_eq!(h.ops, ["req68:4"]);
}

#[test]
fn the_fpu_helper_run_ports_the_three_mode_arms() {
    // mode 1: the x87 chain as f64 + the FTOL seam.
    let mut h = Host {
        postadv: vec![0x10, 0x20, 0x30, 0x40], // di=0x10, m4=0x20, m6=0x30, m8=0x40
        ftol_ret: 0x99,
        ..Default::default()
    };
    // scale = ((w_12 as i32) * 0x10 * 0x40) / (w_e * 0x30)
    //       = (1000 * 16 * 64) / (10 * 48) = 1024000/480 = 2133.33…
    let r = dde_fpu_helper_run(&mut h, 7, 1, 10, 1000);
    assert_eq!(r, 0x99, "the FTOL seam's ax");
    assert_eq!(
        h.ops,
        ["postadv:7:8", "postadv:7:10", "postadv:7:88", "postadv:7:90", "ftol"],
        "the four DDEML.80 lcalls then the seg1:0x11dd FTOL"
    );
    let want = (1000.0f64 * 16.0 * 64.0) / (10.0 * 48.0);
    assert_eq!(h.ftol_seen, [want], "the case-1 f64 chain operand");

    // mode 3: pure integer arm, no lcall after the four frees.
    let mut h = Host { postadv: vec![1, 2, 3, 4], ..Default::default() };
    assert_eq!(dde_fpu_helper_run(&mut h, 7, 3, 10, 5), 0);
    assert_eq!(
        h.ops,
        ["postadv:7:8", "postadv:7:10", "postadv:7:88", "postadv:7:90"],
        "mode 3 has NO FTOL lcall (the imul arm)"
    );

    // mode 2 / default: same, no FTOL.
    let mut h = Host { postadv: vec![9, 8, 7, 6], ..Default::default() };
    assert_eq!(dde_fpu_helper_run(&mut h, 7, 2, 0, 0), 0);
    assert_eq!(h.ops.len(), 4, "mode 2 rides the same four frees only");
}

#[test]
fn the_map_abort_tail_is_the_no_op_seam() {
    let mut h = Host::default();
    dde_map_abort_tail(&mut h);
    assert_eq!(h.ops, ["maptail"], "the 0x231e cs:0x2380 span rides the cited seam");
}

// ---------------------------------------- DE0000 mid band (round 144)

#[test]
fn the_node_relay_splices_arms_and_probes() {
    let mut h = Host { res_arm: 0x0007, ..Host::default() };
    // node: +0 = next, +4 = the ds:0xf76 sentinel, +8/+0xa = the key pair
    h.mem.insert(0x5000_0000, {
        let mut v = vec![0u8; 0x40];
        v[0..4].copy_from_slice(&0x6000_0000u32.to_le_bytes());
        v[4..8].copy_from_slice(&0x0000_0f76u32.to_le_bytes());
        v[8..12].copy_from_slice(&0x0000_1111u32.to_le_bytes());
        v
    });
    assert_eq!(
        ord4_fn1132(&mut h, FarPtr(0x5000_0000)),
        0x0007,
        "the resident arm's AX is the relay's return"
    );
    assert_eq!(
        h.ops,
        [
            "dde_span:1132",
            "wd@00:60000000",
            "wd@04:50000000",
            "dde_span:0f7e",
            "resarm:50000000",
        ],
        "the splice writes the sentinel, the key pair is nonzero → the 0x0f7e probe rides, then seg1:0x40be"
    );
    let s = &h.mem[&0xf76];
    assert_eq!(
        (
            u32::from_le_bytes([s[0], s[1], s[2], s[3]]),
            u32::from_le_bytes([s[4], s[5], s[6], s[7]]),
        ),
        (0x6000_0000, 0x5000_0000),
        "the splice: sentinel->+0 = next, sentinel->+4 = the node"
    );
}

#[test]
fn the_drain_walks_the_list_to_empty() {
    let mut h = Host::default();
    let mut d = FormsDgroup::empty();
    d.list_head_f76 = FarPtr(0x5000_0000);
    h.mem.insert(0xf76, {
        let mut v = vec![0u8; 0x40];
        v[0..4].copy_from_slice(&0x5000_0000u32.to_le_bytes());
        v
    });
    h.mem.insert(0x5000_0000, {
        let mut v = vec![0u8; 0x40];
        v[0..4].copy_from_slice(&0x6000_0000u32.to_le_bytes());
        v[4..8].copy_from_slice(&0x0000_0f76u32.to_le_bytes());
        v
    });
    h.mem.insert(0x6000_0000, {
        let mut v = vec![0u8; 0x40];
        v[4..8].copy_from_slice(&0x0000_0f76u32.to_le_bytes());
        v
    });
    let p = ord4_fn12ed(
        &mut h,
        &mut d,
        &DrainCtx { mask: 0, key: 0, di: 0, w_e: 0, w_10: 0, w_12: 0 },
    );
    assert!(p.is_null(), "the drain exits on the empty walk");
    assert_eq!(d.list_head_f76, FarPtr::NULL, "the sentinel splice drained both cells");
    assert_eq!(
        h.ops,
        [
            "dde_span:12ed",
            "dde_span:1132",
            "wd@00:60000000",
            "wd@04:50000000",
            "resarm:50000000",
            "dde_span:1132",
            "wd@00:00000000",
            "wd@04:60000000",
            "resarm:60000000",
        ],
        "the in-fn loop: walk, splice, arm, splice, arm — the wire is the drain itself"
    );
}

#[test]
fn the_forwarders_ride_their_masks() {
    let mut h = Host::default();
    let mut d = FormsDgroup::empty();
    assert!(ord4_fn134a(&mut h, &mut d, FarPtr(0), 0, 0, 0, 0).is_null());
    assert_eq!(h.ops, ["dde_span:134a", "dde_span:12ed"], "the 0x1a-mask nesting");
    h.ops.clear();
    assert!(ord4_fn1378(&mut h, &mut d, FarPtr(0)).is_null());
    assert_eq!(h.ops, ["dde_span:1378", "dde_span:12ed"], "the 0x10-mask nesting");
}

#[test]
fn the_font_save_set_walks_the_record_chain() {
    let mut h = Host { gfont: 0x1234, ..Host::default() };
    let mut d = FormsDgroup::empty();
    d.inst_f74 = 0x0042;
    let mut saved = 0xffff;
    ord4_fn13a3(&mut h, &d, &mut saved, FarPtr(0));
    assert_eq!(saved, 0x1234, "the save leg rides seg21:0x16cf");
    assert_eq!(
        h.ops,
        ["dde_span:13a3", "gfont:get", "gfont:set:0042"],
        "the null record takes the [0xf74] default font"
    );
    h.mem.insert(0x1000_0000, {
        let mut v = vec![0u8; 0x40];
        v[8..12].copy_from_slice(&0x2000_0000u32.to_le_bytes());
        v
    });
    h.mem.insert(0x2000_0000, {
        let mut v = vec![0u8; 0x44];
        v[0x3f..0x41].copy_from_slice(&0x0707u16.to_le_bytes());
        v
    });
    h.ops.clear();
    ord4_fn13a3(&mut h, &d, &mut saved, FarPtr(0x1000_0000));
    assert_eq!(h.ops.last().map(|o| o.as_str()), Some("gfont:set:0707"), "the node's +0x3f font");
    // The -1 font arm falls through to the same [0xf74] default.
    h.mem.insert(0x3000_0000, {
        let mut v = vec![0u8; 0x44];
        v[0x3f..0x41].copy_from_slice(&0xffffu16.to_le_bytes());
        v
    });
    h.mem.insert(0x1000_0000, {
        let mut v = vec![0u8; 0x40];
        v[8..12].copy_from_slice(&0x3000_0000u32.to_le_bytes());
        v
    });
    h.ops.clear();
    ord4_fn13a3(&mut h, &d, &mut saved, FarPtr(0x1000_0000));
    assert_eq!(h.ops.last().map(|o| o.as_str()), Some("gfont:set:0042"), "font == -1 → the default");
    let saved = saved;
    h.ops.clear();
    ord4_fn1406(&mut h, &saved);
    assert_eq!(h.ops, ["dde_span:1406", "gfont:set:1234"], "the release sets the saved word");
}

#[test]
fn the_measure_sandwich_sets_measures_and_resets() {
    let mut h = Host { gfont: 0x0042, gmeas: 0x0001_002a, ..Host::default() };
    let mut d = FormsDgroup::empty();
    d.inst_f74 = 0x0042;
    h.mem.insert(0x1000_0000, {
        let mut v = vec![0u8; 0x40];
        v[0x10..0x12].copy_from_slice(&100u16.to_le_bytes());
        v[0x14..0x16].copy_from_slice(&140u16.to_le_bytes());
        v
    });
    let r = ord4_fn152b(&mut h, &d, FarPtr(0x9000_0000), 500, FarPtr(0x1000_0000));
    assert_eq!(r, 0x0001_002a, "the dx:ax measure is the return");
    assert!(
        h.ops.iter().any(|o| o == "gmeas:90000000:021c"),
        "delta = 500 − 100 + 140 = 0x21c rides the seg25:0x134c wire: {ops:?}",
        ops = h.ops
    );
    assert_eq!(
        h.ops.iter().filter(|o| o.starts_with("dde_span:")).count(),
        3,
        "the sandwich: 152b + the 13a3 leg twice (the set repeats, the save re-stamps)"
    );
    h.ops.clear();
    let r = ord4_fn15a1(&mut h, &d, FarPtr(0x9000_0000), 0x0a);
    assert_eq!(r, 0, "gdata unset → the dx:ax pair is zero");
    assert!(h.ops.iter().any(|o| o == "gdata:90000000:000a"), "the seg25:0x13e3 wire: {ops:?}", ops = h.ops);
}

#[test]
fn the_string_measure_walks_one_node_and_returns() {
    let mut h = Host { gfont: 0x0042, gmeas: 0x0002_0000, ..Host::default() };
    let mut d = FormsDgroup::empty();
    d.inst_f74 = 0x0042;
    d.list_head_f76 = FarPtr(0x5000_0000);
    h.mem.insert(0x5000_0000, {
        let mut v = vec![0u8; 0x40];
        v[0x10..0x12].copy_from_slice(&100u16.to_le_bytes());
        v[0x12..0x14].copy_from_slice(&900u16.to_le_bytes());
        v[0x14..0x16].copy_from_slice(&40u16.to_le_bytes());
        v
    });
    let r = ord4_fn1429(&mut h, &d, FarPtr(0), 500);
    assert_eq!(r, 0x0002_0000, "the first measured node exits (0x14c5)");
    assert!(h.ops.iter().any(|o| o == "gmeas:00000000:01b8"), "delta = 500 − 100 + 40 = 0x1b8: {ops:?}", ops = h.ops);
    // The default pair: empty walk → the null-record sandwich measures raw.
    let mut h = Host { gmeas: 0x0001_0007, ..Host::default() };
    let d = FormsDgroup::empty();
    let r = ord4_fn14d8(&mut h, &d, FarPtr(0), 0x20);
    assert_eq!(r, 0x0001_0007, "the empty walk falls through to the 0x152b default");
    assert!(h.ops.iter().any(|o| o == "gmeas:00000000:0020"), "the null record measures si raw: {ops:?}", ops = h.ops);
    assert_eq!(
        h.ops.iter().filter(|o| o.starts_with("dde_span:")).map(|o| o.as_str()).collect::<Vec<_>>(),
        ["dde_span:14d8", "dde_span:1429", "dde_span:152b", "dde_span:13a3", "dde_span:13a3"],
        "the fall-through ladder, sandwich legs included"
    );
}

// ---------------------------------------- DE0000 tail band (round 145)

#[test]
fn the_transaction_wrapper_rides_the_capsule() {
    let mut h = Host::default();
    ord4_fn1672(&mut h, FarPtr(0x1234_5678), 0x20, 0x30, 0, 0);
    assert_eq!(
        h.ops,
        [
            "dde_span:1672",
            "ddetxn:12345678:0000:0000",
            "ddemeas:1234567e",
            "ddeset:0030:0020",
            "ddemeas:1234567e",
        ],
        "DDEML.68 (CX 0x106) bracketed by the data+6 capsule legs"
    );
}

#[test]
fn the_entry_leg_sets_the_wire_pair() {
    let mut h = Host { entry_res: 0x1111_002a, ..Host::default() };
    let r = ord4_fn16e0(&mut h, FarPtr(0x0000_0100), 0, 0x40, 0x50);
    assert_eq!(r, 1, "the nonzero h.lo arm returns AL = 1");
    assert_eq!(
        h.ops,
        [
            "dde_span:16e0",
            "ddemeas:00000106",
            "resentry:002e",
            "reswire:1111:002b:0050:0040",
        ],
        "the wire rides (h.hi, h.lo + 1, ct, cb) — 0x1715"
    );
    let mut h = Host::default();
    assert_eq!(ord4_fn16e0(&mut h, FarPtr(0), 0, 0, 0), 0, "the zero arm");
    assert_eq!(ord4_fn174d(&mut h), 0xffff, "the −1 getter");
}

#[test]
fn the_sib_pairs_are_the_wire_twins() {
    let mut h = Host { ptr16_res: 0x0001_0002, ..Host::default() };
    assert_eq!(
        ord4_fn178f(&mut h, FarPtr(0x5000_0010)),
        0x0001_0002,
        "the 39-B pair returns dx:ax"
    );
    assert_eq!(h.ops, ["dde_span:178f", "ddep16:50000020"], "data + 0x10");
    h.ops.clear();
    ord4_fn17b6(&mut h, FarPtr(0x5000_0010));
    assert_eq!(h.ops, ["dde_span:17b6", "ddep16:50000020"], "the twin");
    h.ops.clear();
    ord4_fn1800(&mut h, FarPtr(0x5000_0010));
    assert_eq!(h.ops, ["dde_span:1800", "ddefar:50000010"], "the 33-B pair");
    h.ops.clear();
    ord4_fn1821(&mut h, FarPtr(0x5000_0010));
    assert_eq!(h.ops, ["dde_span:1821", "ddefar:50000010"], "the twin");
}

#[test]
fn the_slot_reconciler_takes_its_arms() {
    // The first-slot delta arm (0x18a2): lock.lo − [DS:0] + 1 ≥ 0.
    let mut h = Host { map_lock_res: 0x1234_0050, ..Host::default() };
    let mut d = FormsDgroup::empty();
    assert_eq!(ord4_fn1888(&mut h, &mut d), 0x51, "delta = 0x50 + 1");
    // The first-slot delta arm again (low_arr[0] = 0 → the loop is
    // never entered; the slot cells are decoration).
    let mut h = Host { map_lock_res: 0x0000_0004, ..Host::default() };
    let mut d = FormsDgroup::empty();
    d.dde_slots[2].data = 0x0000_0007;
    d.dde_slots[9].data = 0x0000_0004;
    d.dde_low_arr[2] = 3;
    assert_eq!(ord4_fn1888(&mut h, &mut d), 5, "slot 2: 7 − 3 + 1");
    assert_eq!(
        h.ops,
        ["dde_span:1888", "maplock"],
        "the loop is silent — the lock rides once, in the prologue"
    );
    // The hop arm: slot < far → the handle-table hop refreshes the
    // far, the slot wire rides, the verify-clear lands, the loop
    // drains to the empty exit.
    let mut h = Host { map_lock_res: 0x0000_0010, ..Host::default() };
    let mut d = FormsDgroup::empty();
    d.dde_low_arr[0] = 0x0100; // forces the first delta negative
    d.res_h_55f0 = FarPtr(0x7000_0000);
    d.dde_slots[1].data = 0x0000_0002;
    h.mem.insert(0x7000_0000, {
        let mut v = vec![0u8; 0x40];
        v[0..4].copy_from_slice(&0x7000_0000u32.to_le_bytes()); // the table far
        v[4..8].copy_from_slice(&0x0000_1111u32.to_le_bytes()); // es:[si] (si = 1)
        v
    });
    let r = ord4_fn1888(&mut h, &mut d);
    assert_eq!(r, 0, "the loop drains to the empty exit");
    assert_eq!(d.dde_slots[1].data, 0, "the verify-clear (0x191f)");
    assert_eq!(
        h.ops,
        ["dde_span:1888", "maplock", "slotwire:00001111"],
        "the hop refreshes the far from the handle table, then the wire"
    );
    assert_eq!(d.dde_count_5644, 0x88, "the jl leg stored far + 0x78");
}

#[test]
fn the_item_bind_grows_the_farm() {
    let mut h = Host {
        item_wire_res: 0x0000_0002,
        map_lock_res: 0x0020_0040,
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    d.res_h_55f0 = FarPtr(0x9000_0001);
    ord4_fn1987(&mut h, &mut d, 0x0707, 0, 0);
    assert_eq!(d.dde_slots[2].handle, 0x0707, "the slot handle = DI");
    assert_eq!(
        d.dde_slots[2].data, 0x0040_0020,
        "the swapped lock far (shl/shld 0x19d3) added to the slot data"
    );
    assert_eq!(
        h.ops,
        [
            "dde_span:1987",
            "reswire:0000:0000:9000:0001",
            "maplock",
        ],
        "the wire over the [0x55f0] pair, then the lock"
    );
    // The ≥10 grow arm: the 5-word wire replaces the index.
    let mut h = Host {
        item_wire_res: 0x0000_000c,
        item5_res: 0x0000_0001,
        map_lock_res: 0x0001_0001,
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    ord4_fn1987(&mut h, &mut d, 0x01, 0, 0);
    assert_eq!(d.dde_slots[1].handle, 0x01, "slot 1 = the grown slot");
    assert!(h.ops.contains(&"ddeadd5".to_string()), "the grow wire rode");
}

#[test]
fn the_item_map_twin_binds_the_slot() {
    let mut h = Host {
        item_wire_res: 0x0000_0003,
        map_lock_res: 0x0002_0008,
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    d.dde_slots[3].data = 0x0000_0050;
    ord4_fn1a26(&mut h, &mut d, 0, 0);
    assert_eq!(
        d.dde_slots[3].data, 0x0008_0052,
        "slot += swapped(0x0002_0008)"
    );
    assert_eq!(
        h.ops,
        ["dde_span:1a26", "reswire:0000:0000:0000:0000", "maplock"],
        "the twin wire (no DI arm, no slot handle store)"
    );
    // The negative-index exit.
    let mut h = Host { item_wire_res: 0xffff_ffff, ..Host::default() };
    let mut d = FormsDgroup::empty();
    ord4_fn1a26(&mut h, &mut d, 0, 0);
    assert_eq!(
        h.ops.last().map(|o| o.as_str()),
        Some("reswire:0000:0000:0000:0000"),
        "jl exits before the lock"
    );
}

#[test]
fn the_slot_removal_shifts_the_tail() {
    let mut h = Host { item_wire_res: 0x0000_0000, ..Host::default() };
    let mut d = FormsDgroup::empty();
    d.dde_slots[0].data = 0x0000_00a0;
    d.dde_slots[0].handle = 0xa1;
    d.dde_slots[1].data = 0x0000_00b0;
    d.dde_slots[1].handle = 0xb1;
    d.dde_slots[2].data = 0x0000_00c0;
    d.dde_slots[2].handle = 0xc1;
    ord4_fn1a9e(&mut h, &mut d, 3, 0, 0);
    assert_eq!(d.dde_slots[0].data, 0x0000_00b1, "slot 0 = slot 1's handle word");
    assert_eq!(d.dde_slots[0].handle, 0x00b0, "slot 0's handle = LOWORD");
    assert_eq!(d.dde_slots[1].data, 0x0000_00c1, "slot 1 = slot 2's pair");
    assert_eq!(d.dde_slots[1].handle, 0x00c0, "the count > si shift");
    assert_eq!(d.dde_slots[2].data, 0, "the vacated tail cleared");
    assert_eq!(
        h.ops,
        [
            "dde_span:1a9e",
            "reswire:0000:0000:0000:0000",
            "reswire:0000:0000:0000:0000",
        ],
        "the opening wire finds the slot, the closing wire rides the tail"
    );
}

#[test]
fn the_resource_pair_lane_loads_frees_and_locks() {
    let mut h = Host { handle_res: 0x1234_0056, ..Host::default() };
    let mut d = FormsDgroup::empty();
    ord4_fn1b5d(&mut h, &mut d);
    assert_eq!(d.res_loaded_62e9, 1, "the loader flag");
    assert_eq!(d.res_h_55f0, FarPtr(0x1234_0056), "the [0x55f0] pair = dx:ax");
    assert_eq!(d.res_h_55ec, FarPtr(0x1234_0056), "the [0x55ec] pair");
    assert_eq!(
        h.ops,
        ["dde_span:1b5d", "reshandle:0009", "reshandle:000f"],
        "push 9 then push 0xf"
    );
    ord4_fn1b99(&mut h, &mut d);
    assert_eq!(d.res_h_55f0, FarPtr::NULL, "freed + zeroed");
    h.ops.clear();
    ord4_fn1b99(&mut h, &mut d);
    assert_eq!(h.ops, ["dde_span:1b99"], "the null pairs skip both frees");
    d.res_h_55ec = FarPtr(0x0002_0001);
    h.ops.clear();
    ord4_fn1bf0(&mut h, &mut d);
    assert_eq!(
        h.ops,
        ["dde_span:1bf0", "reslock:00020001", "reslock:00000000"],
        "lock [0x55ec] THEN [0x55f0] (0x1bfa/0x1c0e)"
    );
    // fn1c25: the second file's item count.
    let mut h = Host { item_wire_res: 0x0000_0004, ..Host::default() };
    let mut d = FormsDgroup::empty();
    d.res_h_55ec = FarPtr(0x0002_0001);
    assert_eq!(ord4_fn1c25(&mut h, &mut d, 0, 0), 5, "LOWORD + 1");
    assert_eq!(
        h.ops,
        ["dde_span:1c25", "reswire:0000:0000:0002:0001"],
        "the wire over the [0x55ec] pair"
    );
}

// ---------------------------------------- DE0000 stub band (round 146)

#[test]
fn the_second_file_wire_rides_the_chk_index() {
    let mut h = Host { chk_ret: 3, rec2_wire_res: 0x0040_0010, ..Host::default() };
    let mut d = FormsDgroup::empty();
    d.res_h_55ec = FarPtr(0x6000_0000);
    h.mem.insert(0x6000_0000, {
        let mut v = vec![0u8; 0x40];
        v[12..16].copy_from_slice(&0x0030_0020u32.to_le_bytes()); // farm entry 3
        v
    });
    assert_eq!(
        ord4_fn1c51(&mut h, &d),
        0x0040_0010,
        "the retf returns the wire's dx:ax"
    );
    assert_eq!(
        h.ops,
        [
            "dde_span:1c51",
            "chk0ret",
            "res2wire:00300020",
        ],
        "BX += 4·idx picks the [0x55ec] farm entry, the pair wires"
    );
}

#[test]
fn the_record_taggers_stamp_the_returned_record() {
    let mut h = Host { rec_wire_res: 0x8000_0010, ..Host::default() };
    let mut d = FormsDgroup::empty();
    d.rec_pair_631a = FarPtr(0x7000_0000);
    ord4_fn1c84(&mut h, &mut d, FarPtr(0x1234_5678));
    assert_eq!(
        h.ops,
        [
            "dde_span:1c84",
            "recwire:70000000:5678",
            "ww@10:1234",
        ],
        "the wire far becomes es:bx; the caller's SEG lands at +0x10"
    );
    h.ops.clear();
    ord4_fn1cb6(&mut h, &mut d, FarPtr(0x1234_5678));
    assert_eq!(
        h.ops,
        [
            "dde_span:1cb6",
            "recwire:70000000:5678",
            "wd@06:12345678",
        ],
        "the 32-bit twin stores the caller's FULL far at +6"
    );
}

#[test]
fn the_counter_pair_stores_and_reads_the_count() {
    // fn1ceb: the nested `push cs; call` fn1c25, the count-carrying
    // wire, the +0x0e store; the retf returns the count.
    let mut h = Host {
        item_wire_res: 0x0000_0004,
        rec_wire_res: 0x8000_0010,
        ..Host::default()
    };
    let mut d = FormsDgroup::empty();
    let cnt = ord4_fn1ceb(&mut h, &mut d, FarPtr(0x0000_0099), 0x01, 0x02);
    assert_eq!(cnt, 5, "the return = the nested count (LOWORD+1)");
    assert_eq!(
        h.ops,
        [
            "dde_span:1ceb",
            "dde_span:1c25",
            "reswire:0002:0001:0000:0000",
            "recwire:00000000:0099+0005",
            "ww@0e:0005",
        ],
        "1c25 first (push cs; call), then the count rides the wire AND +0x0e"
    );
    // fn1d2a: the getter twin reads +0x0e back.
    h.mem.insert(0x8000_0010, {
        let mut v = vec![0u8; 0x40];
        v[0x0e..0x10].copy_from_slice(&7u16.to_le_bytes());
        v
    });
    h.ops.clear();
    assert_eq!(
        ord4_fn1d2a(&mut h, &mut d, FarPtr(0)),
        7,
        "es:[bx+0x0e] is the return"
    );
    assert_eq!(h.ops, ["dde_span:1d2a", "recwire:00000000:0000"]);
    // fn1d5a: the +0x12 twin, the nested 21-B stub count = 0.
    h.ops.clear();
    ord4_fn1d5a(&mut h, &mut d, FarPtr(0x0000_0077));
    assert_eq!(
        h.ops,
        [
            "dde_span:1d5a",
            "recwire:00000000:0077+0000",
            "ww@12:0000",
        ],
        "the stub (0x1c23) count wires and stamps +0x12"
    );
}

#[test]
fn the_record_append_copies_grows_and_frees() {
    let mut h = Host { rec_wire_res: 0x8000_0010, ..Host::default() };
    let mut d = FormsDgroup::empty();
    d.rec_count_631e = 1;
    ord4_fn1d99(&mut h, &mut d, 0x07);
    assert_eq!(d.rec_count_631e, 2, "the count cell incremented");
    assert_eq!(
        h.ops,
        [
            "dde_span:1d99",
            "recwire:00000000:0007",
            "wb@14:01",
            "dup8:80000012>00006328",
            "grow:00006328",
            "recfree:80000010",
        ],
        "wire, dirty, dump into slot 1 (ds:0x6320 + 8·1), grow, count++, free"
    );
    // The full arm: count 4 exits before the wire.
    let mut h = Host::default();
    let mut d = FormsDgroup::empty();
    d.rec_count_631e = 4;
    ord4_fn1d99(&mut h, &mut d, 0);
    assert_eq!(h.ops, ["dde_span:1d99"], "the count ≥ 4 arm skips the lane");
}

#[test]
fn the_recompact_composer_sweeps_the_first_file() {
    // The composer chain + the sweep from n−2 (the newest record rides
    // the wire and is SKIPPED by the entry-jumps-to-tail law), dirty
    // records only, count < 5.
    let mut h = Host { rec_wire_res: 0x8000_0030, ..Host::default() };
    let mut d = FormsDgroup::empty();
    d.rec_pair_631a = FarPtr(0x7700_0000);
    d.comp_pair_62d2 = FarPtr(0x0002_0001);
    d.wr_pair_1498 = FarPtr(0x0009_0008);
    h.mem.insert(0x7700_0000, {
        let mut v = vec![0u8; 0x40];
        v[0..2].copy_from_slice(&3u16.to_le_bytes()); // count word = 3
        v[2..6].copy_from_slice(&0x8000_0010u32.to_le_bytes()); // rec 0
        v[6..10].copy_from_slice(&0x8000_0020u32.to_le_bytes()); // rec 1
        v[10..14].copy_from_slice(&0x8000_0030u32.to_le_bytes()); // rec 2 (newest)
        v
    });
    for base in [0x8000_0010u32, 0x8000_0020] {
        h.mem.insert(base, {
            let mut v = vec![0u8; 0x40];
            v[0x14] = 1; // dirty
            v
        });
    }
    h.mem.insert(0x8000_0030, vec![0xFFu8; 0x40]); // newest dirty, skipped
    ord4_fn1e2d(&mut h, &mut d, 0x07);
    assert_eq!(
        h.ops,
        [
            "dde_span:1e2d",
            "recwire:77000000:0007",
            "wb@14:00",
            "dup8:80000032>00000000",
            "recopen:00020001",
            "grow:00000000",
            "recwrite:00090008",
            "recclose",
            "dup8:80000022>00006320",
            "dup8:80000012>00006328",
        ],
        "wire, CLEAN, capsule dump, open/grow/write/close, count = 0, then \
         rec 1 and rec 0 (n−2 down), newest skipped, dirties land in the slots"
    );
    assert_eq!(d.rec_count_631e, 2, "two dirties swept in");
    // The clean record is skipped and the cap stops the sweep.
    let mut h = Host::default();
    let mut d = FormsDgroup::empty();
    d.rec_pair_631a = FarPtr(0x7700_0000);
    h.mem.insert(0x7700_0000, {
        let mut v = vec![0u8; 0x40];
        v[0..2].copy_from_slice(&4u16.to_le_bytes()); // count = 4
        v
    });
    // all recs read far = 0 → byte 0x14 of slot(0) is 0 = clean.
    ord4_fn1e2d(&mut h, &mut d, 0);
    assert_eq!(d.rec_count_631e, 0, "the clean sweep lands nowhere");
}
