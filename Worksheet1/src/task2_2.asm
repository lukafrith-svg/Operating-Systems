%include "asm_io.inc"

; Store predefined messages
segment .data
    result_msg db "The sum of the array is: ", 0

; Reserve memory for the array and result
segment .bss
    numbers resd 100       ; Reserve 400 bytes for 100 integers
    result resd 1         ; Reserve 4 bytes for the result

segment .text
    global asm_main

asm_main:
    ; Save the original registers
    pusha

    ; Load the starting memory address of the array
    mov ebx, numbers

    ; Start counting from 1
    mov ecx, 1

initialise_array:
    ; Store the current number in the array
    mov [ebx], ecx

    ; Move forward 4 bytes to the next integer
    add ebx, 4

    ; Increase the counter
    inc ecx

    ; Repeat until all 100 integers have been stored
    cmp ecx, 101
    jl initialise_array

    ; Reset EBX to the beginning of the array
    mov ebx, numbers

    ; Set the number of elements to process
    mov ecx, 100

    ; Start the running total at zero
    mov eax, 0

sum_array:
   sum_array:
    ; Add the current array value to our running total
    add eax, [ebx]

    ; Move to the next integer in memory
    add ebx, 4

    ; Decrease the remaining number of elements
    dec ecx

    ; Check if there are any elements left
    cmp ecx, 0

    ; Repeat the loop if ECX is greater than zero
    jg sum_array
    mov [result], eax

    ; Print the result message
    mov eax, result_msg
    call print_string

    ; Load and print the calculated sum
    mov eax, [result]
    call print_int
    call print_nl

    ; Restore the original registers
    popa

    ; Return successfully to the C driver
    mov eax, 0
    ret