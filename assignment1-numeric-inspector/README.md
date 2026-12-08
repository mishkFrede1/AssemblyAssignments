# assemblyAssignment1
Assignment #1 for Assembly course 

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
- The instruction pointer (RIP) stores the address of the next instruction to execute and controls the program's execution flow.
- General-purpose registers, such as RAX, RBX, RCX, and RDX, temporarily store values and calculations for processor.