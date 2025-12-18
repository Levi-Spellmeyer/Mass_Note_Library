/*
    Author: Levi Spellmeyer
    Title: lgspellmey42.cpp
    Date: 11/22/2024
    Description: Find the maximum element of an array using recurssion
*/
#include <iostream>
#include <fstream>
#include <vector>

int FindMax(int, std::vector<int>&, int); //function protocol

// Main() takes in arguments from the command line, one of which is the file numbers will be read from
int main(int argc, char* argv[]) {

    std::vector<int> numbers; // Declares a vector of type int to store all values read from file
    int num;

    //This conditional statement checks to make sure that only 2 arguments were typed in the CLI when compiling the program the program name and the file with numbers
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
    while(Input_File >> num) {
        numbers.push_back(num);
    }

    // Conditional statement checks if the reason for leaving the while loop was an invalid value
    // If an invalid value triggered the while loop to end and error is displayed and program ends
    if (Input_File.fail() && !Input_File.eof()) {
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

    int len = numbers.size();
    int currMax = numbers[0];
    int MaxNum = FindMax(currMax, numbers, len); // <------------- starts the recurssive call

    std::cout << MaxNum << std::endl;
    return 0;
}


int FindMax(int CurrMax, std::vector<int>& numbers, int length){
    
    if (length < 0){
        return CurrMax;
    }

    if (numbers[length] > CurrMax){
        CurrMax = numbers[length];
    }

    return FindMax(CurrMax, numbers, length-1);
}
