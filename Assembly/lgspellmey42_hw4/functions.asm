BITS 32

GLOBAL is_palindrome
GLOBAL addstr
GLOBAL factstr
GLOBAL palindrome_check

EXTERN atoi
EXTERN fact
EXTERN c_is_palindrome

SECTION .data
    strPalindromePrompt DB "Enter the string you wish to test here: ", 0
    lenStrPrompt EQU $-strPalindromePrompt

    palindromeMsg db "It is a palindrome", 0
    lenIsPal EQU $-palindromeMsg

    notPalindromeMsg db "It is NOT a palindrome", 0
    lenNotPal EQU $-notPalindromeMsg

SECTION .bss
    buffer RESB 1024

SECTION .text
addstr:
    push ebp
    mov ebp, esp
    push ebx

    mov eax, [ebp+8]
    push eax            ; Push param I want to send to atoi onto stack
    call atoi           ; Call atoi, return value stored in eax
    add esp, 4            
    mov ebx, eax           

    mov eax, [ebp+12]
    push eax
    call atoi
    add esp, 4      ; Added 4 to esp to clean up stack 

    add eax, ebx

    pop ebx
    pop ebp
    ret


is_palindrome:
    push ebp
    mov ebp, esp
    push esi
    push edi
    push ebx

    mov esi, [ebp+8]    
    mov edi, esi         

    find_end:
        cmp byte [edi], 0
        je got_len
        inc edi
        jmp find_end

    got_len:
        dec edi          

    compare:
        cmp esi, edi
        jge palindrome   

        mov al, [esi]
        mov bl, [edi]
        cmp al, bl
        jne not_palindrome

        inc esi
        dec edi
        jmp compare

    palindrome:
        mov eax, 1
        jmp done

    not_palindrome:
        mov eax, 0
        jmp done

    done:
        pop ebx
        pop edi
        pop esi
        pop ebp
        ret


factstr:
    push ebp
    mov ebp, esp

    push dword [ebp+8]

    call atoi
    add esp, 4

    push eax
    call fact          ; Calls fact function in c overwriting eax with return val
    add esp, 4

    pop ebp
    ret


palindrome_check:
    push ebp
    mov ebp, esp
    push ebx

    mov eax, 4
    mov ebx, 1
    mov ecx, strPalindromePrompt
    mov edx, lenStrPrompt
    int 0x80

    mov eax, 3
    mov ebx, 0
    mov ecx, buffer
    mov edx, 1024
    int 0x80

    mov byte [buffer + eax - 1], 0 ;
    push buffer

    call c_is_palindrome

    add esp,4
    cmp eax, 1
    je label_is_palindrome
    jmp is_not_palindrome


label_is_palindrome:
    mov eax, 4                ; syscall: write
    mov ebx, 1                ; file descriptor: stdout
    mov ecx, palindromeMsg    ; message
    mov edx, lenIsPal
    int 0x80
    jmp endPalindromeCheck

is_not_palindrome:
    mov eax, 4                ; syscall: write
    mov ebx, 1                ; file descriptor: stdout
    mov ecx, notPalindromeMsg ; message
    mov edx, lenNotPal
    int 0x80


endPalindromeCheck:
    pop ebx
    pop ebp
    ret
   