namespace time_civil;
import std;
struct Date { year: i64 = 1, month: i64 = 1, day: i64 = 1 }
const LENGTHS:  i64[12] = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31];
const CUM_DAYS: i64[12] = [0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334];
inline fn civil_diagnostic(rc: i64) -> const u8[:] { if rc == 0 { return "ok"; } if rc == 1 { return "invalid date"; } return "outside years 1-9999"; }
inline fn month_days(y: i64, m: i64) -> i64 {
    if y < 1 || y > 9999 || m < 1 || m > 12 { return 0; }
    if m == 2 && (y & 3) == 0 && (y % 100 != 0 || y % 400 == 0) { return 29; }
    return LENGTHS[m - 1];
}
inline fn before_year(y: i64) -> i64 {
    if y < 1 || y > 10000 { return -1; } let n = y - 1; return 365 * n + (n >> 2) - n / 100 + n / 400;
}
// Zero-based day from 0001-01-01, or -1 for a malformed date.
inline fn ordinal(date: Date) -> i64 {
    if date.day < 1 || date.day > month_days(date.year, date.month) { return -1; }
    let mi = date.month - 1;
    let cd = if mi >= 0 && mi < 12 { CUM_DAYS[mi] } else { 0 };
    let leap = if date.month > 2 && (date.year & 3) == 0 && (date.year % 100 != 0 || date.year % 400 == 0) { 1 } else { 0 };
    return before_year(date.year) + cd + leap + date.day - 1;
}
inline fn from_ordinal(n: i64, out: Date&) -> i64 {
    if n < 0 || n >= 3652059 { return 2; }
    let z = n + 306;
    let era = z / 146097;
    let doe = z - era * 146097;
    let yoe = (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365;
    let y0 = yoe + era * 400;
    let doy = doe - (365 * yoe + (yoe >> 2) - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    let day = doy - (153 * mp + 2) / 5 + 1;
    let month = if mp < 10 { mp + 3 } else { mp - 9 };
    out.year = y0 + (if month <= 2 { 1 } else { 0 }); out.month = month; out.day = day; return 0;
}
inline fn add_days(date: Date, delta: i64, out: Date&) -> i64 {
    let n = ordinal(date); if n < 0 { return 1; }
    if delta < -n || delta > 3652058 - n { return 2; } return from_ordinal(n + delta, out);
}
inline fn from_unix(seconds: i64, out: Date&) -> i64 {
    if seconds < -62135596800 || seconds > 253402300799 { return 2; }
    return from_ordinal((seconds + 62135596800) / 86400, out);
}
inline fn midnight_utc(date: Date) -> i64, bool {
    let n = ordinal(date); if n < 0 { return 0, false; } return (n - 719162) * 86400, true;
}
