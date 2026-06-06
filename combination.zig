const std = @import("std");

pub fn main() void {
    const r=combination(3,2);
    std.debug.print("{any}",.{r} );
}

fn factorial(i:u64)u64
{
    if(i==0)
    {
        return 1;
    }
    else
    {
        return factorial(i-1)*i;
    }
}

fn permutation(n:u64,r:u64)u64
{
    return factorial(n)/factorial(n-r);
}

fn combination(n:u64,r:u64)u64
{
    return permutation(n,r)/factorial(r);
}