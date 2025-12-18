BITS 32

SYS_EXIT equ 1
SYS_READ equ 3
SYS_WRITE equ 4
STDIN equ 0
STDOUT equ 1

SECTION .data
  enter_string DB 'Please enter a string: '
  len_string_prompt EQU $-enter_string

  msg_palindrome DB 'It is a palindrome'
  len_msg_palindrome EQU $-msg_palindrome

  msg_not_p DB 'It is NOT a palindrome'
  len_not_p EQU $-msg_not_p

SECTION .bss
  buffer RESB 1024


SECTION .text
  GLOBAL _start


_start:
  program_loop:                     ;Program will loop until user hits enteer with no text  

    mov eax, SYS_WRITE              ; Prompts user to enter a string
    mov ebx, STDOUT
    mov ecx, enter_string
    mov edx, len_string_prompt
    int 0x80

    mov eax, SYS_READ               ;User input is read into buffer
    mov ebx, STDIN
    mov ecx, buffer
    mov edx, 1024
    int 0x80    

    cmp [buffer], 10                ; If user only hit enter (no string) jump to where program ends
    je exit_program:

    dec eax                         ;Used to remove the newline character  from the string

    call is_palindrome              ; Function call for is_palindrome

    cmp eax, 1                      ; If output != 1 display is not palindrome 
    jne is_not
    jmp display_output              ; Else output is palindrome

    display_output:                 ; Displays message that string is a palindrome
      mov eax, SYS_WRITE
      mov ebx, STDOUT
      mov ecx, msg_palindrome
      mov edx, len_msg_palindrome
      int 0x80
      jmp program_loop   

    is_not:                         ; Displays message that string is not palindrome
      mov eax, SYS_WRITE
      mov ebx, STDOUT
      mov ecx, msg_not_p
      mov edx, len_not_p
      int 0x80
      jmp program_loop    


  exit_program:                   ; Exit program
    mov eax, SYS_EXIT
    int 0x80

is_palindrome:                    ;Function that returns a 1 or 0 depending on if string is palindrome
  mov esi, buffer
  mov edi, buffer
  add edi, eax                    ; This sets edi to the last character of the input string (eax has len of string)
  dec edi

  compare:
    cmp esi, edi                  ;While esi is smaller than edi
    jge palindrome                ; if esi beomes larger than edi then string has been fully traversed without any non matching characters

    mov al, byte [esi]
    mov bl, byte [edi]
    cmp al,bl                     ; compare the characters pointed to by esi and edi
    jne not_palindrome            ; if not equal to each other return that string is not palindrome

    inc esi
    dec edi
    jmp compare

  palindrome:       
    mov eax, 1
    ret

  not_palindrome:
    mov eax, 0
    ret
