BITS 32

SECTION .data
  ; Displays program title, added newline
  programTitle DB "The Adding Program", 0Ah
  titleLength EQU $-programTitle

  userMsg1 DB 'Please enter a number: '
  lenUserMsg1 EQU $-userMsg1

  userMsg2 DB 'Please enter another number: '
  lenUserMsg2 EQU $-userMsg2

  resultMsg DB 'The answer is: '
  lenResultMsg EQU $-resultMsg


SECTION .bss
  num1 RESB 2
  num2 RESB 2
  sum RESB 2


SECTION .text
  GLOBAL _start


_start:
  ;display title of program
  mov eax, 4
  mov ebx, 1
  mov ecx, programTitle
  mov edx, titleLength
  int 80h


  ;prompt for first number and store it
  mov eax, 4            ;system call for sys_write
  mov ebx, 1            ;standard output
  mov ecx,userMsg1      ;msg to write
  mov edx, lenUserMsg1  ;msg length
  int 80h               ;call kernel 

  mov eax, 3            ;system call for sys_read
  mov ebx, 0            ;standard input
  mov ecx, num1         ;where to read into
  mov edx, 2            ;length of input
  int 80h               ;call kernel


  ; prompt for 2nd number and read it in to num2
  mov eax, 4
  mov ebx, 1
  mov ecx, userMsg2
  mov edx, lenUserMsg2
  int 80h

  mov eax, 3
  mov ebx, 0
  mov ecx, num2
  mov edx, 2
  int 80h 


  ;Convery both num1 and num2 to int
  movzx eax, byte [num1]     
  sub eax, 48
  movzx ebx, byte [num2]
  sub ebx, 48

  ;Add eax and ebx together
  add eax, ebx

  ;Convery back into ascii value
  add eax, 48
  mov [sum], al

  ; display the output statment
  mov eax, 4
  mov ebx, 1
  mov ecx, resultMsg
  mov edx, lenResultMsg
  int 80h

  ;Output the sum of numbers
  mov eax, 4
  mov ebx, 1
  mov ecx, sum
  mov edx, 1
  int 80h

  ;Exit Code
  mov eax, 1
  mov ebx, 0
  int 80h


