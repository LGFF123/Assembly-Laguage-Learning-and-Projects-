INCLUDE Irvine32.inc

.data 

m1 BYTE "Please  enter the value of x",0ah,0dh,0
m2 BYTE "Please  enter the value of y"0ah,0dh,0
M3 byte "The value of x square is "0ah,0dh,0
M4 BYTE "The value of y square is "0ah,0dh,0

n1 dword ?
n2 dword ? 


.code 
main PROC


mov edx,offset m1 
call writestring 
call readint 

mov n1,eax


mov edx,offset m2
call writestring 
call readint 

mov n2,eax


mov n1,eax
mul n1

mov edx, offset M3	
call writestring
call writeint 

mov n2,eax
mul n2

mov edx, offset M4	
call writestring
call writeint 



exit  
main ENDP 
end main
