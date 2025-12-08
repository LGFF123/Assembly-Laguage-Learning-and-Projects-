INCLUDE Irvine32.inc

.data
num1 DWORD ?
num2 DWORD ?
result DWORD ?
msg1 BYTE "Enter first number: ",0ah,0dh,0
msg2 BYTE "Enter second number: ",0ah,0dh,0
msg3 BYTE "Enter the third number : ",0ah,0dh,0
msg4 BYTE " The result is ",0ah,0dh,0

.code
main PROC

    ; Prompt and read first number
    mov edx, OFFSET msg1
    call WriteString
    call ReadInt
    mov num1, eax        ; store first number

    ; Prompt and read second number
    mov edx, OFFSET msg2
    call WriteString
    call ReadInt
    mov num2, eax        ; store second number

    ; Multiply the two numbers
    mov eax, num1
    mov ebx, num2
    mul ebx             
    mov result, eax

     mov edx, OFFSET msg3
    call WriteString
    call readint
    mul result 
     

    mov edx,offset msg4
    call writestring  
    call writeint 

    exit 


    
main ENDP
END main
