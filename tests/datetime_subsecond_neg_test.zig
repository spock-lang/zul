const std = @import("std");
const zul = @import("zul");

test "DateTime.date: negative sub-second timestamps before 1970 must not round date forward by 1 day" {
    // 1969-12-31T23:59:59.500000Z has micros = -500_000.
    const dt = try zul.DateTime.initUTC(1969, 12, 31, 23, 59, 59, 500_000);
    const d = dt.date();
    try std.testing.expectEqual(@as(i16, 1969), d.year);
    try std.testing.expectEqual(@as(u8, 12), d.month);
    try std.testing.expectEqual(@as(u8, 31), d.day);

    // Also check earlier pre-epoch sub-second boundary (1969-01-01T23:59:59.000001Z).
    const dt2 = try zul.DateTime.initUTC(1969, 1, 1, 23, 59, 59, 1);
    const d2 = dt2.date();
    try std.testing.expectEqual(@as(i16, 1969), d2.year);
    try std.testing.expectEqual(@as(u8, 1), d2.month);
    try std.testing.expectEqual(@as(u8, 1), d2.day);
}
