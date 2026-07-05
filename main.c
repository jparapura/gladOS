// The memory-mapped address for the UART control register
#define UART0 0x10000000
#define UART0_THR ((volatile unsigned char*)(UART0 + 0))

void uart_putc(char c) {
    // Write the character directly to the hardware register
    *UART0_THR = c;
}

void uart_puts(char *s) {
    while (*s) {
        uart_putc(*s++);
    }
}

int main() {
    // In a real OS, you'd initialize the UART speed here, 
    // but QEMU's virtual UART works out of the box.
    uart_puts("Hello World!\n");

    // Spin forever so the CPU doesn't wander off into random memory
    while(1) {}
}
