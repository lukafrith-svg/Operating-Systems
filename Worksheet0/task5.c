#include <stdio.h>

void swap(void *x, void *y) {

    // Convert the generic pointers into integer pointers
    int *a = (int *)x;
    int *b = (int *)y;

    // Store the original value of a temporarily
    //do I want the memory address, or the value stored at that address? keep asking this ok

    int temp = *a;
    *a = *b;
    *b = temp;
    // Replace the value of b with the temporary value
}

int main(void) {

    int x = 10;
    int y = 20;

    printf("Before: x = %d, y = %d\n", x, y);

    swap(&x, &y);

    printf("After: x = %d, y = %d\n", x, y);

    return 0;
}