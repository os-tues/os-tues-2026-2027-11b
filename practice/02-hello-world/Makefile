.PHONY: all run clean

all: /tmp/hello

/tmp/hello.o: hello.asm
	nasm -f elf64 hello.asm -o /tmp/hello.o

/tmp/hello: /tmp/hello.o
	ld /tmp/hello.o -o /tmp/hello

run: /tmp/hello
	/tmp/hello

clean:
	rm -f /tmp/hello.o /tmp/hello
