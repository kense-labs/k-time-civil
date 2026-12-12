import std;
import time_civil from "..";
fn main() {
    var d = time_civil::Date { .. }; assert(time_civil::from_unix(-1, d) == 0 && d.year == 1969 && d.month == 12 && d.day == 31);
    var b = time_civil::Date { .. }; assert(time_civil::add_days(d, 1, b) == 0 && b.year == 1970 && b.month == 1 && b.day == 1);
    let stamp, ok = time_civil::midnight_utc(b); assert(ok && stamp == 0);
    assert(time_civil::civil_diagnostic(time_civil::add_days(d, 9223372036854775807, b)) == "outside years 1-9999" && b.year == 1970);
    assert(time_civil::add_days(d, -9223372036854775807 - 1, b) == 2 && b.year == 1970);
    assert(time_civil::from_unix(951782400, b) == 0 && b.year == 2000 && b.month == 2 && b.day == 29);
    assert(time_civil::from_unix(253402300800, b) == 2 && b.day == 29);
    assert(time_civil::from_unix(-62135596800, b) == 0 && b.year == 1 && time_civil::ordinal(b) == 0);
    assert(time_civil::from_unix(253402300799, b) == 0 && b.year == 9999 && b.day == 31);
    assert(time_civil::add_days(d, 1, b) == 0 && b.year == 1970 && d.year == 1969);
    for i in 146097 { assert(time_civil::from_ordinal(i, b) == 0 && time_civil::ordinal(b) == i); }
    print("E2E OK");
}
