const std = @import("std");

const N: usize = 4;

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();

    const allocator = gpa.allocator();

    var mat: [N][N]i32 = [_][N]i32{[_]i32{0} ** N} ** N;

    var result = std.ArrayList([N]i32).empty;
    defer result.deinit(allocator);

    try placeQueens(0, &mat, &result, allocator);

    for (result.items) |ans| {
        for (ans) |v| {
            std.debug.print("{} ", .{v});
        }
        std.debug.print("\n", .{});
    }
}

fn isSafe(mat: *[N][N]i32, row: usize, col: usize) bool {
    // Check column
    for (0..row) |i| {
        if (mat[i][col] == 1)
            return false;
    }

    // Upper-left diagonal
    var r: isize = @intCast(row);
    var c: isize = @intCast(col);

    while (r >= 0 and c >= 0) {
        if (mat[@intCast(r)][@intCast(c)] == 1)
            return false;

        r -= 1;
        c -= 1;
    }

    // Upper-right diagonal
    r = @intCast(row);
    c = @intCast(col);

    while (r >= 0 and c < N) {
        if (mat[@intCast(r)][@intCast(c)] == 1)
            return false;

        r -= 1;
        c += 1;
    }

    return true;
}

fn placeQueens(
    row: usize,
    mat: *[N][N]i32,
    result: *std.ArrayList([N]i32),
    allocator: std.mem.Allocator,
) !void {
    if (row == N) {
        var ans: [N]i32 = undefined;
        var idx: usize = 0;

        for (0..N) |i| {
            for (0..N) |j| {
                if (mat[i][j] == 1) {
                    ans[idx] = @as(i32, @intCast(j + 1));
                    idx += 1;
                }
            }
        }

        try result.append(allocator, ans);
        return;
    }

    for (0..N) |col| {
        if (isSafe(mat, row, col)) {
            mat[row][col] = 1;

            try placeQueens(row + 1, mat, result, allocator);

            // backtrack
            mat[row][col] = 0;
        }
    }
}