// law: port-authored parse cursor (ticket 005 §Scope). The seg-11c0 scanf
// templates are whitespace-literal readers (HHI_FORMAT.md:19-21); this cursor
// encodes the corpus-verified shape of that read: single-space separated
// decimal tokens, line-start-anchored section keywords, CRLF line endings.
// All bounds are checked — no panics on any input.

use crate::HhiError;

/// The three section keywords, as they appear at a line start.
pub(crate) const KEYWORDS: [&[u8]; 3] = [b"Char:", b"Chunk:", b"Map:"];

pub(crate) struct Cursor<'a> {
    pub input: &'a [u8],
    pub pos: usize,
}

impl<'a> Cursor<'a> {
    pub fn new(input: &'a [u8]) -> Cursor<'a> {
        Cursor { input, pos: 0 }
    }

    /// Error at the current position (line/col computed from the input).
    pub fn err(&self, message: impl Into<String>) -> HhiError {
        HhiError::at(self.input, self.pos, message)
    }

    /// Error at an explicit offset (for span-scoped messages).
    pub fn err_at(&self, offset: usize, message: impl Into<String>) -> HhiError {
        HhiError::at(self.input, offset, message)
    }

    /// Match a literal at the cursor or fail with context.
    pub fn eat(&mut self, token: &[u8]) -> Result<(), HhiError> {
        if self.input[self.pos..].starts_with(token) {
            self.pos += token.len();
            Ok(())
        } else {
            let end = (self.pos + 24).min(self.input.len());
            Err(self.err(format!(
                "expected {:?}, found {:?}",
                String::from_utf8_lossy(token),
                String::from_utf8_lossy(&self.input[self.pos..end])
            )))
        }
    }

    /// Read a decimal token (`-`? digits+) at the cursor; returns the value
    /// and the raw token bytes. No leading whitespace is skipped — the corpus
    /// law is single-space separation, enforced by the callers.
    pub fn int_token(&mut self) -> Result<(i32, Vec<u8>), HhiError> {
        let start = self.pos;
        if self.input.get(self.pos) == Some(&b'-') {
            self.pos += 1;
        }
        let digits_start = self.pos;
        while matches!(self.input.get(self.pos), Some(c) if c.is_ascii_digit()) {
            self.pos += 1;
        }
        if self.pos == digits_start {
            return Err(self.err("expected an integer"));
        }
        let raw = self.input[start..self.pos].to_vec();
        let text = std::str::from_utf8(&raw).expect("ASCII digits");
        let value = text
            .parse::<i32>()
            .map_err(|_| self.err_at(start, format!("integer `{}` does not fit i32", text)))?;
        Ok((value, raw))
    }

    /// Bytes from the cursor up to (exclusive) the next line-start section
    /// keyword, or to EOF. The cursor advances to that boundary.
    pub fn rest_to_boundary(&mut self) -> &[u8] {
        let end = self.boundary_from(self.pos);
        let span = &self.input[self.pos..end];
        self.pos = end;
        span
    }

    /// Offset of the next line-start section keyword at or after `from`
    /// (line start = file position 0 or preceded by `\n`), else EOF.
    ///
    /// Corpus law (verified over all 7 fixtures): every `Char:`/`Chunk:`/
    /// `Map:` occurrence is line-start anchored, so mid-line occurrences in
    /// dialogue can never split a record.
    pub fn boundary_from(&self, from: usize) -> usize {
        // Strictly after `from`: when called with the cursor parked on a
        // section keyword, that keyword itself must never match.
        let mut p = from + 1;
        while p < self.input.len() {
            if self.input[p - 1] == b'\n' && KEYWORDS.iter().any(|kw| self.input[p..].starts_with(kw))
            {
                return p;
            }
            p += 1;
        }
        self.input.len()
    }
}
