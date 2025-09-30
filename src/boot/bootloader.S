# Generate 16-bit code meant for real mode
.code16

.global _start

_start:
    # Setup segment registers
    xorw %ax, %ax
    movw %ax, %ds           # Start Data Segment at address 0
    movw %ax, %es           # Start Extra Segment at address 0
    movw %ax, %ss           # Start Stack Segment at address 0
    movw $0x7c00, %sp       # Put stack right before our code

    # Print Hello World
    movw $msg, %si
    call print_string

    # Halt the system
halt:
    hlt
    jmp halt                # In case hlt was interrupted

# Fn: Print null-terminated string.
# Arg: SI = pointer to start of null-terminated string.
print_string:
    movb (%si), %al         # Load [DS:SI] (current char) into AL
    incw %si                # Increment SI
    testb %al, %al          # Test if char is 0
    jz print_string_done
    movb $0x0e, %ah         # BIOS teletype function
    movw $0x0007, %bx       # Page 0 (light gray on black)
    int $0x10               # BIOS interrupt
    jmp print_string
print_string_done:
    ret

msg:
    .asciz "Hello World!\r\n"

# Jump to byte 510 in output file (to ensure boot sector is exactly 512 bytes)
.org 510

# Boot signature
.word 0xaa55
