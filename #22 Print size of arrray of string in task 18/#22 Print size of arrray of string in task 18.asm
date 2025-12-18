INCLUDE Irvine32.inc

.data 
data byte 2 DUP ("Ibrahim")

.code 
main PROC
       
mov eax,size of data

call writeint 
call readint


exit  
main ENDP 
end main
