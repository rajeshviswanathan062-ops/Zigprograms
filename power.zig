const std = @import("std");

pub fn main() void {
    const r=power(2,2);
    std.debug.print("{any}", .{r});
}

fn power(a:u8,b:u8)u8
{
    if (b==1)
    {
        return a;
    }
    else
    {
        if (b%2==0)
        {
            return power(a,b/2)*power(a,b/2);
        }
        else
        {
            return power(a,b/2)*power(a,b/2)*a;
        }
    }
}