const std = @import("std");

pub fn main() void {
    var arr=[6]i32{2,6,1,5,3,4};
    const r=sort(&arr);
    std.debug.print("{any}", .{r});
}

fn sort(arr:[]const i32)void
{
    var temp:i32=0;
    for (0..arr.len) |i|
    {
        for (i..arr.len) |j|
        {
            if (arr[i]>arr[j])
            {
                temp=arr[i];
                arr[i]=arr[j];
                arr[j]=temp;
            }
        }
    }
}