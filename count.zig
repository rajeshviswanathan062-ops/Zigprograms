const std = @import("std");

pub fn main() void {
    const arr=[2]u32{1,2};
    const r=count(&arr);
    std.debug.print("{any}", .{r});
}

fn count(arr:[]const u32)i32
{
    var icount=0;
    for(0..arr.len)|_|
    {
        icount=icount+1;
    }
    return icount;
}