

INCLUDE Irvine32.inc

.data 

age_allowed dword 25  
age_user dword ? 
ms byte "Please enter Your age ",0ah,0dh,0
ms2 byte  "You are egligible  ", 0ah,0dh,0
ms3 byte "You are not allowed  " ,0ah,0dh,0

.code 
main PROC

mov edx,offset ms
call writestring 

call readint ;

mov age_user,eax   

cmp age_user,age_allowed

JGE L2 
JL L3
L2: 
 mov edx,offset ms2 
 call writestring 
 jmp endprog

L3: 
 mov edx, offset ms3
 call writestring 
 jmp endprog 

endprog :
 exit 

 
main ENDP 
end main
