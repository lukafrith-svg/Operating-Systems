#include <stdio.h>
#include "game.h"

void print_board(char *board) {
    printf("%c | %c | %c\n", board[0], board[1], board[2]);
    printf("%c | %c | %c\n", board[3], board[4], board[5]);
    printf("%c | %c | %c\n", board[6], board[7], board[8]);

}

int make_move(char *board, int position, char player) {

    // Check if the position is outside the board
    if (position < 1 || position > 9) {
        return 0;
    }

    // Convert the player's position into an array index
    int index = position - 1;

    // Check if the position already contains X or O
    if (board[index] == 'X' || board[index] == 'O') {
        return 0;
    }
    // Place the player's character into the board
    
    board[index] = player;


    return 1;
}


int check_winner(char *board) {

    int wins[8][3] = {
        {0, 1, 2},
        {3, 4, 5},
        {6, 7, 8},
        {0, 3, 6},
        {1, 4, 7},
        {2, 5, 8},
        {0, 4, 8},
        {2, 4, 6}
    };

    for (int i = 0; i < 8; i++) {

        int a = wins[i][0];
        int b = wins[i][1];
        int c = wins[i][2];

        // Check if all three board positions contain the same character
        // If they do, return 1
        if (board[a] == board[b] && board[b] == board[c]) {
            return 1;
        }
    }


    return 0;
}

int check_draw(char *board) {

    for (int i = 0; i < 9; i++) {

        // Check if the current square is still available
        // If it is, return 0
        if (board[i] != 'X' && board[i] != 'O') {
            return 0;
        }
        
    }

    return 1;
}