Include Irvine32.inc

.data

num1 DWORD ? 
num2 DWORD ? 

first_number BYTE "Please enter the First number ",0ah,0dh,0
second_number BYTE "Please enter the 2nd Number to add in it ",0ah,0dh,0
result byte "The sum of both the number is =",0dh,0ah,0

.code   ;readint = "cin" store the int ;readstring  =store the string 
        ;writeint ="cout" print the  int ;readstring= print the string 
main PROC  

mov edx,offset first_number ; read "Just show string "
call writestring  ; print the string 
call readint 

mov num1,eax
mov edx,offset second_number 
call writestring 
call readint 

mov num2,eax
add eax,num1

mov edx,offset result 
call writestring 
call writeint 

exit  
main ENDP
end main 



