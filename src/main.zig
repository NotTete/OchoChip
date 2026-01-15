const std = @import("std");
const Instruction = @import("instruction.zig").Instruction;
const InstructionError = @import("instruction.zig").InstructionError;

pub fn main() !void {
    const code = 0x1ABC;
    const instruction = try Instruction.decode(code);
    const encoded = instruction.encode();
    std.debug.print("Original code: {x:0>4}\nInstruction: {any}\nEncoded code: {x:0>4}\n", .{ code, instruction, encoded });
}
