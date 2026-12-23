# 8-bit ALU with Carry Lookahead Adder

An 8-bit Arithmetic Logic Unit (ALU) written in Verilog HDL. It uses a Carry Lookahead Adder (CLA) for addition and subtraction. The design is simulated with Icarus Verilog and the waveforms are viewed in GTKWave.

Made as a Computer Architecture project for ChipMIT, MIT Manipal (2026).

## Operations

| Opcode | Operation | Description |
|--------|-----------|-------------|
| `000` | ADD | A + B |
| `001` | SUB | A - B, computed as A + (~B) + 1 |
| `010` | AND | A & B |
| `011` | OR | A \| B |
| `100` | XOR | A ^ B |
| `101` | NOT | ~A |
| `110` | SHL | A << 1 |
| `111` | SHR | A >> 1 |

## Flags

- **Zero:** 1 when the result is 0
- **Negative:** 1 when bit 7 of the result is 1
- **Carry out:** carry from ADD. For SUB, 1 means no borrow (A >= B). For shifts, it is the bit shifted out.

## How the adder works

In a ripple carry adder, each bit waits for the carry from the bit before it. A carry lookahead adder avoids this by computing two signals for every bit:

- Generate: `G = A & B`
- Propagate: `P = A ^ B`

Each carry is then written directly in terms of G, P and the input carry:

```
C1  = G0 | (P0 & Cin)
C2  = G1 | (P1 & G0) | (P1 & P0 & Cin)
Sum = P ^ C
```

No carry has to wait for the previous one, so the addition is faster.

## Files

| File | Description |
|------|-------------|
| `alu_8bit.v` | Top-level ALU |
| `cla_adder_8bit.v` | 8-bit carry lookahead adder |
| `tb_alu_8bit.v` | Testbench covering all 8 operations |
| `alu_sim.vcd` | Waveform output for GTKWave |
| `ALU_Report_Aarushi_CLA.pdf` | Project report |

## How to run

You need [Icarus Verilog](https://steveicarus.github.io/iverilog/) and [GTKWave](https://gtkwave.sourceforge.net/).

```
iverilog -o alu_sim.out cla_adder_8bit.v alu_8bit.v tb_alu_8bit.v
vvp alu_sim.out
gtkwave alu_sim.vcd
```

## Simulation results

| Operation | A | B | Result | Flags |
|-----------|---|---|--------|-------|
| ADD | 45 | 30 | 75 | Carry = 0 |
| ADD (overflow) | 200 | 100 | 44 | Carry = 1 |
| SUB | 50 | 20 | 30 | Carry = 1 |
| SUB (zero) | 25 | 25 | 0 | Zero = 1 |
| AND | 11001100 | 10101010 | 10001000 | |
| OR | 11001100 | 10101010 | 11101110 | |
| XOR | 11001100 | 10101010 | 01100110 | |
| NOT | 11001100 | - | 00110011 | |
| SHL | 5 | - | 10 | Carry = 0 |
| SHR | 20 | - | 10 | Carry = 0 |

## Author

Aarushi Gupta, B.Tech ECE, MIT Manipal
