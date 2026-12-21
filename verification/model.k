import std;
import io_reader from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 26 {
        var r = io_reader::Reader { .. };
        var out: u8[>..] = [];
        let line = "abcdefghijkl"[..i % 13];
        io_reader::feed(r, line);
        if i >= 13 { io_reader::feed(r, ":"); }
        let ok = io_reader::peek_until(r, ':', out);
        var tok: u8[>..] = [];
        let rok = io_reader::read_until(r, ':', tok);
        io_reader::compact(r);
        let post = rok == ok && (if i >= 13 { out == line && tok == line && io_reader::is_empty(r) } else { out.len == 0 && io_reader::remaining(r) == line.len });
        law(i, i >= 13, ok, post);
    }
    for n in 0..8 {
        var r = io_reader::Reader { .. };
        io_reader::feed(r, "012345");
        var out: u8[>..] = [];
        let ok = io_reader::read_exact(r, n, out);
        let expected = n <= 6;
        let post = if expected { out == "012345"[..n] && io_reader::remaining(r) == 6 - n } else { out.len == 0 && io_reader::remaining(r) == 6 };
        law(26 + n, expected, ok, post);
    }
}
