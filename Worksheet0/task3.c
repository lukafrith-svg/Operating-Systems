#include <stdio.h>

int compare_arrays(int *a, int *b, int length) {

    if (a == NULL || b == NULL) {
        return 0;
    }

    for (int i = 0; i < length; i++) {

        
        //if a isnt equal to b then return 0
        if (*a != *b) {
            return 0;
        }

        a++;
        b++;
    }

    return 1;
}

int main(void) {

    int array1[3] = {10, 20, 30};
    int array2[3] = {10, 20, 30};
    int array3[3] = {10, 50, 30};

    printf("Test 1: %d\n", compare_arrays(array1, array2, 3));
    printf("Test 2: %d\n", compare_arrays(array1, array3, 3));
    printf("Test 3: %d\n", compare_arrays(array1, NULL, 3));

    return 0;
}