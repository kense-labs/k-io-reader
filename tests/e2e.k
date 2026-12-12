import std;
import io_reader from "..";

fn main() {
    var s = io_reader::Reader { .. }; var out: u8[>..] = []; io_reader::feed(s, "ab"); assert(!io_reader::peek_until(s, ':', out)); io_reader::feed(s, "c:d:"); assert(io_reader::peek_until(s, ':', out) && out == "abc" && s.pos == 0); assert(io_reader::consume(s, 4) && io_reader::peek_until(s, ':', out) && out == "abcd");
    print("E2E OK");
}
