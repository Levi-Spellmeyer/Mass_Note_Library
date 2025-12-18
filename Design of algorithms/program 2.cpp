/*
    Author: Levi Spellmeyer
    Title: lgspellmey42.cpp
    Date: 10-1-2024
    Description: Brute force algorithm to find the maximum value from a text file of values
*/


/* The maximum element problem asks to find the maximum element in an array. This program will
focus on a brute-force solution to the maximum element problem using a vector as well as a few
conditional statements to catch any errors. */

#include <iostream>
#include <fstream>
#include <vector>

// Main() takes in arguments from the command line, one of which is the file numbers will be read from
int main(int argc, char* argv[]) {

    std::vector<int> numbers; // Declares a vector of type int to store all values read from file
    int num;

    //This conditional statement checks to make sure that only one argument was typed in the CLI when compiling the program
    // The reason that we check for != 2 is becaue the program name is one of the arguements taken into consideration
    // Generally the one argument would be the name of the file storing the int values
    if (argc != 2) {
        std::cout << "Error: Invalid inputs when running program" << std::endl;
        return 0;
    }

    // sets the variable filename to the value sent when compiling progrom
    const char* filename = argv[1]; 
    std::ifstream Input_File(filename);

    // If the file can not open or an invalid file name was sent to the program and error will trigger and program ends
    if (!Input_File) {
        std::cout << "Error: Could not open input file" << std::endl;
        return 0;
    }

    // While loop iterates through the file storing the int values and pushes them into the vector
    while(Input_File >> num)
    {
        numbers.push_back(num);
    }

    // Conditional statement checks if the reason for leaving the while loop was an invalid value
    // If an invalid value triggered the while loop to end and error is displayed and program ends
    if (Input_File.fail() && !Input_File.eof())
    {
        std::cout << "ERROR: Invalid value within file";
        return 0;
    }

    // Closes file since we are done extracting values from it
    Input_File.close();

    // If no values are in vector program terminates due to an empty file
    if(numbers.size() == 0){
        std::cout << "ERROR: Empty file";
        return 0;        
    }

    //Sets int maxNum to the first value of the vector to prepare for comparing to find max value of the file
    int maxNum = numbers[0];

    // For loop iterates through the whole vector comparing numbers and replacing the value of variable maxNum as needed
    // After exiting the for loop the maximum value is then displayed to the user and program ends
    for (int i = 0; i < numbers.size(); i++)
    {
        if(numbers[i] > maxNum){
            maxNum = numbers[i];
        }
    }
    std::cout << maxNum << std::endl;
    return 0;
}
