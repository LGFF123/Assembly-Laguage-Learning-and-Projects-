INCLUDE Irvine32.inc

.data
pi DWORD 3         
r DWORD ?
result DWORD ?


msg1 BYTE "Enter value of r: ", 0ah,0dh,0
msg2 BYTE "Result is: ",0ah,0dh,0

.code
main PROC

 
    mov edx, OFFSET msg1
    call WriteString
    call ReadInt        
    mov r, eax

    ; area = pi * r * r
    mov eax, r
    mul r              
    mov ebx, pi
    mul ebx         
    mov result, eax

    ; Print result
    mov edx, OFFSET msg2
    call WriteString
    mov eax, result
    call WriteInt
  
  
  main ENDP
END main
