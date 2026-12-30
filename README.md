# 8086 Assembly Calculator

**Ahmed Amr** · A small x86 assembly program that performs addition, subtraction, multiplication, and integer division with single-digit operands.

## Run in emu8086

1. Open [Calculator.asm](Calculator.asm) in emu8086.
2. Assemble it as an executable and run it in the emulator.
3. Press `1` for addition, `2` for subtraction, `3` for multiplication, or `4` for division. Enter one digit at each operand prompt. For division, use a nonzero second operand.

| Operation | Example input | Expected output |
| --- | --- | --- |
| Addition | `1`, `7`, `6` | `13` |
| Subtraction | `2`, `3`, `8` | `-5` |
| Multiplication | `3`, `7`, `8` | `56` |
| Integer division | `4`, `9`, `2` | `4` |

The source assembles in emu8086 4.08.
