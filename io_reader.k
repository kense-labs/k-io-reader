namespace io_reader;

import std;

root struct Reader { data: u8[>..] = [], pos: i64 = 0 }
inline fn feed(s: Reader&, b: const u8[:]) { s.data.append(b); }
inline fn remaining(s: const Reader&) -> i64 { return s.data.len - s.pos; }
inline fn is_empty(s: const Reader&) -> bool { return s.pos >= s.data.len; }
inline fn peek_byte(s: const Reader&, out: u8&) -> bool {
    if s.pos >= s.data.len { return false; }
    out = s.data[s.pos];
    return true;
}
inline fn peek_until(s: Reader&, sep: u8, out: u8[>..]&) -> bool {
    let n = s.data.len;
    for i in s.pos..n {
        if s.data[i] == sep {
            out.append(s.data[s.pos..i]);
            return true;
        }
    }
    return false;
}
inline fn read_until(s: Reader&, sep: u8, out: u8[>..]&) -> bool {
    let n = s.data.len;
    for i in s.pos..n {
        if s.data[i] == sep {
            out.append(s.data[s.pos..i]);
            s.pos = i + 1;
            return true;
        }
    }
    return false;
}
inline fn read_exact(s: Reader&, n: i64, out: u8[>..]&) -> bool {
    if n < 0 || n > s.data.len - s.pos { return false; }
    out.append(s.data[s.pos..s.pos + n]);
    s.pos += n;
    return true;
}
inline fn consume(s: Reader&, n: i64) -> bool {
    if n < 0 || n > s.data.len - s.pos { return false; }
    s.pos += n;
    return true;
}
inline fn compact(s: Reader&) {
    if s.pos <= 0 { return; }
    let rem = s.data.len - s.pos;
    if rem <= 0 {
        s.data.clear();
        s.pos = 0;
        return;
    }
    var next: u8[>..] = [];
    next.append(s.data[s.pos..s.data.len]);
    s.data.clear();
    s.data.append(next);
    s.pos = 0;
}
