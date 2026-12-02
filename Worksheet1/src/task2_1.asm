%include "asm_io.inc"

; Stores predefined messages
segment .data
    name_prompt db "Enter your name: ", 0
    number_prompt db "Enter a number between 51 and 99: ", 0
    welcome_msg db "Welcome, ", 0
    error_msg db "Invalid number! Must be between 51 and 99.", 0

; Reserve memory for user input
segment .bss
    username resb 64       ; Reserve 64 bytes for the name
    repetitions resd 1    ; Reserve 4 bytes for the number

segment .text
    global asm_main

asm_main:
    ; Save the current registers
    pusha

    ; Ask the user for their name
    mov eax, name_prompt
    call print_string

    ; Store the memory address of username in EBX
    mov ebx, username

    ; ECX acts as our character counter
    mov ecx, 0

read_name:
    ; Read a single character into AL
    call read_char

    ; Check if the user pressed Enter (ASCII 10)
    cmp al, 10
    je finish_name

    ; Prevent the name from exceeding the reserved memory
    cmp ecx, 63
    jge read_name

    ; Store the character at the current memory address
    mov [ebx], al

    ; Move to the next byte in memory
    inc ebx

    ; Increase the character counter
    inc ecx

    ; Repeat until Enter is pressed
    jmp read_name

finish_name:
    ; Add a zero to mark the end of the string
    mov byte [ebx], 0

    ; Ask the user for the number of repetitions
    mov eax, number_prompt
    call print_string

    ; Read the integer into EAX
    call read_int

    ; Store the number in memory
    mov [repetitions], eax

    ; Check if the number is too small
    cmp eax, 50
    jle invalid_number

    ; Check if the number is too large
    cmp eax, 100
    jge invalid_number

    ; Load the number of repetitions into ECX
    ; ECX now acts as our loop counter
    mov ecx, [repetitions]

welcome_loop:
    ; Print the welcome message
    mov eax, welcome_msg
    call print_string

    ; Print the user's name
    mov eax, username
    call print_string

    ; Start a new line
    call print_nl

    ; Decrease the remaining repetitions by one
    dec ecx

    ; Check if there are any repetitions remaining
    cmp ecx, 0

    ; Jump back to welcome_loop if greater than zero
    jg welcome_loop

    ; Skip the invalid number section
    jmp finish

invalid_number:
    ; Display an error if the number is outside the range
    mov eax, error_msg
    call print_string
    call print_nl

finish:
    ; Restore the original registers
    popa

    ; Return 0 to the C driver
    mov eax, 0
    ret