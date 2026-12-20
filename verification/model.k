import std;
import linalg_strides from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for buf_len in 5..9 {
        for off in 0..3 {
            for sr in 1..3 {
                for sc in 1..3 {
                    let res = linalg_strides::view_stride(buf_len, off, 2, 3, sr, sc);
                    let max_i = off + sr + 2 * sc;
                    let exp = max_i < buf_len;
                    let post = if exp {
                        res.rc == 0 && res.max_index == max_i && res.contiguous == (sc == 1 && sr == 3)
                    } else {
                        res.rc == 2
                    };
                    law(idx, exp, res.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
