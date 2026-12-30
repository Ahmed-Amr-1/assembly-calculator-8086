.model small
.stack 100h

.data
    menu db 10,13, "Calc: 1 Add, 2 Sub, 3 Mul, 4 Div: $"
    msg1 db 10,13, "Enter 1st number: $"
    msg2 db 10,13, "Enter 2nd number: $"
    msg3 db 10,13, "Result: $"
    
    opr  db ?
    num1 db ?
    num2 db ?

.code
main proc
    mov ax, @data
    mov ds, ax

    mov ah, 09h
    lea dx, menu
    int 21h

    mov ah, 01h
    int 21h
    mov opr, al

    mov ah, 09h
    lea dx, msg1
    int 21h

    mov ah, 01h
    int 21h
    sub al, 30h
    mov num1, al

    mov ah, 09h
    lea dx, msg2
    int 21h

    mov ah, 01h
    int 21h
    sub al, 30h
    mov num2, al

    mov ah, 09h
    lea dx, msg3
    int 21h

    mov al, opr
    cmp al, '1'
    je  do_add
    
    cmp al, '2'
    je  do_sub
    
    cmp al, '3'
    je  do_mul
    
    cmp al, '4'
    je  do_div
    
    jmp exit

do_add:
    mov al, num1
    add al, num2
    cmp al, 9
    jle print_single_add
    
    sub al, 10
    mov bl, al
    
    mov dl, '1'
    mov ah, 02h
    int 21h
    
    mov al, bl
    
print_single_add:
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h
    jmp exit

do_sub:
    mov al, num1
    cmp al, num2
    jl  is_negative
    
    sub al, num2
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h
    jmp exit

is_negative:
    mov dl, '-'
    mov ah, 02h
    int 21h
    
    mov al, num2
    sub al, num1
    add al, 30h
    mov dl, al
    mov ah, 02h
    int 21h
    jmp exit

do_mul:
    mov al, num1
    mov ah, 0     
    mul num2       


    mov cl, 10     
    div cl  
    
    mov bx, ax     
    
    cmp bl, 0     
    je print_ones_mul
    
    mov dl, bl    
    add dl, 30h
    mov ah, 02h
    int 21h

print_ones_mul:
    mov dl, bh     
    add dl, 30h
    mov ah, 02h
    int 21h
    jmp exit

do_div:
    mov al, num1
    mov ah, 0      
    
    cmp num2, 0    
    je exit        
    
    div num2       
                   
                   
    mov dl, al     
    add dl, 30h
    mov ah, 02h
    int 21h
    jmp exit

exit:
    mov ah, 4Ch
    int 21h

main endp
end main