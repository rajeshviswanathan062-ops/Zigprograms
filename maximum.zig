const std = @import("std");

pub fn main() void {
    const arr=[2]u32{1,2};
    const r=maximum(&arr);
    std.debug.print("{any}", .{r});
}

fn maximum(arr:[]const u32)u32
{
    var imaximum=arr[0];
    for(1..arr.len)|i|
    {
        if (arr[i]>imaximum)
        {
            imaximum=arr[i];
        }
    }
    return imaximum;
}