BITS 32

SECTION .data
  programTitle DB "The Multiplying Program"
  lenProgramTitle EQU $-programTitle

  msg1 DB "Please enter a single digit number: "
  lenMsg1 EQU $-msg1

  productMsg DB "The anser is: "
  lenProductMsg EQU $-productMsg


SECTION .bss
  num1 RESB 2
  num2 RESB 2
  product RESB 2



SECTION .text
  GLOBAL _start


_start:
  ; zeros out the ax register (personal note: ah=8 + al=8 = ax)
  mov ax, 0

  ; Prompts user for their first number
  mov eax, 4
  mov ebx, 1
  mov ecx, msg1
  mov edx, lenMsg1
  int 80h

  ; Keyboard input read in for num1
  mov eax, 3
  mov ebx, 0
  mov ecx, num1
  mov edx, 2
  int 80h

  ; Prompts user for their second number
  mov eax, 4
  mov ebx, 1
  mov ecx, msg1
  mov edx, lenMsg1
  int 80h

  ; Keyboard input read in for num 2
  mov eax, 3
  mov ebx, 0
  mov ecx, num2
  mov edx, 2
  int 80h

  ; converting first input into number and loading it into al
  movzx eax, byte [num1]
  sub al, 48

  ; converts num2 into a number stored in ebx
  movzx ebx, byte [num2]
  sub ebx, 48

  ; Multiplying the 1 numbers and loading the result into productMsg
  imul ebx
  add al, '0'               ; converting back to ascii value
  mov byte [product], al          

  mov eax, 4
  mov ebx, 1
  mov ecx, productMsg
  mov edx, lenProductMsg
  int 80h

  mov eax, 4
  mov ebx, 1
  mov ecx, product
  mov edx, 2
  int 80h

  ;Exit program
  mov eax, 1
  mov ebx, 0
  int 80h