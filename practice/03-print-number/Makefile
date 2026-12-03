.PHONY: all run clean

all: /tmp/print-number

/tmp/print-number.o: hello.asm
	nasm -f elf64 hello.asm -o /tmp/print-number.o

/tmp/print-number: /tmp/print-number.o
	ld /tmp/print-number.o -o /tmp/print-number

run: /tmp/print-number
	/tmp/print-number

clean:
	rm -f /tmp/print-number.o /tmp/print-number
