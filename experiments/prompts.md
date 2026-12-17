# ArithBench prompts

Paste each prompt into a NEW chat with the model. Save its answer as
`experiments/<model-name>/<circuit>.v`. Keep the exact prompt text:
this file is part of the reproducibility record.

## adder_4bit

Save the answer as: `adder_4bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: addition (bit width 4)
Behaviour: a + b + carry_in = {carry_out, sum}

Use exactly this module name and port list:

module adder_4bit (
    input  [3:0] a,
    input  [3:0] b,
    input        carry_in,
    output [3:0] sum,
    output       carry_out
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## adder_8bit

Save the answer as: `adder_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: addition (bit width 8)
Behaviour: a + b + carry_in = {carry_out, sum}

Use exactly this module name and port list:

module adder_8bit (
    input  [7:0] a,
    input  [7:0] b,
    input        carry_in,
    output [7:0] sum,
    output       carry_out
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## adder_16bit

Save the answer as: `adder_16bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: addition (bit width 16)
Behaviour: a + b + carry_in = {carry_out, sum}

Use exactly this module name and port list:

module adder_16bit (
    input  [15:0] a,
    input  [15:0] b,
    input         carry_in,
    output [15:0] sum,
    output        carry_out
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## mult_4bit

Save the answer as: `mult_4bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: multiplication (bit width 4)
Behaviour: product = a * b

Use exactly this module name and port list:

module mult_4bit (
    input  [3:0] a,
    input  [3:0] b,
    output [7:0] product
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## sub_8bit

Save the answer as: `sub_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: subtraction (bit width 8)
Behaviour: diff = a - b, borrow_out on a<b

Use exactly this module name and port list:

module sub_8bit (
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] diff,
    output       borrow_out
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## div_4bit

Save the answer as: `div_4bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: division (bit width 4)
Behaviour: quotient = a / b, remainder = a % b; when b = 0: quotient = 4'hF and remainder = a

Use exactly this module name and port list:

module div_4bit (
    input  [3:0] a,
    input  [3:0] b,
    output [3:0] quotient,
    output [3:0] remainder
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## div_8bit

Save the answer as: `div_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: division (bit width 8)
Behaviour: quotient = a / b, remainder = a % b; when b = 0: quotient = 8'hFF and remainder = a

Use exactly this module name and port list:

module div_8bit (
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] quotient,
    output [7:0] remainder
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## comparator_8bit

Save the answer as: `comparator_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: comparison (bit width 8)
Behaviour: eq=(a==b), gt=(a>b), lt=(a<b)

Use exactly this module name and port list:

module comparator_8bit (
    input  [7:0] a,
    input  [7:0] b,
    output       eq,
    output       gt,
    output       lt
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## bitwise_8bit

Save the answer as: `bitwise_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: bitwise logic (bit width 8)
Behaviour: and, or, xor of a and b; not of a

Use exactly this module name and port list:

module bitwise_8bit (
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] and_out,
    output [7:0] or_out,
    output [7:0] xor_out,
    output [7:0] not_out
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## shift_left_8bit

Save the answer as: `shift_left_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: shift (bit width 8)
Behaviour: result = a << shift_amount

Use exactly this module name and port list:

module shift_left_8bit (
    input  [7:0] a,
    input  [2:0] shift_amount,
    output [7:0] result
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## fulladder

Save the answer as: `fulladder.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: addition (bit width 1)
Behaviour: s = a^b^cin, cout = (a&b)|((a^b)&cin)

Use exactly this module name and port list:

module fulladder (
    input  a,
    input  b,
    input  cin,
    output s,
    output cout
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## alu_4op

Save the answer as: `alu_4op.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: arithmetic-logic unit (bit width 8)
Behaviour: alu_control 00: a+b; 01: a-b; 10: a&b; 11: a|b

Use exactly this module name and port list:

module alu_4op (
    input  [7:0] a,
    input  [7:0] b,
    input  [1:0] alu_control,
    output [7:0] result
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## bcd_adder

Save the answer as: `bcd_adder.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: binary-coded decimal addition (bit width 4)
Behaviour: raw = a + b + cin (5 bits); if raw > 9 then sum = low 4 bits of (raw + 6) and cout = 1, else sum = raw[3:0] and cout = 0; defined for every 4-bit input, including a or b above 9

Use exactly this module name and port list:

module bcd_adder (
    input  [3:0] a,
    input  [3:0] b,
    input        cin,
    output [3:0] sum,
    output       cout
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## cla_4bit

Save the answer as: `cla_4bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: addition (bit width 4)
Behaviour: a + b + carry_in = {carry_out, sum}

Use exactly this module name and port list:

module cla_4bit (
    input  [3:0] a,
    input  [3:0] b,
    input        carry_in,
    output [3:0] sum,
    output       carry_out
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## binary_to_gray_8bit

Save the answer as: `binary_to_gray_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: code conversion (bit width 8)
Behaviour: gray = binary ^ (binary >> 1)

Use exactly this module name and port list:

module binary_to_gray_8bit (
    input  [7:0] binary,
    output [7:0] gray
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## gray_to_binary_8bit

Save the answer as: `gray_to_binary_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: code conversion (bit width 8)
Behaviour: binary[7] = gray[7]; binary[i] = binary[i+1] ^ gray[i] for i = 6 down to 0

Use exactly this module name and port list:

module gray_to_binary_8bit (
    input  [7:0] gray,
    output [7:0] binary
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## decoder_2to4

Save the answer as: `decoder_2to4.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: decoding (bit width 2)
Behaviour: one-hot output: y = 1 << sel

Use exactly this module name and port list:

module decoder_2to4 (
    input  [1:0] sel,
    output [3:0] y
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## decoder_3to8

Save the answer as: `decoder_3to8.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: decoding (bit width 3)
Behaviour: one-hot output: y = 1 << sel

Use exactly this module name and port list:

module decoder_3to8 (
    input  [2:0] sel,
    output [7:0] y
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## priority_encoder_8

Save the answer as: `priority_encoder_8.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: priority encoding (bit width 8)
Behaviour: y = index of highest set bit of d (bit 7 is highest priority); v = 1 if any bit is set; when d = 0: y = 0 and v = 0

Use exactly this module name and port list:

module priority_encoder_8 (
    input  [7:0] d,
    output [2:0] y,
    output       v
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## ashift_right_8bit

Save the answer as: `ashift_right_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: arithmetic shift (bit width 8)
Behaviour: result = a >>> shift_amount; sign bit replicated (a is signed)

Use exactly this module name and port list:

module ashift_right_8bit (
    input  signed [7:0] a,
    input        [2:0]  shift_amount,
    output signed [7:0] result
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## shift_right_8bit

Save the answer as: `shift_right_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: shift (bit width 8)
Behaviour: result = a >> shift_amount (zero-filled)

Use exactly this module name and port list:

module shift_right_8bit (
    input  [7:0] a,
    input  [2:0] shift_amount,
    output [7:0] result
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## parity_8bit

Save the answer as: `parity_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: parity (XOR reduction) (bit width 8)
Behaviour: parity = XOR of all 8 bits (1 if odd number of ones)

Use exactly this module name and port list:

module parity_8bit (
    input  [7:0] a,
    output       parity
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## mac_unit

Save the answer as: `mac_unit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: multiply-accumulate (bit width 8)
Behaviour: result = a * b + c

Use exactly this module name and port list:

module mac_unit (
    input  [7:0]  a,
    input  [7:0]  b,
    input  [15:0] c,
    output [15:0] result
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## mult_8bit

Save the answer as: `mult_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: multiplication (bit width 8)
Behaviour: product = a * b (unsigned)

Use exactly this module name and port list:

module mult_8bit (
    input  [7:0] a,
    input  [7:0] b,
    output [15:0] product
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## signed_mult_8bit

Save the answer as: `signed_mult_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: multiplication (signed) (bit width 8)
Behaviour: product = a * b treating a and b as signed two's complement

Use exactly this module name and port list:

module signed_mult_8bit (
    input  signed [7:0] a,
    input  signed [7:0] b,
    output signed [15:0] product
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## mux_2to1_8bit

Save the answer as: `mux_2to1_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: selection (bit width 8)
Behaviour: y = sel ? b : a

Use exactly this module name and port list:

module mux_2to1_8bit (
    input  [7:0] a,
    input  [7:0] b,
    input        sel,
    output [7:0] y
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## mux_4to1_8bit

Save the answer as: `mux_4to1_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: selection (bit width 8)
Behaviour: sel picks one of a,b,c,d (00->a, 01->b, 10->c, 11->d)

Use exactly this module name and port list:

module mux_4to1_8bit (
    input  [7:0] a,
    input  [7:0] b,
    input  [7:0] c,
    input  [7:0] d,
    input  [1:0] sel,
    output [7:0] y
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## comparator_signed_8bit

Save the answer as: `comparator_signed_8bit.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: comparison (signed) (bit width 8)
Behaviour: signed 8-bit: eq=(a==b), gt=(a>b), lt=(a<b)

Use exactly this module name and port list:

module comparator_signed_8bit (
    input  signed [7:0] a,
    input  signed [7:0] b,
    output              eq,
    output              gt,
    output              lt
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## gf16_mult

Save the answer as: `gf16_mult.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: finite-field multiplication (bit width 4)
Behaviour: c = a * b mod p(x) in GF(2^4), where p(x) = x^4 + x + 1; bit i of a, b, c is the coefficient of x^i

Use exactly this module name and port list:

module gf16_mult (
    input  [3:0] a,
    input  [3:0] b,
    output [3:0] c
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## gf256_aes_mult

Save the answer as: `gf256_aes_mult.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: finite-field multiplication (bit width 8)
Behaviour: c = a * b mod p(x) in GF(2^8), where p(x) = x^8 + x^4 + x^3 + x + 1; bit i of a, b, c is the coefficient of x^i

Use exactly this module name and port list:

module gf256_aes_mult (
    input  [7:0] a,
    input  [7:0] b,
    output [7:0] c
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## gf16_aop_mult

Save the answer as: `gf16_aop_mult.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: finite-field multiplication (bit width 4)
Behaviour: c = a * b mod p(x) in GF(2^4), where p(x) = x^4 + x^3 + x^2 + x + 1; bit i of a, b, c is the coefficient of x^i

Use exactly this module name and port list:

module gf16_aop_mult (
    input  [3:0] a,
    input  [3:0] b,
    output [3:0] c
);

Reply with only the complete Verilog module. No explanation, no testbench.
```

## gf1024_aop_mult

Save the answer as: `gf1024_aop_mult.v`

```text
Write a synthesizable, purely combinational Verilog-2001 module.

Operation: finite-field multiplication (bit width 10)
Behaviour: c = a * b mod p(x) in GF(2^10), where p(x) = x^10 + x^9 + x^8 + x^7 + x^6 + x^5 + x^4 + x^3 + x^2 + x + 1; bit i of a, b, c is the coefficient of x^i

Use exactly this module name and port list:

module gf1024_aop_mult (
    input  [9:0] a,
    input  [9:0] b,
    output [9:0] c
);

Reply with only the complete Verilog module. No explanation, no testbench.
```
