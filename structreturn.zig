const std=@import("std");
pub const User=struct
{
    power:u64=0,
    name: []const u8
};

pub const SUPER_POWER=9000;

pub fn init(name:[]const u8,power:u64)User
{
    return 
    .{
        .name=name,
        .power=power
    };
}

pub fn main()void
{
    var user=User{.power=9001,.name="Goku"};
    user=init("Goku",9001);
}