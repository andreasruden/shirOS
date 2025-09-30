CC := gcc
LD := ld
BUILDDIR := build
SRCDIR := src

all: $(BUILDDIR)/boot/bootloader.bin

$(BUILDDIR)/boot:
	mkdir -p $@

$(BUILDDIR)/boot/bootloader.o: $(SRCDIR)/boot/bootloader.S | $(BUILDDIR)/boot
	$(CC) -c -o $@ $<

$(BUILDDIR)/boot/bootloader.bin: $(BUILDDIR)/boot/bootloader.o
	$(LD) -Ttext 0x7c00 --oformat=binary -o $@ $<
