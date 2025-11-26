include Irvine32.inc 

.data 
num1 DWORD ? 
num2 DWORD ? 

message1 BYTE "Enter the first number ",0ah,0dh,0
message2 BYTE "Entet the second number please ",0ah,0dh,0

.code 
main PROC 

mov edx ,offset message1 
call writestring 
call readint 

mov num1,eax
mov edx,offset message2 
call writestring 
call readint 

mov num2,eax
xor edx,edx
mov eax,num2              ;For dividing do this 
mov ebx ,num1 

div ebx
call writeint 

exit 
main ENDP 
end main 

