# assignment2_AP
# Assignment 2: Register and Memory Operations Analyzer

## A. Project Overview
The main purpose of this project is to understand how processor registers work, how data is accessed from memory, how processor flags change after arithmetic operations and how bitwise operations manipulate individual bits.

The program includes register operations, different addressing modes, processor flag experiments, and bitwise operations such as AND, OR, XOR, and NOT.

## B. Register Organization

### 1. General-Purpose Registers

General-purpose registers are small storage locations inside the CPU. They are used to store data, addresses and intermediate results during program execution

In this assignment, I used four main general-purpose registers:

RAX - Accumulator register, commonly used for arithmetic operations
RBX - Base register, can store addresses and data
RCX - Counter register, often used for counting and indexing
RDX - Data register, used for storing additional data
### 2. Register Sizes and Relationships

In x86-64 architecture general-purpose registers have different sizes: 64-bit, 32-bit, 16-bit and 8-bit.

For example, the RAX register has several smaller parts:
RAX – 64-bit register
EAX – lower 32 bits of RAX
AX – lower 16 bits of RAX
AH – upper 8 bits of AX
AL – lower 8 bits of AX
The same register structure applies to RBX, RCX and RDX.

In this assignment, I used the following instructions to demonstrate how modifying smaller registers affects the complete RAX value:

```assignment
mov rax, 0x123456789ABCDEF0
mov al, 0x55
mov ax, 0x1122
mov eax, 0xAABBCCDD
```
When AL is modified, only the lowest 8 bits of RAX change. When AX is modified, the lowest 16 bits change. The remaining bits stay unchanged.
However, writing a value to EAX has a special behavior in x86-64 architecture. The upper 32 bits of RAX are automatically cleared and set to zero.
The final value becomes:
"RAX = 0x00000000AABBCCDD"

This experiment demonstrates the relationship between different register sizes and how the processor handles register modifications.
### 3. Special-Purpose Registers

Special-purpose registers perform specific functions related to program execution, memory, and processor status.

RIP - Stores the address of the next instruction to execute 
RFLAGS - Stores processor status flags 
RSP - Points to the top of the stack 
RBP - Used as a base pointer for stack operations 
CS - Code Segment register 
DS - Data Segment register 
SS - Stack Segment register 
ES - Extra Segment register 

General-purpose registers are mainly used for calculations and temporary data storage, while special-purpose registers control program execution and processor operations.
### 4. Screenshots
The screenshots below demonstrate general-purpose register values and changes in RAX during program execution.
![RAX loaded](docs/screenshots/01_rax_loaded.png)
![RAX after AL](docs/screenshots/02_rax_after_al.png)
![RAX after EAX](docs/screenshots/04_rax_after_eax.png)


## C. Addressing Modes

### 1. Register Addressing
Register addressing transfers data from one register to another.

Example:
```assignment
mov rbx, 0x10
mov rax, rbx
```
First, the value 0x10 is stored in RBX. Then, this value is copied into RAX.
The final values are RAX = 16 and RBX = 16.
### 2. Immediate Addressing
Immediate addressing uses constant values directly in instructions.

Example:

```assignment
mov rcx, 100
mov rdx, 0x1234
```
The values 100 and 0x1234 are directly assigned to the registers.
The main difference is that register addressing takes a value from another register, while immediate addressing uses a constant written directly in the instruction.

### 3. Direct Memory Addressing
Direct memory addressing accesses data using a memory variable or label.

Example:

```assignment
mov rax, [numbers]
```
The instruction loads the first element of the array directly into RAX.
The result is 10.

### 4. Register Indirect Addressing
Register indirect addressing uses a register that contains the memory address of the data.

Example:

```assignment
lea rbx, [numbers]
mov rax, [rbx]
```
The LEA instruction loads the address of the array into RBX. Then the MOV instruction accesses the value stored at that address.
The result is 10

### 5. Based-Indexed Addressing
Based-indexed addressing uses a base register and an index register to calculate the memory address.

Example:

```assignment
lea rbx, [numbers]
mov rcx, 2
mov rax, [rbx + rcx*8]
```
The effective address is calculated using the following formula:
"Address = Base + Index × Scale"

RBX contains the base address of the array, RCX contains the index 2, and the scale factor is 8.
Each array element occupies 8 bytes because it is declared using the DQ directive.
Therefore, the instruction accesses the third element of the array, which contains 30.

### 6. Displacement Addressing
Displacement addressing uses a base address and a fixed offset to access specific array elements.

Examples:

```assignment
mov rax, [numbers + 8]
mov rax, [numbers + 16]
mov rax, [numbers + 32]
```
The offsets are used to access different elements:

Offset 8 – second element (20)
Offset 16 – third element (30)
Offset 32 – fifth element (50)

### 7. Memory Results
The program stores the retrieved values in separate memory variables.

 direct_res    | 10  
  indirect_res  | 10 
  indexed_res   | 30 
   second_elmt   | 20 
  third_elmt    | 30 
  fifth_elmt    | 50 

### 8. Screenshots
The screenshots demonstrate memory access
![Memory and addressing](docs/screenshots/memory_Array_Addressing_Modes.png)

## D. Processor Flags
Processor flags are special indicators stored in the RFLAGS register. They show information about the results of arithmetic operations.
This assignment focuses on four flags: Zero Flag (ZF), Carry Flag (CF), Sign Flag (SF) and Overflow Flag (OF).

### 1. Zero Flag (ZF)
The Zero Flag is set when the result of an operation is zero.
Example:
mov rax, 25
sub rax, 25

The result is 0.
Therefore, ZF = 1 because the subtraction produces zero.

### 2. Carry Flag (CF)
The Carry Flag indicates an unsigned carry or borrow during arithmetic operations.
Example:
mov ax, 3
sub ax, 5

The result is 0xFFFE in the 16-bit register.
CF = 1 because the unsigned subtraction requires a borrow.

### 3. Sign Flag (SF)
The Sign Flag reflects the most significant bit of the result.
In the previous subtraction, the result is 0xFFFE.
Its most significant bit is 1, so SF = 1.

### 4. Overflow Flag (OF)
The Overflow Flag indicates signed arithmetic overflow.
Example:
mov al, 127
add al, 1

The maximum positive signed 8-bit value is 127.
Adding 1 produces the bit pattern 0x80, which represents -128 as a signed 8-bit integer.
Therefore, OF = 1 because the signed result exceeds the allowed range.

### 5. Flag Analysis

| Operation       | Result | ZF | CF | SF | OF |
| --- | --- | --- | --- | --- | --- |
| 25 - 25         | 0      | 1  | 0  | 0  | 0 |
| 3 - 5 (16-bit)  | 0xFFFE | 0  | 1  | 1  | 0 |
| 127 + 1 (8-bit) | 0x80   | 0  | 0  | 1  | 1 |

### 6. Screenshots
Screenshots of RFLAGS

![Zero Flag ZF](docs/screenshots/05_flag_zf.png)
![Carry and Sign Flags CF SF](docs/screenshots/06_flags_cf_sf.png)
![Sign and Overflow Flags SF OF](docs/screenshots/07_flags_sf_of.png)

## E. Bitwise Operations
Bitwise operations are used to manipulate individual bits of binary numbers.
In this assignment, I used two variables:
bit_a = 0x3C
bit_b = 0x0F

|Variable | Hexadecimal | Binary |
| --- | --- | --- | 
 |bit_a   | 0x3C        | 00111100 |
 |bit_b   | 0x0F        | 00001111 |

### 1. AND Operation
The AND operation returns 1 only when both corresponding bits are 1.

mov al, [bit_a]
and al, [bit_b]
Binary calculation:
```
  00111100
  00001111
  --------
  00001100
```
Result: 0x0C.
### 2. OR Operation
The OR operation returns 1 when at least one of the corresponding bits is 1.

mov al, [bit_a]
or al, [bit_b]
Binary calculation:
```
  00111100
  00001111
  --------
  00111111 
 ```
Result: 0x3F.

### 3. XOR Operation
The XOR operation returns 1 when the corresponding bits are different.
mov al, [bit_a]
xor al, [bit_b]

Binary calculation:
```
  00111100
  00001111
  --------
  00110011
  ```
Result: 0x33.

### 4. NOT Operation
The NOT operation inverts every bit. Each 0 becomes 1, and each 1 becomes 0.
mov al, [bit_a]
not al

Binary calculation:
```
  00111100
  --------
  11000011
  ```
Result: 0xC3.

Unlike the other logical operations, the NOT instruction does not modify processor flags.

### 5. Bitwise Results

| Operation | Operand A | Operand B | Result |
| --- | --- | --- | --- | 
|AND        | 0x3C      | 0x0F      | 0x0C |
|OR         | 0x3C      | 0x0F      | 0x3F |
|XOR        | 0x3C      | 0x0F      | 0x33 |
|NOT        | 0x3C      | —         | 0xC3 |
### 6. Screenshots

The screenshots show the resulting values of the bitwise operations stored in memory.

![AND result](docs/screenshots/08_bitwise_and.png)
![OR result](docs/screenshots/09_bitwise_or.png)
![XOR result](docs/screenshots/10_bitwise_xor.png)
![NOT result](docs/screenshots/11_bitwise_not.png)

## F. Instructions to Compile and Run
### Requirements
- SASM development environment.
- NASM assembler.
- x86-64 architecture.
### Compilation and Execution Steps
1. Open SASM.
2. Create a new assembly file.
3. Name the file `register_analyzer.asm`.
4. Select NASM as the assembler.
5. Select the x86-64 architecture.
6. Insert the program source code.
7. Click Build and Run to compile and execute the program.
8. Use the debugger to inspect registers, memory locations, and processor flags.

**Source file:** `src/register_analyzer.asm`

### G. Reflection
In this assignment, I learned that writing to AL/AX keeps the upper bits of RAX, while writing to EAX clears them. Addressing modes like LEA and base/displacement make it easy to read arrays and save results to memory. Processor flags (ZF, CF, SF, OF) show zero results, borrows, negative numbers and overflows needed for control flow. Bitwise operations (AND, OR, XOR, NOT) are useful for masking, setting, and flipping specific bits. The main challenge was stepping through SASM at the exact right line to capture the updated values and flags, plus organizing the screenshots on GitHub.
