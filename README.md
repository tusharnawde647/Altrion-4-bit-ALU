
# Altrion-4-bit-ALU
winter cohort for building project
## Carry Propagation
In a 4-bit ripple-carry adder, 
four 1-bit full adders are chained so each stage's carry-out feeds the next stage's carry-in (`cin` → `c0` → `c1` → `c2` → `cout`). Even though the hardware is parallel, higher sum bits and the final carry cannot settle until any carry ripples from LSB to MSB, giving worst-case delay that scales linearly with bit width.


# Week 2 — 4-Bit Arithmetic Logic Unit (ALU)
## Overview
Implemented a combinational 4-bit ALU in Verilog (`alu.v`) selected by a 3-bit `opcode` inside an `always @(*)` `case` statement, with a self-checking testbench (`tb_alu.v`) and block diagram.

## Supported Operations
- `000` — ADD (`a + b`)
- `001` — SUB (`a - b` via two's complement: `a + (~b + 1)`)
- `010` — AND (`a & b`)
- `011` — OR (`a | b`)
- `100` — XOR (`a ^ b`)
- `101` — Logical Shift Left by 1 (`c_out = a[3]`)
- `110` — Logical Shift Right by 1 (`c_out = a[0]`)
- `111` — Zero / NOP (`y = 4'b0000`)

## Flags
- **Zero (`zero`):** `1` when `y == 4'b0000`.
- **Carry (`c_out`):** Carry-out for `ADD`, shift-out bit for shifts, and inverted borrow indicator for `SUB` (`1` = no borrow, `0` = borrow).
- **Overflow (`overflow`):** Signed two's complement overflow for `ADD` and `SUB` (detects wrap-around outside `-8..+7`).

## Repository Layout
```text
week2/
├── alu.v
├── tb_alu.v
├── block_diagram.png
└── README.md
