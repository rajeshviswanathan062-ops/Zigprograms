const std = @import("std");

pub fn main() void {
    var str = [_]u8{ 'A', 'B', 'C' };

    permute(str[0..], 0, str.len - 1);
}

fn permute(s: []u8, l: usize, r: usize) void {
    if (l == r) {
        std.debug.print("{s}\n", .{s});
        return;
    }

    for (l..r + 1) |i| {
        swap(u8, &s[l], &s[i]);
        permute(s, l + 1, r);
        swap(u8, &s[l], &s[i]);
    }
}

fn swap(comptime T: type, a: *T, b: *T) void {
    const temp = a.*;
    a.* = b.*;
    b.* = temp;
}