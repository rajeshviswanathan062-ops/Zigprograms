const std = @import("std");

pub fn main() void {
    const arr=[2]u32{1,2};
    const r=sum(&arr);
    std.debug.print("{any}", .{ r });
}

fn sum(arr:[]const u32)i32
{
    var isum=0;
    for(0..arr.len)|i|
    {
        isum+=arr[i];
    }
    return isum;
}