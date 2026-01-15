pub const instruction = @import("instruction.zig");

test {
    @import("std").testing.refAllDecls(@This());
}
