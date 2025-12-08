

; JE means Jump if equal 
; JNE means Jump if not equal
; JL means Jump if less 
; JG means Jump if greater  
; JGE means Jump if greater or equal 
; JLE means Jump if less or equal 

; L1 and L2 are lebels
; You can give any name and  lebel to it 

INCLUDE Irvine32.inc

.data 

a dword 2 
ms byte "Please enter a nuumber ",0ah,0dh,0
ms2 byte "The number is even ", 0ah,0dh,0
ms3 byte "The number is odd " ,0ah,0dh,0
ms4 byte "The program is done " ,0ah,0dh,0

.code 
main PROC

mov edx,offset ms
call writestring 

mov edx,0
call readint 

div a ;divide eax /a 

cmp edx,0   ; compare edx with zero 

JE L1  ; L1 portion will only run if we have above given comparison equal to 
JNE l2 ; L2 portion will only run if we have above given comparison not equal to 

;Here we are not writing L3  so L3 will run  automatically 

L1 : 
 mov edx,offset ms2
 call writestring
 jmp L3   ; moves to L3

L2 : 
  mov edx,offset ms3 
  call writestring 
  jmp L3 

L3 : 
   mov edx,offset ms4 
   call writestring 
   call readint 





exit  
main ENDP 
end main
