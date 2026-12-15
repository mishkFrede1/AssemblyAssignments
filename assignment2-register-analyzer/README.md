# Register and Memory Operations Analyzer

## A. Project Overview

This project was created as part of an assembly language assignment. Its purpose is to demonstrate how processor registers, memory addressing modes, processor flags, and bitwise operations work in x86-64 architecture.

The implemented functionality includes:
- Loading values into general-purpose registers
- Demonstrating register sizes and relationships (`rax`, `eax`, `ax`, `ah`, and `al`)
- Using immediate and register operands
- Demonstrating different memory addressing modes
- Performing arithmetic operations and checking processor flags
- Performing AND, OR, XOR, and NOT operations
- Storing calculated results in memory

## B. Register Organization

### General-Purpose Registers

General-purpose registers are small storage locations inside the CPU. They are used to hold values temporarily while instructions are being executed.

In this assignment, the following registers are used:

| Register | Purpose in the program |
|---|---|
| RAX | Stores values and arithmetic results |
| RBX | Holds values and memory addresses |
| RCX | Stores values and an array index |
| RDX | Stores values loaded from memory |

### Register Sizes and Relationships
In x86-64, many registers have different names depending on how many bits are accessed.

For example, the RAX register has several smaller parts:

| Register | Size |
|---|---:|
| RAX | 64 bits |
| EAX | 32 bits |
| AX | 16 bits |
| AH | Upper 8 bits of AX |
| AL | Lower 8 bits of AX |

These registers overlap, meaning that changing a smaller part also changes the corresponding part of the larger register.

The program demonstrates this using the following instructions:

```nasm
mov rax, 0x123456789ABCDEF0
mov al, 0x55
mov ax, 0x1122
mov eax, 0xAABBCCDD
```

Writing to EAX automatically clears the upper 32 bits of RAX. So after the last instruction, RAX becomes `0x00000000AABBCCDD`.

![capture](docs/screenshots/Capture1.PNG)
![capture](docs/screenshots/Capture2.PNG)
![capture](docs/screenshots/Capture3.PNG)
![capture](docs/screenshots/Capture4.PNG)
![capture](docs/screenshots/Capture5.PNG)

### Special-Purpose Registers

The processor also uses special-purpose registers for controlling program execution and managing memory.

| Register | Description |
|---|---|
| RIP | Contains the address of the next instruction to execute |
| RFLAGS | Stores processor status and control flags |
| RSP | Points to the current top of the stack |
| RBP | Commonly used as a reference point for stack data |
| CS | Contains the code segment selector |
| DS | Contains the data segment selector |
| SS | Contains the stack segment selector |
| ES | An additional segment selector |

RIP, RSP, and RFLAGS were inspected using the SASM debugger. Segment registers were studied but not modified.

## C. Addressing Modes

Addressing modes define how an instruction accesses data. This program demonstrates several ways to work with values stored in memory.

### 1. Immediate Addressing

The value is written directly inside the instruction.

```nasm
mov rcx, 100
mov rdx, 0x1234
```

The processor does not need to read the value from a memory variable.

### 2. Register Addressing

The value is copied from one register to another.

```nasm
mov rax, rbx
```

Here, the contents of RBX are copied into RAX.

![capture](docs/screenshots/Capture6.PNG)
![capture](docs/screenshots/Capture7.PNG)

### 3. Direct Memory Addressing

The instruction accesses a variable directly using its name.

```nasm
mov rax, [rel numbers]
```

This loads the first element of the `numbers` array into RAX.

The `rel` keyword specifies RIP-relative addressing. It allows the memory address to be calculated relative to the current instruction.

### 4. Register Indirect Addressing

A register contains the address of the memory location that should be accessed.

```nasm
lea rbx, [rel numbers]
mov rax, [rbx]
```

The `lea` instruction loads the address of the array into RBX. The second instruction reads the value stored at that address.

### 5. Base-Indexed Addressing

This method uses a base register and an index register to calculate a memory address.

```nasm
mov rcx, 2
mov rax, [rbx + rcx*8]
```

The address is calculated as:

`Base + Index * Scale`

In this example:
- Base = address stored in RBX.
- Index = value stored in RCX (2).
- Scale = 8 bytes.

The scale is 8 because each element in the array is a 64-bit value.

The instruction accesses the third element of the array.

### 6. Displacement Addressing

A fixed offset is added to a base address.

```nasm
mov rax, [rbx + 8]
mov rax, [rbx + 16]
mov rax, [rbx + 32]
```

Each array element occupies 8 bytes, so:
- Offset 8 accesses the second element.
- Offset 16 accesses the third element.
- Offset 32 accesses the fifth element.

Memory Access Results
The array contains:
`numbers dq 10, 20, 30, 40, 50`
| Register | Description |
|---|---|
| Direct addressing | 10 |
| Register indirect | 10 |
| Base + index * scale | 30 |
| Base + displacement 8 | 20 |
| Base + displacement 16 | 30 |
| Base + displacement 32 | 50 |

The results are stored in separate memory variables for inspection.
Screenshots - Memory addressing operations:

![capture](docs/screenshots/Capture8.PNG)

## D. Processor Flags

Processor flags are individual bits in the RFLAGS register. They describe the result of certain operations and can affect how the processor executes conditional instructions.

This assignment focuses on four flags:

| Flag | Name | Description |
|---|---|---|
| ZF | Zero Flag | Set when the result is zero |
| CF | Carry Flag | Indicates an unsigned carry or borrow |
| SF | Sign Flag | Shows the most significant bit of the result |
| OF | Overflow Flag | Indicates signed integer overflow |

### Operations and Results
The program performs three arithmetic operations to demonstrate these flags.

| Operation | Result | ZF | CF | SF | OF |
|:---|:---|---:|---:|---:|---:|
| 25 - 25 (64-bit) | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

### Signed Overflow and Unsigned Carry

Carry and overflow are different conditions.
Carry Flag is mainly used for unsigned arithmetic. For example, subtracting 5 from 3 produces a borrow, so CF becomes 1.
Overflow Flag is used for signed arithmetic. In an 8-bit signed integer, the maximum positive value is 127. Adding 1 produces 0x80, which represents -128 in signed two's complement. This is outside the positive range, so OF becomes 1.


Screenshot – RFLAGS after arithmetic operations:
![capture](docs/screenshots/Capture9.PNG)
![capture](docs/screenshots/Capture10.PNG)
![capture](docs/screenshots/Capture11.PNG)

## E. Bitwise Operations

Bitwise operations work directly with individual bits. They are commonly used for manipulating binary data, checking conditions, and working with hardware-related values.

The program uses two 8-bit variables:
- bit_a = 0x3C
- bit_b = 0x0F

Their binary representations are:
```nasm
bit_a = 00111100
bit_b = 00001111
```

### AND

AND returns 1 only when both corresponding bits are 1.

```
  00111100
& 00001111
----------
  00001100
```

Result: 0x0C

### OR

OR returns 1 when at least one of the corresponding bits is 1.

```
  00111100
| 00001111
----------
  00111111
```

Result: 0x3F

### XOR

XOR returns 1 when the corresponding bits are different.

```
  00111100
^ 00001111
----------
  00110011
```

Result: 0x33

### NOT

NOT reverses every bit: 0 becomes 1, and 1 becomes 0.

```
  00111100
NOT
  11000011
```

Result: 0xC3

### Results
| Operation | Result (Hex) | Result (Binary) |
|:---|:---|:---|
| AND | 0x0C | 00001100 |
| OR | 0x3F | 00111111 |
| XOR | 0x33 | 00110011 |
| NOT | 0xC3 | 11000011 |

All four results are stored in separate memory variables.
Screenshot – Bitwise operation results:
![capture](docs/screenshots/Capture12.PNG)

## F. Instructions to Compile and Run

### Requirements
- Windows operating system.
- SASM IDE.
- x86-64 architecture selected.

### Running the Program

1. Open SASM.
2. Open the project source file: register_analyzer.asm.
3. Make sure the assembler is configured for NASM and the 64-bit architecture.
4. Build the program to check for errors
5. Run the program or start the debugger.
6. Set breakpoints after important instructions to inspect registers, flags, and memory.
7. Use the debugger's register and memory panels to verify the results.
8. The program uses labels such as check_zf, check_cf_sf, and check_of to make it easier to stop execution at important points.

### Source File

-   register_analyzer.asm

## G. Reflection

During this assignment, I learned more about how processor registers work and how their sizes are related, and also their sub parts like `eax`, `ax` and `al`. They are different parts of the same register, and changing one part can affect the others. Another important part was understanding special-purpose registers, especially `rip`, `rsp`, and `rflags`, and how they are used.

I also learned how different addressing modes allow the processor to access data in memory. Working with arrays helped me understand how base addresses, indexes, scales, and displacements are used to calculate memory locations. The processor flags showed me how the CPU keeps information about arithmetic results, including zero results, unsigned carries, and signed overflows. Bitwise operations helped me understand how individual bits can be manipulated, which is useful in low-level programming, decompiling, reverse engineering and data processing. One of the challenges was understanding how to inspect the processor state in the debugger, and understanding of flags and how to inspect them.