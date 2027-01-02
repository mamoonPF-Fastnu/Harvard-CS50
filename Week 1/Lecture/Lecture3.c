#include <cs50.h>
#include <stdio.h>

void print_row(int bricks);
int main()
{
    int height =get_int("Enter height: \n");

    //Printing Rows 
    for(int i=0; i<height; i++)
    {
        print_row(height);
    }
}

//Given number of bricks ,print that number of bricks
void print_row(int bricks)
{
    for(int i =0; i<bricks ;i++)
    {
        printf("#");
    }
    printf("\n");
}