
# Altrion-4-bit-ALU
winter cohort for building project
## Carry Propagation
In a 4-bit ripple-carry adder, 
four 1-bit full adders are chained so each stage's carry-out feeds the next stage's carry-in (`cin` → `c0` → `c1` → `c2` → `cout`). Even though the hardware is parallel, higher sum bits and the final carry cannot settle until any carry ripples from LSB to MSB, giving worst-case delay that scales linearly with bit width.
