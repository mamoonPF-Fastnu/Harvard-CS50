#include <cs50.h> // Functions
#include <stdio.h>
void meow(int n);
int main(void){
    int n=get_int("What is N?");
    meow(n);
}
void meow(int n){
    for(int i=0;i<n;i++){
        printf("Meow\n");
    }
}

