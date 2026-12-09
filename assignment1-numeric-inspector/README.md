# Numeric Data Inspector
Assignment #1 for Assembly course 

### A. Project Overview

The purpose of this assignment is to understand how numeric values are represented, stored, transferred, and processed in x86-64 assembly language.
It demonstrates how different data types occupy memory, how values are transferred between memory and CPU registers, and also basic arithmetic operations.

The implemented program includes:
- Declaration of byte, word, doubleword, and quadword variables.
- Loading values from memory into registers.
- Copying values between memory locations using registers.
- Verification of copied values using CMP and JNE.
- Addition, subtraction, multiplication, and division.
- Signed addition with negative numbers.
- Storage of calculation results in separate memory locations.

### B. Environment and Program Structure

Development environment:
Assembler: NASM
IDE: SASM
Architecture: x86-64

- The program is divided into three main sections:

1. **.data section**
Contains initialized variables, like *first_number*, *second_number*. The variables are declared using directives such as *db*, *dw*, *dd*, and *dq*.
2. **.bss section**
Contains uninitialized variables reserved for copied values and arithmetic results. Directives such as *resq* are used to reserve memory.
3. **.text section**
Contains assembly instructions. It performs data transfers, comparisons, arithmetic operations, and whole program execution.

- Program entry point:
The program starts executing from the main label, which is declared as a global symbol using GLOBAL MAIN. The processor follows the instructions from this point until the program reaches RET.

- Registers and memory:
Registers are small and fast storage locations inside the CPU. They temporarily hold values used during calculations. Memory stores variables and program data. Instructions transfer values between memory and registers so that the processor can operate on them.

### C. Data Representation

The program uses several data types:
- byte: 8 bits
- word: 16 bits
- doubleword: 32 bits
- quadword: 64 bits

Binary uses two digits: 0 and 1, decimal uses digits from 0 to 9, and hexadecimal uses symbols 0–9 and A–F


Signed integer representation:
- The program uses a negative value, signed_number = -37. Negative integers are represented using two's complement. To do this, the bits of the positive number are inverted and then 1 is added.

Little-endian representation:
- The x86-64 architecture uses little-endian byte ordering, meaning the least significant byte is stored at the lowest memory address.
The qword_value variable contains: 0x1122334455667788
Its byte order in memory is: 88 77 66 55 44 33 22 11
The lowest address contains 88, while the highest address contains 11.

### D. Implementation and Results

Data transfer instructions:
- `mov` is used to transfer values between registers and memory. `mov rax, [first_number]` loads a value from memory into the rax register.
To copy a value into another memory location, a register is used as an intermediary:
`mov rax, [first_number]`
`mov [first_copy], rax`

- `movzx` is used to load smaller unsigned values into larger registers while also filling the unused higher bits with zeros

- `cmp` compares two values, while `jne` jumps to another part of the program(like calling a function) if the values are not equal. These instructions are used to verify that copied values match the originals.

Arithmetic instructions:
The program implements the following operations:
- `add` performs addition. 125 + 8 is 133
- `sub` performs subtraction. 125 - 8 is 117
- `imul` performs signed multiplication. 125 * 8 is 1000
- `div` performs unsigned division. 125 / 8 produces a quotient of 15 and a remainder of 5
- `add` is also used for signed addition. 8 to -37 is -29

For 64-bit unsigned division, rdx and rax registers contain the dividend. rax receives the quotient, while rdx receives the remainder. rdx is cleared before division because the dividend is a positive value that fits in 64 bits.

Results:\

| Operation         | Expected result | Actual result | \
| ----------------- | --------------- | ------------- | \
| First value copy  | 125             | 125           | \
| Second value copy | 8               | 8             | \
| Addition          | 133             | 133           | \
| Subtraction       | 117             | 117           | \
| Multiplication    | 1000            | 1000          | \
| Division quotient | 15              | 15            | \
| Division remainde | 5               | 5             | \
| Signed addition   | -29             | -29           | \


Screenshots:
![img1](docs/screenshots/assignment1ProperExecute.PNG)

Screenshot showing the program source code and successful execution.

Screenshot showing register values after arithmetic operations.

Screenshot showing the stored results in memory.

Screenshot demonstrating the copied values and their verification.

### E. Instructions to Assemble and Run

1. Open SASM.
2. Open the existing numeric_inspector.asm source file.
3. Make sure NASM is selected as the assembler.
4. Verify that the project is configured for x86-64 architecture and the appropriate executable format.
5. Save any changes to the source file.
6. Click Assemble and Run to compile and execute the program.
7. After successful execution, use the debugger to inspect register values and stored results in memory.

Required configuration:
Source file: numeric_inspector.asm
Assembler: NASM
Architecture: x86-64
IDE: SASM

### F. Reflection

In this assignment, I learned how assembly language handles data, different data types, and how all numbers are represented. I also learned a lot of basic instructions such as mov, movzx, add, sub, imul, and div. The main challenge was understanding how registers and memory interact, especially when transferring values and preparing registers for division, because it's not a regular thing when you're working with high-level languages. Unlike them, assembly requires more control over data transfers and things. Cause of that, this assignment helped me understand how the CPU processes instructions and works with memory.


### Answers on questions
1. What is the difference between binary, decimal, and hexadecimal number systems?
- Binary (base 2) uses only 0 and 1. 
- Decimal (base 10) uses digits from 0 to 9.
- Hexadecimal (base 16) uses digits 0–9 and letters A–F.

2. Convert 42 from decimal to binary and hexadecimal.
- 101010
- Hexadecimal: 2A

3. How many bits are contained in a byte, word, doubleword, and quadword?
- Byte: 8 bits
- Word: 16 bits
- Doubleword: 32 bits
- Quadword: 64 bits

4. What is the difference between signed and unsigned integers?
- Unsigned integers represent only positive numbers and 0. Signed integers represent both positive and negative numbers.

5. How is a negative integer represented using two's complement?
- To represent a negative number, convert its positive value to binary, invert all bits, and add 1.
- It's like : 00000101(5) -> 11111010(inverted) -> 11111011(added 1) -> -5

6. Why does x86-64 use little-endian byte ordering?
- x86-64 uses little-endian ordering for compatibility with earlier x86 processors. The least significant byte is stored at the lowest memory address.


7. Explain the difference between a CPU register and a memory location.
- A CPU register is a small and fast storage location inside the processor for calculations. A memory location is an address in RAM for storing data. Registers are faster but more limited in number than memory locations.

8. What happens when a value is loaded into a 64-bit register using MOVZX?
- movzx loads a smaller value into a larger register and fills it's remaining higher bits with zeros.

9. What is the difference between MOV and MOVZX?
- mov copies data from one operand to another without extending its size. movzx copies a smaller unsigned value into a larger register and fills the rest with zeros.

10. What is the role of the instruction pointer and general-purpose registers in program execution?
- The instruction pointer stores the address of the next instruction to execute and controls the program's execution flow.
- General purpose registers, like RAX, RBX, and etc. temporarily store values and calculations for processor.