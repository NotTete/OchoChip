pub const instruction = @import("instruction.zig");
pub const test_instruction = @import("test_instruction.zig");
test {
    @import("std").testing.refAllDecls(@This());
}
