INCLUDE Irvine32.inc

.data 


m1 BYTE "Please enter a 5 digit number " ,0ad,0dh,0
m2 BYTE "The value given after swiping is ",0ad,0dh,0
revnum dword ? 
number dword ?
n1 dword ?
n2 dword ?
n3 dword ?
n4 dword ?
n5 dword ?

.code 
main PROC
      
mov edx,offset m1 
call writestring 

call readint 
mov number,eax ;12345 is in number 

mov edx,0 ; Clearing edx to  store remainder 
mov eax,number 
mov ebx,10 

;---Divide by ebx=10 to get reminader and quotient 
div ebx           ;div 10 by 12345 =1234
mov n1,edx        ;n1 has 5
mov  edx ,0       ; Clear edx

div ebx           ;div 10 by 1234 =123
mov n2,edx        ;n1 has 4
mov  edx ,0       ; Clear edx

div ebx           ;div 10 by 123 =12
mov n3,edx        ;n1 has 3
mov  edx ,0       ; Clear edx

div ebx           ;div 10 by 12 =1
mov n4,edx        ;n1 has 2
mov  edx ,0       ; Clear edx

mov n5 ,eax       ; n5 has 1 


mov eax,n1 
mov ebx,10000
mul ebx  ;eax has 50000
mov revnum,eax

;revnum has 50000

mov eax,n2 
mov ebx,1000
mul ebx   ;now eax has 4000
add revnum,eax  ;now revnum has 54000

mov eax,n3
mov ebx,100
mul ebx   ;now eax has 300
add revnum,eax  ;now revnum has 54300

mov eax,n4
mov ebx,10
mul ebx   ;now eax has 20
add revnum,eax  ;now revnum has 54320

mov eax,n5 
add revnum,eax ; now revnum has 54321 


mov edx,offset m2
call writestring 
mov eax,revnum
call writeint
call readint 


exit  
main ENDP 
end main
