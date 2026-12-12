namespace io_reader;

import std;

root struct Reader { data: u8[>..] = [], pos: i64 = 0 }
fn feed(s: Reader&, b: const u8[:]) { s.data.append(b); }
fn peek_until(s: Reader&, sep: u8, out: u8[>..]&) -> bool {
    for i in s.pos..s.data.len { if s.data[i] == sep { out.append(s.data[s.pos..i]); return true; } } return false;
}
fn consume(s: Reader&, n: i64) -> bool { if n < 0 || n > s.data.len - s.pos { return false; } s.pos += n; return true; }
