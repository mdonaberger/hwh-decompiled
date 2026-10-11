//! Big-endian / little-endian byte readers for raw byte slices.
//!
//! Ported from `hollywood-asset-dumper/src/byter.rs` (proven against the game's
//! forks). Keep function shapes identical to the dumper.

#![allow(dead_code)]

pub struct ByteReader<'a> {
    pub data: &'a [u8],
    pub pos: usize,
}

impl<'a> ByteReader<'a> {
    pub fn new(data: &'a [u8]) -> Self {
        Self { data, pos: 0 }
    }

    pub fn remaining(&self) -> usize {
        self.data.len().saturating_sub(self.pos)
    }

    pub fn seek(&mut self, pos: usize) {
        self.pos = pos;
    }

    /// Read a big-endian u16, advancing 2 bytes.
    pub fn read_u16be(&mut self) -> Option<u16> {
        if self.pos + 2 > self.data.len() {
            return None;
        }
        let v = u16::from_be_bytes([self.data[self.pos], self.data[self.pos + 1]]);
        self.pos += 2;
        Some(v)
    }

    /// Read a little-endian u32, advancing 4 bytes.
    pub fn read_u32le(&mut self) -> Option<u32> {
        if self.pos + 4 > self.data.len() {
            return None;
        }
        let v = u32::from_le_bytes([
            self.data[self.pos],
            self.data[self.pos + 1],
            self.data[self.pos + 2],
            self.data[self.pos + 3],
        ]);
        self.pos += 4;
        Some(v)
    }

    /// Read a big-endian u32, advancing 4 bytes.
    pub fn read_u32be(&mut self) -> Option<u32> {
        if self.pos + 4 > self.data.len() {
            return None;
        }
        let v = u32::from_be_bytes([
            self.data[self.pos],
            self.data[self.pos + 1],
            self.data[self.pos + 2],
            self.data[self.pos + 3],
        ]);
        self.pos += 4;
        Some(v)
    }

    /// Read a big-endian i16, advancing 2 bytes.
    pub fn read_i16be(&mut self) -> Option<i16> {
        self.read_u16be().map(|v| v as i16)
    }
}

/// Read a big-endian u16 at a fixed offset (no cursor state).
pub fn u16be_at(data: &[u8], offset: usize) -> Option<u16> {
    if offset + 2 > data.len() {
        return None;
    }
    Some(u16::from_be_bytes([data[offset], data[offset + 1]]))
}

/// Read a big-endian u32 at a fixed offset.
pub fn u32be_at(data: &[u8], offset: usize) -> Option<u32> {
    if offset + 4 > data.len() {
        return None;
    }
    Some(u32::from_be_bytes([
        data[offset],
        data[offset + 1],
        data[offset + 2],
        data[offset + 3],
    ]))
}

/// Read a little-endian u32 at a fixed offset.
pub fn u32le_at(data: &[u8], offset: usize) -> Option<u32> {
    if offset + 4 > data.len() {
        return None;
    }
    Some(u32::from_le_bytes([
        data[offset],
        data[offset + 1],
        data[offset + 2],
        data[offset + 3],
    ]))
}

/// Read a big-endian i16 at a fixed offset.
pub fn i16be_at(data: &[u8], offset: usize) -> Option<i16> {
    u16be_at(data, offset).map(|v| v as i16)
}

/// Read a little-endian u16 at a fixed offset.
pub fn u16le_at(data: &[u8], offset: usize) -> Option<u16> {
    if offset + 2 > data.len() {
        return None;
    }
    Some(u16::from_le_bytes([data[offset], data[offset + 1]]))
}
