import std;
import io_reader from "..";

fn main() {
    var s = io_reader::Reader { .. };
    var out: u8[>..] = [];
    io_reader::feed(s, "ab");
    assert(!io_reader::peek_until(s, ':', out));
    io_reader::feed(s, "c:d:");
    assert(io_reader::peek_until(s, ':', out) && out == "abc" && s.pos == 0);
    assert(io_reader::consume(s, 4) && io_reader::peek_until(s, ':', out) && out == "abcd");

    var r2 = io_reader::Reader { .. };
    assert(io_reader::is_empty(r2) && io_reader::remaining(r2) == 0);
    io_reader::feed(r2, "hello:world");
    var ch: u8 = 0;
    assert(io_reader::peek_byte(r2, ch) && ch == 'h' && io_reader::remaining(r2) == 11);
    var tok: u8[>..] = [];
    assert(io_reader::read_until(r2, ':', tok) && tok == "hello" && io_reader::remaining(r2) == 5);
    io_reader::compact(r2);
    assert(r2.pos == 0 && io_reader::remaining(r2) == 5);
    var rest: u8[>..] = [];
    assert(!io_reader::read_exact(r2, 6, rest));
    assert(io_reader::read_exact(r2, 5, rest) && rest == "world" && io_reader::is_empty(r2));
    print("E2E OK");
}
