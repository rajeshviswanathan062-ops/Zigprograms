 std=@import("std");
pub fn main() void
{
    const sum=add(1999,2);
    std.debug.print("{d}",.{sum});
}

fn add(a:i64,b:i64)i64
{
    return a+b;
}
