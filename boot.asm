; Multiboot header constants
MULTIBOOT_MAGIC    equ 0x1BADB002       ; GRUB looks for this magic number
MULTIBOOT_FLAGS    equ 0x00             ; Alignment flags
MULTIBOOT_CHECKSUM equ -(MULTIBOOT_MAGIC + MULTIBOOT_FLAGS)

section .multiboot
align 4
    dd MULTIBOOT_MAGIC
    dd MULTIBOOT_FLAGS
    dd MULTIBOOT_CHECKSUM

section .text
global _start
extern kernel_main                      ; This is our C function

_start:
    mov esp, stack_top                  ; Set up the stack pointer register
    call kernel_main                    ; Jump to our C code

    cli                                 ; Disable hardware interrupts
.hang:
    hlt                                 ; Halt the CPU if C code exits
    jmp .hang

section .bss
align 16
stack_bottom:
    resb 16384                          ; Reserve 16 Kilobytes for the stack
stack_top: