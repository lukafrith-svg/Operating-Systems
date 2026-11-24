#include <stdio.h>

int main(void) {
    FILE *file = fopen("foo.txt", "r");

    if (file == NULL) {
        printf("Could not open file\n");
        return 1;
    }

    int number;
    int sum = 0;

    while (fscanf(file, "%d", &number) == 1) {
        // Add number to sum
        sum +=number;
    }

    // Print the total sum
    printf("%d\n", sum);
    fclose(file);

    return 0;
}