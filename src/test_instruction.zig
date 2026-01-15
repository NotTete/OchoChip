test "Decode and encode clear instruction" {
    const instruction = Instruction{ .clear = {} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode draw sprite instruction" {
    const instruction = Instruction{ .draw_sprite = .{ .reg1 = 2, .reg2 = 0xD, .value = 5 } };
    const code = 0xD2D5;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode return instruction" {
    const instruction = Instruction{ .ret = {} };
    const code = 0x00EE;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode call instruction" {
    const instruction = Instruction{ .call = .{ .addr = 0x123 } };
    const code = 0x2123;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode jump instruction" {
    const instruction = Instruction{ .jump = .{ .addr = 0x321 } };
    const code = 0x1321;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode jump relative instruction" {
    const instruction = Instruction{ .jump_rel = .{ .addr = 0x123 } };
    const code = 0xB123;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional register value instruction" {
    const instruction = Instruction{ .cond_rv = .{ .value = 0xFD, .reg = 1 } };
    const code = 0x31FD;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional register register instruction" {
    const instruction = Instruction{ .cond_rr = .{ .reg1 = 3, .reg2 = 0xA } };
    const code = 0x53A0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional key instruction" {
    const instruction = Instruction{ .cond_key = .{ .reg = 3 } };
    const code = 0xE39E;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional not equal register value instruction" {
    const instruction = Instruction{ .cond_neq_rv = .{ .reg = 0, .value = 0x12 } };
    const code = 0x4012;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional not equal register register instruction" {
    const instruction = Instruction{ .cond_neq_rr = .{ .reg1 = 0xE, .reg2 = 3 } };
    const code = 0x9E30;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional not equal key instruction" {
    const instruction = Instruction{ .cond_neq_key = .{ .reg = 0 } };
    const code = 0xE0A1;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set value instruction" {
    const instruction = Instruction{ .set_val = .{ .reg = 1, .value = 0x32 } };
    const code = 0x6132;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode add value instruction" {
    const instruction = Instruction{ .add_val = .{ .reg = 1, .value = 0x32 } };
    const code = 0x7132;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set instruction" {
    const instruction = Instruction{ .set = .{ .reg1 = 3, .reg2 = 1 } };
    const code = 0x8310;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode add instruction" {
    const instruction = Instruction{ .add = .{ .reg1 = 2, .reg2 = 3 } };
    const code = 0x8234;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode subtract instruction" {
    const instruction = Instruction{ .sub = .{ .reg1 = 2, .reg2 = 3 } };
    const code = 0x8235;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode inverse subtract instruction" {
    const instruction = Instruction{ .inv_sub = .{ .reg1 = 4, .reg2 = 3 } };
    const code = 0x8437;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode bitwise or instruction" {
    const instruction = Instruction{ .bit_or = .{ .reg1 = 0, .reg2 = 3 } };
    const code = 0x8031;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode bitwise and instruction" {
    const instruction = Instruction{ .bit_and = .{ .reg1 = 1, .reg2 = 0xD } };
    const code = 0x81D2;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode bitwise xor instruction" {
    const instruction = Instruction{ .bit_xor = .{ .reg1 = 0, .reg2 = 4 } };
    const code = 0x8043;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode shift left instruction" {
    const instruction = Instruction{ .shift_left = .{ .reg1 = 3, .reg2 = 4 } };
    const code = 0x834E;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode shift right instruction" {
    const instruction = Instruction{ .shift_right = .{ .reg1 = 4, .reg2 = 5 } };
    const code = 0x8456;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set i register instruction" {
    const instruction = Instruction{ .set_i = .{ .addr = 0x456 } };
    const code = 0xA456;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode add i register instruction" {
    const instruction = Instruction{ .add_i = .{ .reg = 2 } };
    const code = 0xF21E;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set i to sprite instruction" {
    const instruction = Instruction{ .set_i_sprite = .{ .reg = 0xA } };
    const code = 0xFA29;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode dump to memory instruction" {
    const instruction = Instruction{ .dump = .{ .reg = 0xB } };
    const code = 0xFB55;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode load from memory instruction" {
    const instruction = Instruction{ .load = .{ .reg = 0xC } };
    const code = 0xFC65;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode key instruction" {
    const instruction = Instruction{ .key = .{ .reg = 0x1 } };
    const code = 0xF10A;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode bcd instruction" {
    const instruction = Instruction{ .bcd = .{ .reg = 2 } };
    const code = 0xF233;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode get delay timer instruction" {
    const instruction = Instruction{ .get_delay = .{ .reg = 2 } };
    const code = 0xF207;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set delay timer instruction" {
    const instruction = Instruction{ .set_delay = .{ .reg = 4 } };
    const code = 0xF415;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set sound timer instruction" {
    const instruction = Instruction{ .set_sound = .{ .reg = 2 } };
    const code = 0xF218;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode random instruction" {
    const instruction = Instruction{ .rand = .{ .reg = 1, .value = 0x67 } };
    const code = 0xC167;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    try std.testing.expectEqual(code, encoded_instruction);
    try std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode invalid instructions" {
    const codes = [_]u16{
        0x01E0,
        0x0000,
        0x8128,
        0x9123,
        0xE19A,
        0xFF10,
    };

    for (codes) |code| {
        const decoded_instruction = Instruction.decode(code);
        try std.testing.expectError(InstructionError.InvalidInstruction, decoded_instruction);
    }
}

const std = @import("std");

const instr = @import("instruction.zig");
const Instruction = instr.Instruction;
const InstructionError = instr.InstructionError;
