# Operating-Systems
UWE Operating Systems Coursework 2026/27
## Worksheet 1 - An Echo of Assembler

### Task 1.1 - Adding Two Integers

The purpose of this task was to create a basic assembly program that adds two integers stored in memory and prints the result.

The two integers are defined within the `.data` segment using `dd`, which allocates 4 bytes for each integer. The `.bss` segment is used to reserve memory for the result, while the `.text` segment contains the instructions that are executed.

```asm
mov eax, [integer1]
add eax, [integer2]
mov [result], eax
```

The first instruction loads the value of integer1 into the EAX register. The second instruction adds the value of integer2 to EAX, before the final instruction stores the result back into memory.

The square brackets are used to access the value stored at the memory address rather than the address itself. This is similar to dereferencing pointers in C, which was covered in Worksheet 0.

The result is then printed using `print_int` from the provided assembly I/O library.

#### Testing

The program was assembled using NASM and linked with the C driver and assembly I/O library using GCC.

| Integer 1 | Integer 2 | Expected Result | Actual Result |
|---|---|---|---|
| 15 | 6 | 21 | 21 |

The program successfully printed 21, although some linker warnings were produced during compilation.

![Task 1.1 Output](Worksheet1/Screenshots/Task1.png)

#### References

Gaster, B. R. Introduction to Assembly Programming, slides 14–19.