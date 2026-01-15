pub const InstructionError = error{
    InvalidInstruction,
};

pub const Instruction = union(enum) {
    const Self = @This();

    const SingleReg = struct { reg: u4 };
    const DoubleReg = struct { reg1: u4, reg2: u4 };
    const Addr = struct { addr: u12 };
    const RegVal = struct { reg: u4, value: u8 };
    const DoubleRegVal = struct { reg1: u4, reg2: u4, value: u4 };

    // Display instructions
    clear: void,
    draw_sprite: DoubleRegVal,

    // Jump instructions
    ret: void,
    call: Addr,
    jump: Addr,
    jump_rel: Addr,

    // Conditional instructions
    cond_rv: RegVal,
    cond_rr: DoubleReg,
    cond_key: SingleReg,
    cond_neq_rv: RegVal,
    cond_neq_rr: DoubleReg,
    cond_neq_key: SingleReg,

    // Aritmethic instructions
    set_val: RegVal,
    add_val: RegVal,
    set: DoubleReg,
    add: DoubleReg,
    sub: DoubleReg,
    inv_sub: DoubleReg,

    // Bitwise instructions
    bit_or: DoubleReg,
    bit_and: DoubleReg,
    bit_xor: DoubleReg,
    shift_left: DoubleReg,
    shift_right: DoubleReg,

    // Memory instructions
    set_i: Addr,
    add_i: SingleReg,
    set_i_sprite: SingleReg,

    // Register load/dump instructions
    dump: SingleReg,
    load: SingleReg,

    // Utility instructions
    key: SingleReg,
    bcd: SingleReg,
    get_delay: SingleReg,
    set_delay: SingleReg,
    set_sound: SingleReg,
    rand: RegVal,

    pub fn decode(instruction: u16) InstructionError!Self {
        // 0xXXXX => 0xABCD
        const a: u4 = @intCast(instruction >> 12 & 0xF);
        const b: u4 = @intCast(instruction >> 8 & 0xF);
        const c: u4 = @intCast(instruction >> 4 & 0xF);
        const d: u4 = @intCast(instruction >> 0 & 0xF);

        switch (a) {
            0x0 => {
                if (instruction == 0x00E0) {
                    return .{ .clear = {} };
                } else if (instruction == 0x00EE) {
                    return .{ .ret = {} };
                } else {
                    return InstructionError.InvalidInstruction;
                }
            },
            0x1 => {
                return .{ .jump = .{ .addr = @intCast(instruction & 0x0FFF) } };
            },
            0x2 => {
                return .{ .call = .{ .addr = @intCast(instruction & 0x0FFF) } };
            },
            0x3 => {
                return .{ .cond_rv = .{ .value = @intCast(instruction & 0x00FF), .reg = b } };
            },
            0x4 => {
                return .{ .cond_neq_rv = .{ .value = @intCast(instruction & 0x00FF), .reg = b } };
            },
            0x5 => {
                if (d != 0) {
                    return InstructionError.InvalidInstruction;
                } else {
                    return .{ .cond_rr = .{ .reg1 = b, .reg2 = c } };
                }
            },
            0x6 => {
                return .{ .set_val = .{ .value = @intCast(instruction & 0x00FF), .reg = b } };
            },
            0x7 => {
                return .{ .add_val = .{ .value = @intCast(instruction & 0x00FF), .reg = b } };
            },
            0x8 => {
                switch (d) {
                    0x0 => return .{ .set = .{ .reg1 = b, .reg2 = c } },
                    0x1 => return .{ .bit_or = .{ .reg1 = b, .reg2 = c } },
                    0x2 => return .{ .bit_and = .{ .reg1 = b, .reg2 = c } },
                    0x3 => return .{ .bit_xor = .{ .reg1 = b, .reg2 = c } },
                    0x4 => return .{ .add = .{ .reg1 = b, .reg2 = c } },
                    0x5 => return .{ .sub = .{ .reg1 = b, .reg2 = c } },
                    0x6 => return .{ .shift_right = .{ .reg1 = c, .reg2 = 0 } }, // TODO: Configurable on config
                    0x7 => return .{ .inv_sub = .{ .reg1 = b, .reg2 = c } },
                    0xE => return .{ .shift_left = .{ .reg1 = c, .reg2 = 0 } },
                    else => return InstructionError.InvalidInstruction,
                }
            },
            0x9 => {
                if (d != 0) {
                    return InstructionError.InvalidInstruction;
                } else {
                    return .{ .cond_neq_rr = .{ .reg1 = b, .reg2 = c } };
                }
            },
            0xA => {
                return .{ .set_i = .{ .addr = @intCast(instruction & 0x0FFF) } };
            },
            0xB => {
                return .{ .jump_rel = .{ .addr = @intCast(instruction & 0x0FFF) } };
            },
            0xC => {
                return .{ .rand = .{ .reg = b, .value = @intCast(instruction & 0x00FF) } };
            },
            0xD => {
                return .{ .draw_sprite = .{ .reg1 = b, .reg2 = c, .value = d } };
            },
            0xE => {
                switch (instruction & 0xFF) {
                    0x9E => return .{ .cond_key = .{ .reg = b } },
                    0xA1 => return .{ .cond_neq_key = .{ .reg = b } },
                    else => return InstructionError.InvalidInstruction,
                }
            },
            0xF => {
                switch (instruction & 0xFF) {
                    0x07 => return .{ .get_delay = .{ .reg = b } },
                    0x0A => return .{ .key = .{ .reg = b } },
                    0x15 => return .{ .set_delay = .{ .reg = b } },
                    0x18 => return .{ .set_sound = .{ .reg = b } },
                    0x1E => return .{ .add_i = .{ .reg = b } },
                    0x29 => return .{ .set_i_sprite = .{ .reg = b } },
                    0x33 => return .{ .bcd = .{ .reg = b } },
                    0x55 => return .{ .dump = .{ .reg = b } },
                    0x65 => return .{ .load = .{ .reg = b } },
                    else => return InstructionError.InvalidInstruction,
                }
            },
        }
    }

    fn encode_addr(prefix: u4, instruction: Addr) u16 {
        return (@as(u16, @intCast(prefix)) << 12) + instruction.addr;
    }

    fn encode_reg(prefix: u4, instruction: SingleReg, suffix: u8) u16 {
        return (@as(u16, @intCast(prefix)) << 12) +
            (@as(u16, @intCast(instruction.reg)) << 8) +
            (@as(u16, @intCast(suffix)));
    }

    fn encode_double_reg(prefix: u4, instruction: DoubleReg, suffix: u4) u16 {
        return (@as(u16, @intCast(prefix)) << 12) +
            (@as(u16, @intCast(instruction.reg1)) << 8) +
            (@as(u16, @intCast(instruction.reg2)) << 4) +
            (@as(u16, @intCast(suffix)));
    }

    fn encode_double_reg_value(prefix: u4, instruction: DoubleRegVal) u16 {
        return (@as(u16, @intCast(prefix)) << 12) +
            (@as(u16, @intCast(instruction.reg1)) << 8) +
            (@as(u16, @intCast(instruction.reg2)) << 4) +
            (@as(u16, @intCast(instruction.value)));
    }

    fn encode_reg_value(prefix: u8, instruction: RegVal) u16 {
        return (@as(u16, @intCast(prefix)) << 12) +
            (@as(u16, @intCast(instruction.reg)) << 8) +
            (@as(u16, @intCast(instruction.value)));
    }

    pub fn encode(self: Self) u16 {
        switch (self) {
            .clear => return 0x00E0,
            .draw_sprite => return encode_double_reg_value(0xD, self.draw_sprite),
            .ret => return 0x00EE,
            .call => return encode_addr(0x2, self.call),
            .jump => return encode_addr(0x1, self.jump),
            .jump_rel => return encode_addr(0xB, self.jump_rel),
            .cond_rv => return encode_reg_value(0x3, self.cond_rv),
            .cond_rr => return encode_double_reg(0x5, self.cond_rr, 0),
            .cond_key => return encode_reg(0xE, self.cond_key, 0x9E),
            .cond_neq_rv => return encode_reg_value(0x4, self.cond_neq_rv),
            .cond_neq_rr => return encode_double_reg(0x9, self.cond_neq_rr, 0),
            .cond_neq_key => return encode_reg(0xE, self.cond_neq_key, 0xA1),
            .set_val => return encode_reg_value(0x6, self.set_val),
            .add_val => return encode_reg_value(0x7, self.add_val),
            .set => return encode_double_reg(0x8, self.set, 0),
            .add => return encode_double_reg(0x8, self.add, 4),
            .sub => return encode_double_reg(0x8, self.sub, 5),
            .inv_sub => return encode_double_reg(0x8, self.inv_sub, 7),
            .bit_or => return encode_double_reg(0x8, self.bit_or, 1),
            .bit_and => return encode_double_reg(0x8, self.bit_and, 2),
            .bit_xor => return encode_double_reg(0x8, self.bit_xor, 3),
            .shift_left => return encode_double_reg(0x8, self.shift_left, 0xE),
            .shift_right => return encode_double_reg(0x8, self.shift_right, 0x6),
            .set_i => return encode_addr(0xA, self.set_i),
            .add_i => return encode_reg(0xF, self.add_i, 0x1E),
            .set_i_sprite => return encode_reg(0xF, self.set_i_sprite, 0x29),
            .dump => return encode_reg(0xF, self.dump, 0x55),
            .load => return encode_reg(0xF, self.load, 0x65),
            .key => return encode_reg(0xF, self.key, 0x0A),
            .bcd => return encode_reg(0xF, self.bcd, 0x33),
            .get_delay => return encode_reg(0xF, self.get_delay, 0x07),
            .set_delay => return encode_reg(0xF, self.set_delay, 0x15),
            .set_sound => return encode_reg(0xF, self.set_sound, 0x18),
            .rand => return encode_reg_value(0xF, self.rand),
        }
    }
};

const std = @import("std");
