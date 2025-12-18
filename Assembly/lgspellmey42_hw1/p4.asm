BITS 32

SECTION .data
  programTitle DB "The Swapping Problem", 0Ah
  titleLen EQU $-programTitle

  inputPrompt DB "Please enter a two character string: "
  promptLen EQU $-inputPrompt

  output DB "The answer is: "
  outputLen EQU $-output

SECTION .bss
  two_char_string resb 2        

SECTION .text
  GLOBAL _start


_start:
  mov eax, 4
  mov ebx, 1
  mov ecx, programTitle
  mov edx, titleLen
  int 80h

  mov eax, 4
  mov ebx, 1
  mov ecx, inputPrompt
  mov edx, promptLen
  int 80h

  mov eax, 3
  mov ebx, 0
  mov ecx, two_char_string
  mov edx, 3
  int 80h

  mov al, [two_char_string]
  mov ah, [two_char_string+1]
  mov [two_char_string], ah
  mov [two_char_string+1], al
  int 80h

  mov eax, 4
  mov ebx, 1
  mov ecx, output
  mov edx, outputLen
  int 80h

  mov eax, 4
  mov ebx, 1
  mov ecx, two_char_string
  mov edx, 2
  int 80h

  mov eax, 1
  mov ebx, 0
  int 80h