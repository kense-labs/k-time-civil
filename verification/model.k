import std;
import time_civil from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let years = [4, 100, 400, 1600, 1700, 1800, 1900, 1969, 1970, 2000, 2024, 2100, 2400, 9999];
    let feb = [29, 28, 29, 29, 28, 28, 28, 28, 28, 29, 29, 28, 29, 28];
    var k = 0; for i in years.len { for day in 26..31 { for shift in 7 {
        let d = time_civil::Date { year: years[i], month: 2, day: day }; var out = time_civil::Date { .. };
        let rc = time_civil::add_days(d, shift - 3, out); let want = day <= feb[i]; let result = day + shift - 3; let march = result > feb[i];
        var ok = rc == 1 && out.year == 1 && out.month == 1 && out.day == 1;
        if want { ok = out.year == years[i] && out.month == (if march { 3 } else { 2 }) && out.day == (if march { result - feb[i] } else { result }); }
        law(k, want, rc == 0, ok && d.day == day); k += 1;
    } } }
}
