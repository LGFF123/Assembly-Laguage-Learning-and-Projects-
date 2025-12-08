INCLUDE Irvine32.inc

.data 
a dword ?
b dword ?

m1 byte  "Please enter the value of a ",0ah,0dh,0
m2 byte  "Please enter the value of b ",0ah,0dh,0
m3 byte  "The value of a is ",0ah,0dh,0
m4 byte  "The value of b is ",0ah,0dh,0
.code 
main PROC

mov edx,offset m1 
call writestring 

call readint 

mov a,eax ; suppose 5


mov edx,offset m2 
call writestring 
call readint 

mov b,eax ;suppose 8 

; now make a=a+b =13

mov eax,a ; a= value updated to a+b 
add eax,b

mov a,eax

; now a has 13 ,now make b=a-b 

mov eax,a  ; b=8 ,eax=8 
sub eax,b  ;13-8 
mov b,eax  ; b value updated to a 


; step 3: a = a - b
mov eax,a
sub eax,b
mov a,eax


mov edx,offset m3 
call writestring 
mov eax,a
call writeint 


mov edx,offset m4
call writestring 
mov eax,b
call writeint 

call readint 


exit  
main ENDP 
end main
