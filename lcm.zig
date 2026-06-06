const std = @import("std");

pub fn main() void {
    const r=lcm(6,4);
    std.debug.print("{any}", .{r});
}

fn gcd(a:u8,b:u8)u8
{
    if (a%b==0)
    {
        return b;
    }
    else
    {
        return gcd(b,a%b);
    }
}

fn lcm(a:u8,b:u8)u8
{
    return a*b/gcd(a,b);
}