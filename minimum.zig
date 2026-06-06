const std = @import("std");

pub fn main() void {
    const arr=[2]u32{1,2};
    const r=minimum(&arr);
    std.debug.print("{any}", .{r});
}

fn minimum(arr:[]const u32)u32
{
    var iminimum=arr[0];
    for(1..arr.len)|i|
    {
        if (arr[i]<iminimum)
        {
            iminimum=arr[i];
        }
    }
    return iminimum;
}