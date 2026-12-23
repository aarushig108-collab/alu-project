# 8-bit ALU with Carry Lookahead Adder

An 8-bit Arithmetic Logic Unit (ALU) designed in Verilog HDL, using a Carry Lookahead Adder (CLA) for addition and subtraction. Simulated with Icarus Verilog, with waveforms viewed in GTKWave.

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

The ALU also outputs Zero, Negative and Carry flags.

## How the adder works

Each bit produces two signals:

- Generate: `G = A & B`
- Propagate: `P = A ^ B`

Every carry is written directly in terms of G, P and the input carry, so no bit waits for the previous one:

```
C1  = G0 | (P0 & Cin)
C2  = G1 | (P1 & G0) | (P1 & P0 & Cin)
Sum = P ^ C
```

## Files

| File | Description |
|------|-------------|
| `cla_adder_8bit` | Verilog code for the 8-bit carry lookahead adder |
| `tb_alu_8bit.v` | Testbench covering all 8 operations |
| `alu_sim.vcd` | Simulation waveform, open with GTKWave |
| `ALU_Report_Aarushi_CLA.pdf` | Full project report with results |

The top-level ALU module is described in the report and is not included as a source file yet.

## Sample results

| Operation | A | B | Result | Flag |
|-----------|---|---|--------|------|
| ADD | 45 | 30 | 75 | Carry = 0 |
| ADD (overflow) | 200 | 100 | 44 | Carry = 1 |
| SUB | 50 | 20 | 30 | Carry = 1 (no borrow) |
| SUB | 25 | 25 | 0 | Zero = 1 |

## Author

Aarushi Gupta, B.Tech ECE, MIT Manipal
