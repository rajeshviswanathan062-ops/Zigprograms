const std = @import("std");

pub fn main() void {
    const arr=[5]u32{2,3,4,10,40};
    const r=search(&arr,0,arr.len,10);
    std.debug.print("{any}", .{r});
}

fn search(arr:[]const u32,low:usize,high:usize,x:i32)i32
{
    const mid=@divTrunc(low+high,2);
    if (arr[mid]==x)
    {
        return @intCast(mid);
    }
    if (arr[mid]>x)
    {
        return search(arr,low,mid-1,x);
    }
    if (arr[mid]<x)
    {
        return search(arr,mid+1,high,x);
    }
    return -1;
}