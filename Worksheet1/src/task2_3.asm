%include "asm_io.inc"

; Store predefined messages
segment .data
    start_msg db "Enter start of range: ", 0
    end_msg db "Enter end of range: ", 0
    result_msg db "The sum of the range is: ", 0
    error_msg db "Invalid range! Enter a valid range between 1 and 100.", 0

; Reserve memory for the array and variables
segment .bss
    numbers resd 100       ; Reserve 400 bytes for 100 integers
    result resd 1          ; Store the final sum
    range_start resd 1     ; Store the starting number
    range_end resd 1       ; Store the ending number

segment .text
    global asm_main

asm_main:
    ; Save the original registers
    pusha

    ; Load the starting memory address of the array
    mov ebx, numbers

    ; Start the counter at 1
    mov ecx, 1

initialise_array:
    ; Store the current number at the memory address
    mov [ebx], ecx

    ; Move forward 4 bytes to the next integer
    add ebx, 4

    ; Increase the counter
    inc ecx

    ; Repeat until all 100 integers have been stored
    cmp ecx, 101
    jl initialise_array

    ; Ask the user for the starting number
    mov eax, start_msg
    call print_string
    call read_int
    mov [range_start], eax

    ; Ask the user for the ending number
    mov eax, end_msg
    call print_string
    call read_int
    mov [range_end], eax

    ; Check that the starting number is at least 1
    mov eax, [range_start]
    cmp eax, 1
    jl invalid_range

    ; Check that the ending number is not above 100
    mov eax, [range_end]
    cmp eax, 100
    jg invalid_range

    ; Check that the starting number is not greater than the end
    mov eax, [range_start]
    cmp eax, [range_end]
    jg invalid_range

    ; Reset EBX to the starting address of the array
    mov ebx, numbers

    ; Calculate the memory offset of the starting number
    mov ecx, [range_start]

    ; Subtract 1 because the array starts at index 0
    dec ecx

    ; Multiply by 4 because each integer occupies 4 bytes
    imul ecx, 4

    ; Move EBX to the selected starting element
    add ebx, ecx

    ; Calculate the number of elements to sum
    ; End - Start + 1
    mov ecx, [range_end]
    sub ecx, [range_start]
    inc ecx

    ; Start the running total at zero
    mov eax, 0

sum_range:
    ; Add the current array value to EAX
    add eax, [ebx]

    ; Move to the next integer in memory
    add ebx, 4

    ; Decrease the remaining number of elements
    dec ecx

    ; Check if there are any remaining elements
    cmp ecx, 0

    ; Repeat if ECX is greater than zero
    jg sum_range

    ; Store the final result in memory
    mov [result], eax

    ; Print the result message
    mov eax, result_msg
    call print_string

    ; Load and print the calculated sum
    mov eax, [result]
    call print_int
    call print_nl

    ; Skip the error message
    jmp finish

invalid_range:
    ; Display an error if the range is invalid
    mov eax, error_msg
    call print_string
    call print_nl

finish:
    ; Restore the original registers
    popa

    ; Return 0 to the C driver
    mov eax, 0
    ret