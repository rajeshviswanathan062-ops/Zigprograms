 std=@import("std");
pub fn main() void
{
    const power=0;
    const super=if(power>9000)true else false;
    std.debug.print("{any}",.{super});
}