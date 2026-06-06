const std = @import("std");

pub fn main() void {
    const r=ackermann(4,1);
    std.debug.print("{any}", .{r});
}

fn ackermann(m:i32,n:i32)i32
{
    if (m==0)
    {
        return n+1;
    }
    else if (m>0 and n==0)
    {
        return ackermann(m-1,1);
    }
    else if (m>0 and n>0)
    {
        return ackermann(m-1,ackermann(m,n-1));
    }
    else
    {
        return n+1;
    }
}