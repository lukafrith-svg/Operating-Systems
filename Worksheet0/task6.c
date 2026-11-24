#include <stdio.h>

void print_array(int *arr, int width, int height) {

    // Loop through each row
    for (int y = 0; y < height; y++) {

        // Loop through each column
        for (int x = 0; x < width; x++) {

            // Print the value at the pointer
            printf("%d ",*arr);
            // Move the pointer to the next element
            arr++;
        }

        // Print a new line after each row
        printf("\n");
    }
}

int main(void) {

    int numbers[2][3] = {
        {10, 20, 30},
        {40, 50, 60}
    };

    print_array(&numbers[0][0], 3, 2);

    return 0;
}


