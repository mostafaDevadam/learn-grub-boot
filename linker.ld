ENTRY(_start)

SECTIONS {
    /* GRUB loads kernels starting at 1 Megabyte address boundary */
    . = 1M;

    .text : {
        *(.multiboot)   /* Put multiboot header first! */
        *(.text)
    }

    .rodata : { *(.rodata) }
    .data   : { *(.data) }
    .bss    : { *(.bss) }
}