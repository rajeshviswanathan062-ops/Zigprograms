const std = @import("std");

pub fn main() void {
    const r=fibonacci(1);
    std.debug.print("{d}",.{r} );
}

fn fibonacci(n:u8)u8
{
    if (n==0 or n==1)
    {
        return n;
    }
    else
    {
        return fibonacci(n-1)+fibonacci(n-2);
    }
}