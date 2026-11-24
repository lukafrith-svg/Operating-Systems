#ifndef GAME_H
#define GAME_H

void print_board(char *board);
int make_move(char *board, int position, char player);
int check_winner(char *board);
int check_draw(char *board);

#endif