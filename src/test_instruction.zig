test "Decode and encode clear instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode draw sprite instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode return instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode call instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode jump instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode jump relative instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional register value instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional register register instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional key instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional not equal register value instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional not equal register register instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode conditional not equal key instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set value instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode add value instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode add instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode subtract instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode inverse subtract instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode bitwise or instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode bitwise and instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode bitwise xor instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode shift left instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode shift right instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set i register instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode add i register instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set i to sprite instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode dump to memory instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode load from memory instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode key instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode bcd instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode get delay timer instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set delay timer instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode set sound timer instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

test "Decode and encode random instruction" {
    const instruction = Instruction{ .clear = .{} };
    const code = 0x00E0;

    const encoded_instruction = instruction.encode();
    const decoded_instruction = Instruction.decode(encoded_instruction);

    std.testing.expectEqual(code, encoded_instruction);
    std.testing.expectEqual(instruction, decoded_instruction);
}

const std = @import("std");

const instr = @import("ocho_chip/instruction.zig");
const Instruction = instr.Instruction;
const InstructionError = instr.InstructionError;
