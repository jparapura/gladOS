.section .text
.global _entry
_entry:
        # Set up a stack pointer per CPU core. 
        # For simplicity, we just assign a hardcoded 4096-byte stack.
        la sp, stack0
        li a0, 4096
        add sp, sp, a0
        
        # Jump to the main C function
        call main

loop:
        j loop

.section .bss
.balign 16
stack0:
        .space 4096
