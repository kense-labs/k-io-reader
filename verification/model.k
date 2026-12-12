import std;
import io_reader from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 26 { var r = io_reader::Reader { .. }; var out: u8[>..] = []; let line = "abcdefghijkl"[..i % 13]; io_reader::feed(r, line); if i >= 13 { io_reader::feed(r, ":"); } let ok = io_reader::peek_until(r, ':', out); law(i, i >= 13, ok, r.pos == 0 && (if i >= 13 { out == line } else { out.len == 0 })); }
}
