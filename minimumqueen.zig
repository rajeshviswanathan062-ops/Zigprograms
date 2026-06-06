const std = @import("std");

const N: usize = 8;
const M: usize = 8;

fn storeLayout(board: *const [N][M]bool, allocator: std.mem.Allocator) ![]u8 {
    var list = std.ArrayList(u8).empty;
    defer list.deinit(allocator);

    for (0..N) |i| {
        for (0..M) |j| {
            try list.writer(allocator).print("{s} ", .{
                if (board[i][j]) "Q" else "X",
            });
        }
        try list.append(allocator, '\n');
    }

    return try list.toOwnedSlice(allocator);
}

fn isAttacked(board: *const [N][M]bool, row: usize, col: usize) bool {
    for (0..N) |i| {
        if (board[i][col]) return true;
    }

    for (0..M) |j| {
        if (board[row][j]) return true;
    }

    const limit = @min(N, M);

    for (0..limit) |i| {
        if (row >= i and col >= i and board[row - i][col - i])
            return true;

        if (row >= i and col + i < M and board[row - i][col + i])
            return true;

        if (row + i < N and col >= i and board[row + i][col - i])
            return true;

        if (row + i < N and col + i < M and board[row + i][col + i])
            return true;
    }

    return false;
}

fn placeQueen(
    board: *[N][M]bool,
    count_so_far: usize,
    min_count: *usize,
    layout: *[]u8,
    allocator: std.mem.Allocator,
) !void {
    if (count_so_far >= min_count.*)
        return;

    var all_attacked = true;

    outer: for (0..N) |i| {
        for (0..M) |j| {
            if (!isAttacked(board, i, j)) {
                all_attacked = false;
                break :outer;
            }
        }
    }

    if (all_attacked) {
        min_count.* = count_so_far;

        allocator.free(layout.*);
        layout.* = try storeLayout(board, allocator);

        return;
    }

    for (0..N) |i| {
        for (0..M) |j| {
            if (!isAttacked(board, i, j)) {
                board[i][j] = true;

                try placeQueen(
                    board,
                    count_so_far + 1,
                    min_count,
                    layout,
                    allocator,
                );

                board[i][j] = false;
            }
        }
    }
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();

    const allocator = gpa.allocator();

    var board = [_][M]bool{[_]bool{false} ** M} ** N;

    var min_count: usize = std.math.maxInt(usize);
    var layout: []u8 = try allocator.dupe(u8, "");
    defer allocator.free(layout);

    try placeQueen(
        &board,
        0,
        &min_count,
        &layout,
        allocator,
    );

    std.debug.print("{}\n", .{min_count});
    std.debug.print("\nLayout:\n{s}", .{layout});
}