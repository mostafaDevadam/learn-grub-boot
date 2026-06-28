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



global gdt_flush
gdt_flush:
    mov eax, [esp + 4]  ; Get the pointer to the GDT structure from the C argument
    lgdt [eax]          ; Load the new GDT into the CPU hardware register

    mov ax, 0x10        ; 0x10 is the Data Segment Offset in our GDT
    mov ds, ax          ; Reload all data segment registers
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax
    jmp 0x08:.flush     ; 0x08 is the Code Segment Offset. Far jump flushes CPU cache!
.flush:
    ret