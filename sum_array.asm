; sum_array.asm - Sum of array in Asataasembly
; Numbers: 10,25, 30, 15, 20 = Total 100
section .data
    numbers dq 10, 25, 30, 15, 20
    count equ 5
    msg db "Total sum: 100", 10
    msg_len equ $ - msg

section .text
    global _start

_start:
  ; sum loop
  xor rax, rax
  xor rcx, rcx
  mov rsi, numbers

sum_loop:
  cmp rcx, count
  je done
  add rax, [rsi + rcx*8]
  inc rcx
  jmp sum_loop

done:
  ; print message
  mov rax, 1
  mov rdi, 1
  mov rsi, msg
  mov rdx, msg_len
  syscall

  ; exit
  mov rax, 60
  xor rdi, rdi
  syscall
