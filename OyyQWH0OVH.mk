CC=gcc
CFLAGS=-Wall -Wextra -std=c99

# Default target
all: program

# Compile the program
program: main.c
	$(CC) $(CFLAGS) -o program main.c

# Clean build artifacts
clean:
	rm -f program

.PHONY: all clean
