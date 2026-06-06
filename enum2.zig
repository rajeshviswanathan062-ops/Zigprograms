const std=@import("std");
fn arrivalTimeDesc(minutes:u16,is_late:bool)[]const u8
{
    switch(minutes)
    {
        0=>return "arrived",
        1,2=>return "soon",
        3...5=>return "no more than 5 minutes",
        else=>{
            if(!is_late)
                return "sorry, it'll be a while";
            return "never";
        }
    }
}

pub fn main()void
{
    const r=arrivalTimeDesc(1,true);
    std.debug.print("{s}",.{r});
}