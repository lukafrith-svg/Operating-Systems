#include <stdio.h>
#include "game.h"

int main(void) {

    // Create the board
    char board[9] = {'1', '2', '3', '4', '5', '6', '7', '8', '9'};

    // Set the starting player
    char player = 'X';
    int position;

    // Keep running until someone wins or draws
    while (1) {

        print_board(board);

        // Ask the current player for their move
        printf("Player %c, enter position: ", player);

        // Read the position and check that it is a number
        if (scanf("%d", &position) != 1) {
            printf("Invalid input\n");
            return 1;
        }

        // Attempt to place the player's character
        if (make_move(board, position, player) == 0) {
            printf("Invalid move, try again.\n");
            continue;
        }

        // Check if the current player has won
        if (check_winner(board) == 1) {
            print_board(board);
            printf("Player %c wins!\n", player);
            break;
        }

        // Check if the board is full
        if (check_draw(board) == 1) {
            print_board(board);
            printf("Game ended in a draw!\n");
            break;
        }

        // Switch player
        // If player is X, change to O
        // Otherwise, change to X

    }

    return 0;
}