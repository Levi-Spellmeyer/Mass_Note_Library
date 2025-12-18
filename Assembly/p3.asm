BITS 32

SECTION .data
  msg1 DB "The Dividing Program", 0Ah
  lenMsg1 EQU $-msg1

  msg2 DB "Please enter a single digit number: "
  lenMsg2 EQU $-msg2

  msgQuotient DB "The quotient is: "
  lenMsgQuotient EQU $-msgQuotient

  msgRemainder DB "The Reamainder is: "
  lenMsgRemainder EQU $-msgRemainder

   newline DB 0xA, 0   ; Newline character (ASCII 0x0A) followed by null byte

SECTION .bss
  num1 RESB 2
  num2 RESB 2
  quotient RESB 1
  remainder RESB 1

SECTION .text
  GLOBAL _start

_start:
  ; Prints program title
  mov eax, 4
  mov ebx, 1
  mov ecx, msg1
  mov edx, lenMsg1
  int 80h

 ; prints 1st number prompt
  mov eax, 4
  mov ebx, 1
  mov ecx, msg2
  mov edx, lenMsg2
  int 80h

  ; reads in first number
  mov eax, 3
  mov ebx, 0
  mov ecx, num1
  mov edx, 2
  int 80h
  
  ; prompt for second number
  mov eax, 4
  mov ebx, 1
  mov ecx, msg2
  mov edx, lenMsg2
  int 80h

  ; reads in second number
  mov eax, 3
  mov ebx, 0
  mov ecx, num2
  mov edx, 2
  int 80h

  ; converts ASCII to int
  movzx eax, byte [num1]
  sub eax, 48
  movzx ebx, byte [num2]
  sub ebx, 48

  ; perform division and convert back to ASCII
  idiv bl
  
  
  ; convert back to ASCII
  add al, '0'
  add ah, '0'

  ; stores the result
  mov [quotient], al
  mov [remainder], ah
  int 80h


  mov eax, 4
  mov ebx, 1
  mov ecx, msgQuotient
  mov edx, lenMsgQuotient
  int 80h

  mov eax, 4
  mov ebx, 1
  mov ecx, quotient
  mov edx, 1
  int 80h

 ; Print the newline character
  mov eax, 4
  mov ebx, 1
  mov ecx, newline
  mov edx, 1         
  int 80h

  mov eax, 4
  mov ebx, 1
  mov ecx, msgRemainder
  mov edx, lenMsgRemainder
  int 80h

  mov eax, 4
  mov ebx, 1
  mov ecx, remainder
  mov edx, 2
  int 80h

   ; Print the newline character
  mov eax, 4
  mov ebx, 1
  mov ecx, newline
  mov edx, 1          
  int 80h

  mov eax,1
  mov ebx,0
  int 80h
  