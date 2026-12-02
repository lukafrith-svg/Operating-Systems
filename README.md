# Operating-Systems

UWE Operating Systems Coursework 2026/27

## Worksheet 1 - An Echo of Assembler

For ease of access, here's the commands to push to Git whenever needed.

```bash
cd ~/OperatingSystems
git add .
git commit -m "Describe what you completed"
git push
```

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


### Task 1.2 - Adding Two Integers Using User Input

The purpose of this task was to expand on the previous program by allowing the user to input two integers instead of using predefined values.

The `.data` segment is now used to store the messages displayed to the user using `db`. The integers and result are stored in the `.bss` segment using `resd`, as their values are not known until the program is running.

```asm
mov eax, msg1
call print_string
call read_int
mov [integer1], eax
```

The first instruction loads the memory address of the message into the EAX register, which is then printed using `print_string`. The `read_int` function reads the integer entered by the user and stores it in EAX, before moving it into integer1.

This process is repeated for the second integer. The two integers are then added together using the same method as Task 1.1.

```asm
mov eax, [integer1]
add eax, [integer2]
mov [result], eax
```

The result is displayed using a combination of `print_string` and `print_int`. The values are stored in memory throughout the program as the EAX register is reused for multiple instructions.

#### Testing

The program was assembled using NASM and linked with the existing C driver and assembly I/O library using GCC.

| Integer 1 | Integer 2 | Expected Result | Actual Result |
|---|---|---|---|
| 20 | 10 | 30 | 30 |

The program successfully accepted both integers from the user and printed the correct result. The same linker warnings from Task 1.1 were produced but did not prevent the program from running.

![Task 1.2 Output](Worksheet1/Screenshots/Task1_2.png)

#### References

Gaster, B. R. Introduction to Assembly Programming, slides 21–22.


### Task 2.1 - Welcome Message Using Loops and Conditionals

The purpose of this task was to create an assembly program that asks the user for their name and the number of times to print a welcome message. The number must be greater than 50 and less than 100.

The `.data` segment stores the messages displayed to the user. The `.bss` segment reserves 64 bytes for the user's name using `resb` and 4 bytes for the number of repetitions using `resd`.

```asm
mov [ebx], al
inc ebx
inc ecx
jmp read_name
```

The user's name is read one character at a time using `read_char`. EBX stores the current memory address, while ECX keeps track of the number of characters entered. Both are incremented after each character is stored.

The name is limited to 63 bytes, leaving one byte for the zero used to terminate the string.

The number entered by the user is then validated using comparisons and conditional jumps.

```asm
cmp eax, 50
jle invalid_number

cmp eax, 100
jge invalid_number
```

If the number is less than or equal to 50 or greater than or equal to 100, the program jumps to the `invalid_number` label and displays an error message.

```asm
dec ecx
cmp ecx, 0
jg welcome_loop
```

ECX is then used as a counter for the welcome message. After each message is printed, the counter is decreased by one. If ECX is still greater than zero, the program jumps back to the beginning of the loop. This is similar to a while loop in C.

#### Testing

The program was assembled using NASM and linked with the existing C driver and assembly I/O library using GCC.

| Input | Expected Result | Actual Result |
|---|---|---|
| 2 | Error message | Error message |
| 50 | Error message | Pending |
| 51 | 51 welcome messages | Welcome messages printed |
| 75 | 75 welcome messages | Pending |
| 99 | 99 welcome messages | Pending |
| 100 | Error message | Pending |

The program successfully rejected an invalid input of 2 and displayed the welcome message repeatedly when a valid input of 51 was entered.

During initial testing, the program accepted invalid numbers because the comparison instructions had not yet been implemented. Adding the conditional jumps resolved this issue.

![Task 2.1 Output](Worksheet1/Screenshots/Task2_1.png)

#### References

Gaster, B. R. Introduction to Assembly Programming, slides 21–22.


### Task 2.2 - Array Initialisation and Summation

The purpose of this task was to create an assembly program that initialises an array containing the numbers 1 to 100 and calculates the sum of all its elements.

The `.bss` segment is used to reserve memory for the array and the result.

```asm
numbers resd 100
result resd 1
```

Each integer occupies 4 bytes, meaning that the array requires a total of 400 bytes of memory.

The first loop is used to initialise the array.

```asm
mov [ebx], ecx
add ebx, 4
inc ecx
cmp ecx, 101
jl initialise_array
```

EBX stores the current memory address of the array, while ECX stores the number being added to it. After each number is stored, EBX is increased by 4 bytes to move to the next integer in memory.

Unlike C, where incrementing an integer pointer automatically moves to the next integer, assembly requires the number of bytes to be specified manually.

Once the array has been initialised, EBX is reset to the starting address of the array and EAX is set to zero.

```asm
add eax, [ebx]
add ebx, 4
dec ecx
cmp ecx, 0
jg sum_array
```

The second loop adds each integer to EAX, which stores the running total. ECX is used as a counter to ensure that all 100 elements are processed.

The final result is stored in memory and displayed using `print_int`.

#### Testing

The program was assembled using NASM and linked with the existing C driver and assembly I/O library using GCC.

| Array Size | Expected Result | Actual Result |
|---|---|---|
| 100 | 5050 | 5050 |

During initial testing, the program returned 0 because the summation loop had not been implemented. After adding the summation instructions, the program successfully calculated and printed the expected result of 5050.

Some linker warnings were produced but did not prevent execution.

![Task 2.2 Output](Worksheet1/Screenshots/Task2_2.png)


### Task 2.3 - Array Range Summation

The purpose of this task was to expand on Task 2.2 by allowing the user to specify a range of numbers within the array instead of calculating the sum of every element.

The array is initialised using the same method as the previous task. Additional memory is reserved within the `.bss` segment to store the starting and ending values entered by the user.

The range is validated before accessing the array to prevent invalid memory access.

```asm
mov eax, [range_start]
cmp eax, 1
jl invalid_range

mov eax, [range_end]
cmp eax, 100
jg invalid_range

mov eax, [range_start]
cmp eax, [range_end]
jg invalid_range
```

These comparisons ensure that the starting number is at least 1, the ending number is no greater than 100, and that the starting number is not greater than the ending number.

The starting memory address is then calculated based on the range entered by the user.

```asm
mov ebx, numbers
mov ecx, [range_start]
dec ecx
imul ecx, 4
add ebx, ecx
```

The starting value is decreased by one because the first element of the array is at index zero. The index is then multiplied by 4 because each integer occupies 4 bytes.

The calculated offset is added to EBX, allowing the program to start summing from the selected element rather than the beginning of the array.

```asm
mov ecx, [range_end]
sub ecx, [range_start]
inc ecx
```

The number of elements to sum is calculated by subtracting the starting number from the ending number and adding one. This ensures that both the starting and ending values are included.

The summation loop from Task 2.2 is then reused to calculate the result.

#### Testing

The program is assembled using NASM and linked with the existing C driver and assembly I/O library using GCC.

| Range Start | Range End | Expected Result | Actual Result |
|---|---|---|---|
| 1 | 100 | 5050 | Pending |
| 2 | 10 | 54 | Pending |
| 10 | 20 | 165 | Pending |
| 5 | 5 | 5 | Pending |
| 100 | 100 | 100 | Pending |
| 0 | 10 | Invalid range | Pending |
| 20 | 10 | Invalid range | Pending |
| 1 | 101 | Invalid range | Pending |

During initial testing, the program returned 0 because the summation instructions had not been implemented. The summation loop and range validation were subsequently added.

![Task 2.3 Output](Worksheet1/Screenshots/Task2_3.png)
![Task 2.3 Output](Worksheet1/Screenshots/task2_33.png)


### Task 3 - Makefile

The purpose of this task was to create a Makefile that automatically assembles, compiles and links the programs created throughout Worksheet 1.

Previously, each program had to be compiled individually by entering multiple commands into the terminal. The Makefile allows this process to be completed using a single command.

The Makefile contains variables that define the compilers, compilation flags, source directory and executable targets.

```makefile
NASM = nasm
CC = gcc

NASMFLAGS = -f elf
CFLAGS = -m32
LDFLAGS = -m32 -no-pie
```

NASM is used to assemble the assembly source files, while GCC is used to compile the C driver and link the object files together.

The `-m32` flag is required because the programs are written using 32-bit x86 assembly, despite the server using a 64-bit architecture.

The `-no-pie` flag was included to address the relocation warnings encountered during previous compilation.

```makefile
TARGETS = task1 task1_2 task2_1 task2_2 task2_3

all: $(TARGETS)
```

The `all` rule is the default target, meaning that running `make` attempts to build all five programs.

Pattern rules are used to avoid repeating the same compilation commands for each assembly file.

```makefile
$(SRC)/%.o: $(SRC)/%.asm $(SRC)/asm_io.inc
	$(NASM) $(NASMFLAGS) -I$(SRC)/ $< -o $@
```

The `%` symbol allows the rule to match different assembly filenames. `$<` represents the first prerequisite, while `$@` represents the target being created.

A `clean` rule is also included to remove the compiled object files and executables without removing the original source files.

#### Testing

The following commands can be used to test the Makefile.

```bash
make clean
make
```

Individual programs can also be built by specifying their target.

```bash
make task2_3
```

| Command | Expected Result | Actual Result |
|---|---|---|
| make clean | Removes compiled files | yup |
| make | Builds all five programs | yup |
| make task2_3 | Builds the range summation program | yup |
| ./Worksheet1/src/task2_2 | Prints 5050 | works i think |

![Task 2.3 Output](Worksheet1/Screenshots/task2_33.png)
![Task 2.3 Output](Worksheet1/Screenshots/clean.png)


#### References

Gaster, B. R. Worksheet 1 - An Echo of Assembler, Task 3.