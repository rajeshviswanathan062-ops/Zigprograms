const std = @import("std");

const N: usize = 5;

const dx = [_]i32{ 2, 1, -1, -2, -2, -1, 1, 2 };
const dy = [_]i32{ 1, 2, 2, 1, -1, -2, -2, -1 };

pub fn main() !void {
    var board: [N][N]i32 = undefined;

    for (0..N) |i| {
        for (0..N) |j| {
            board[i][j] = -1;
        }
    }

    // Start from top-left corner
    board[0][0] = 0;

    const found = knightTourUtil(0, 0, 1, &board);

    if (!found) {
        std.debug.print("-1\n", .{});
        return;
    }

    for (board) |row| {
        for (row) |cell| {
            std.debug.print("{d:2} ", .{cell});
        }
        std.debug.print("\n", .{});
    }
}

fn isSafe(x: i32, y: i32, board: *[N][N]i32) bool {
    return x >= 0 and
        y >= 0 and
        x < N and
        y < N and
        board[@intCast(x)][@intCast(y)] == -1;
}

fn knightTourUtil(
    x: i32,
    y: i32,
    step: i32,
    board: *[N][N]i32,
) bool {
    if (step == N * N)
        return true;

    for (0..8) |i| {
        const nx = x + dx[i];
        const ny = y + dy[i];

        if (isSafe(nx, ny, board)) {
            board[@intCast(nx)][@intCast(ny)] = step;

            if (knightTourUtil(nx, ny, step + 1, board))
                return true;

            // Backtrack
            board[@intCast(nx)][@intCast(ny)] = -1;
        }
    }

    return false;
}