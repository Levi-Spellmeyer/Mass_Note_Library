/*
    Name: Levi Spellmeyer
    Title: lgspellmey42.cpp
    date: 9/12/2024
    Purpose: Given 2 numbers m and n, the program will find the greatest
			common divisor of the two numbers based on Euclid's algorithm.
*/
#include <iostream>
#include <sstream>

//Function that returns the gcd of any two specified integers m and n
void calculate_gcd(int m, int n){

// Defines 2 static variables that are used to output origional parameters of function
// Static variables will not be overwritten as function is recursively called
	static int a = m;
	static int b = n;

// If statement to catch instance where integers m and n are set to value of 0
// In terms of Euclid’s Theorem this is undefined and outputs such message
	if(m==0 && n==0){
		std::cout << "gcd(" << a << "," << n << ") is not defined";
		return; 
	}

// Base condition that will stop/signal that no more recursive calls are needed
// When the integer dividing m=0 we know there are no more remainders and m is the gcd
	else if(n==0){
		std::cout << "gcd(" << a << "," << b << ") = " << abs(m);
		return;
	}

// Recursive call to calculate_gcd() if above else if statement is not satisfied
// Parameters of n and the remainder of m%n are sent as the parameters for next iteration
	calculate_gcd(n, m%n);
}



void usage(char *name) {
	std::cerr << "Calculates the greatest common divisor of two numbers." << std::endl;
	std::cerr << "usage:" << name << " [m] [n]" << std::endl;
	std::cerr << "m,n integers, not both zero" << std::endl;
}

int main(int argc, char *argv[]) {
	int m = 0;
	int n = 0;

	if(argc != 3) {
		std::cerr << "Invalid number of arguments." << std::endl << std::endl;
		usage(argv[0]);

		return 0;
	}

	std::istringstream iss(argv[1]);
	if((iss>>m).fail() || !iss.eof()) {
		std::cerr << argv[1] << " is not a valid integer." << std::endl << std::endl;
		usage(argv[0]);

		return 0;
	}

	iss.str(argv[2]);
	iss.clear();
	if((iss>>n).fail() || !iss.eof()) {
		std::cerr << argv[2] << " is not a valid integer." << std::endl << std::endl;
		usage(argv[0]);

		return 0;
	}

	calculate_gcd(m, n);

	return 0;
}
