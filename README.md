# Altrion-4-bit-ALU : winter cohort for building project
Carry Propagation (4-Bit Ripple-Carry Adder)
- Sequential chaining: Four 1-bit full_adder stages are wired in series so each stage's carry-out feeds the next stage's carry-in (cin → c0/c1 → c1/c2 → c2/c3 → final carry-out).
- Ripple behavior: Even though all stages exist in hardware, higher sum bits and the final carry cannot settle until an incoming carry ripples from LSB to MSB.
- Delay scaling: Worst-case propagation delay grows linearly with bit width, making carry propagation the main timing bottleneck in ripple-carry designs.
