#include <stdio.h>
#include <stdlib.h>

// Function prototypes
extern int addstr(char *a, char *b);
extern int factstr(char* s);
extern int is_palindrome(char *s);
extern void palindrome_check();

int fact(int n);
int c_is_palindrome(char *s);

int main(){
    int choice;

    do{
        // Displays all option of the program
        printf("\n1.) Add two numbers together");
        printf("\n2.) Test if a string is a palindrome (C->ASM)");
        printf("\n3.) Print the factorial of a number");
        printf("\n4.) Test if a string is a palindrome (ASM->C)");
        printf("\n5.) Exit Program");
        printf("\nEnter your choice: ");
        scanf("%d", &choice);

        switch(choice){
            case 1: 
            {
                int intSum = 0;
                char charInput_a[1024] = "";
                char charInput_b[1024] = "";

                // Prompt user for 2 input values. Assumption that user inputs valid input
                printf("\nInput your first number: ");
                scanf("%s", charInput_a);

                printf("Input your second number: ");
                scanf("%s", charInput_b);            

                //Function call to addstr with result print statement
                intSum = addstr(charInput_a, charInput_b);
                printf("\nThe result is: %d\n", intSum);

                break;
            }

            case 2:{
                char strInput[1024] = "";

                printf("\nInput the string you want to test here: ");
                scanf("%1023s", strInput);

                int intYesOrNo = is_palindrome(strInput);

                if(intYesOrNo == 1){
                    printf("\nIt is a palindrome");
                } else {
                    printf("\nIt is NOT a palindrome");
                }
                break;
            }
            case 3:{
                char charInput[1024];

                printf("\nInput your number: ");
                scanf("%s", charInput);

                int intFactorial = factstr(charInput);
                printf("\nThe factorial of %s is: %d", charInput, intFactorial);
                
                break;
            }
            case 4:
                palindrome_check();
                break;
            case 5:
                break;
            default:
                printf("\nInvalid choice.\n");
                break;
        }
    }while(choice != 5);
    return 0;
}


// C Function definitions
int fact(int n){
    int intTotal = 1;
    int intNum = n;

    while(intNum != 1){
        intTotal = (intTotal * intNum);
        --intNum;
    }
    return(intTotal);
}

int c_is_palindrome(char *s) {
    int len = 0;

    while(s[len] != '\0'){
        len++;
    }
    for (int i = 0; i < len / 2; i++) {
        if (s[i] != s[len - i - 1]) {
            return 0;  // Not a palindrome
        }
    }
    return 1;  // Is a palindrome
}