CC = riscv64-linux-gnu-gcc
LD = riscv64-linux-gnu-ld
QEMU = qemu-system-riscv64

CFLAGS = -Wall -Werror -O -fno-omit-frame-pointer -ggdb -gdwarf-2
CFLAGS += -mcmodel=medany -fno-pie -no-pie -march=rv64g -mabi=lp64d

kernel: entry.S main.c kernel.ld
	$(CC) $(CFLAGS) -c entry.S -o entry.o
	$(CC) $(CFLAGS) -c main.c -o main.o
	$(LD) -T kernel.ld -o kernel.elf entry.o main.o

qemu: kernel
	$(QEMU) -machine virt -bios none -kernel kernel.elf -nographic

clean:
	rm -f *.o kernel.elf
