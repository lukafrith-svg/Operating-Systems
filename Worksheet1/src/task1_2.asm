; Include the provided library for reading and printing data
%include "asm_io.inc"

; Stores data that already has a value
segment .data
    msg1 db "Enter a number: ", 0
    msg2 db "The sum of ", 0
    msg3 db " and ", 0
    msg4 db " is: ", 0

; Reserve memory for variables that will be assigned later
; resd 1 reserves 4 bytes of memory for each integer
segment .bss
    integer1 resd 1
    integer2 resd 1
    result resd 1

; Contains the actual instructions of the program
segment .text

    ; Allows driver.c to access asm_main
    global asm_main

asm_main:

    ; Save the current CPU registers onto the stack
    pusha

    ; Ask the user for the first number
    mov eax, msg1
    call print_string

    ; Read the number entered by the user into EAX
    call read_int

    ; Store the value of EAX in integer1
    mov [integer1], eax

    ; Ask the user for the second number
    mov eax, msg1
    call print_string

    ; Read the second number into EAX
    call read_int

    ; Store the value of EAX in integer2
    mov [integer2], eax

    ; Load the value of integer1 into EAX
    mov eax, [integer1]

    ; Add the value of integer2 to EAX
    add eax, [integer2]

    ; Store the total in result
    mov [result], eax

    ; Print "The sum of "
    mov eax, msg2
    call print_string

    ; Print the first integer
    mov eax, [integer1]
    call print_int

    ; Print " and "
    mov eax, msg3
    call print_string

    ; Print the second integer
    mov eax, [integer2]
    call print_int

    ; Print " is: "
    mov eax, msg4
    call print_string

    ; Load and print the final result
    mov eax, [result]
    call print_int

    ; Print a new line
    call print_nl

    ; Restore the previously saved registers
    popa

    ; Return 0 to indicate successful execution
    mov eax, 0

    ; Return to the C driver
    ret