import std;
import linalg_strides from "..";

fn main() {
    let v = linalg_strides::view_stride(12, 0, 3, 4, 4, 1);
    assert(v.ok && v.contiguous && v.max_index == 11);
    var vmut = v;
    assert(linalg_strides::at_index(vmut, 2, 3) == 11);

    let oob = linalg_strides::view_stride(11, 0, 3, 4, 4, 1);
    assert(!oob.ok && oob.rc == 2);
    assert(linalg_strides::strides_diagnostic(oob.rc) == "view exceeds backing buffer");

    let tv = linalg_strides::view_stride(12, 1, 2, 3, 1, 3);
    assert(tv.ok && !tv.contiguous && tv.max_index == 8);

    let bad_shape = linalg_strides::view_stride(12, 0, 0, 4, 4, 1);
    assert(!bad_shape.ok && bad_shape.rc == 1);
    assert(linalg_strides::strides_diagnostic(0) == "ok");
    assert(linalg_strides::strides_diagnostic(1) == "invalid view shape or stride");
    print("E2E OK");
}
