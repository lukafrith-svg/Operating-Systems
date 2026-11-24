#include <stdio.h>

int main(void) {
    int numbers[3] = {10, 30, 2000};

    int *ptr = numbers;

    for (int i = 0; i < 3; i++) {
    

        // Print the value the pointer points to
        printf("%d\n", *ptr); //pirnt the value that is stored at pointer memory or smn
        // Print the memory address
        printf("%p\n", (void *)ptr); // prin t the memory dress itself
        // Move the pointer to the next element
        ptr++; 
    }

    return 0;
}