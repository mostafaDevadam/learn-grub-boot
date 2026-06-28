# Define compilers and linkers
AS = nasm
CC = gcc
LD = ld

# Define build flags
ASFLAGS = -f elf32
CFLAGS  = -m32 -ffreestanding -O2 -Wall -Wextra
LDFLAGS = -m elf_i386 -T linker.ld

# File and Directory names
TARGET = my_kernel.bin
ISO_DIR = isodir
ISO_NAME = my_os.iso

# Default rule: builds the ISO
all: iso

# Rule to link the object files into the kernel binary
$(TARGET): boot.o kernel.o
	$(LD) $(LDFLAGS) boot.o kernel.o -o $(TARGET)

# Rule to assemble boot.asm
boot.o: boot.asm
	$(AS) $(ASFLAGS) boot.asm -o boot.o

# Rule to compile kernel.c
kernel.o: kernel.c
	$(CC) $(CFLAGS) -c kernel.c -o kernel.o

# NEW RULE: Builds the bootable ISO file
iso: $(TARGET)
	@mkdir -p $(ISO_DIR)/boot/grub
	@cp $(TARGET) $(ISO_DIR)/boot/$(TARGET)
	@echo 'menuentry "Mein OS#" {' > $(ISO_DIR)/boot/grub/grub.cfg
	@echo '    multiboot /boot/$(TARGET)' >> $(ISO_DIR)/boot/grub/grub.cfg
	@echo '}' >> $(ISO_DIR)/boot/grub/grub.cfg
	grub-mkrescue -o $(ISO_NAME) $(ISO_DIR)

# Updated run rule to boot the physical ISO instead of just the raw binary
run: iso
	qemu-system-x86_64 -cdrom $(ISO_NAME)

# Clean rule to wipe away compiled assets and the staging directory
clean:
	rm -rf *.o $(TARGET) $(ISO_DIR) $(ISO_NAME)