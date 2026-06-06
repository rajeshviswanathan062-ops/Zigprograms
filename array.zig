const std=@import("std");
pub fn main() void
{
    const a=[5]i32{1,2,3,4,5};
    std.debug.print("{any}",.{a});
}