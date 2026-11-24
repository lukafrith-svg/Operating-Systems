#include <stdio.h>

int main(void) {
    int n = 10;

    // Create a pointer that stores the memory address of n.
    // & gets the address of a variable.
    // int* means this pointer points to an integer.
    int *ptr_to_n = &n;

    // * accesses the value stored at the address.
    // Brackets make sure we increment the value, not the address.
    (*ptr_to_n)++;

    // Print n, which should now be 11.
    printf("%d\n", n); // go to the memory adress, and find what the value is of the stored int, rather than the adress itself

    return 0;
}