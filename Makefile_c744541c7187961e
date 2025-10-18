# Makefile with compile and clean targets

# Compiler
CC = gcc
# Compiler flags
CFLAGS = -Wall -Wextra -g
# Target executable name
TARGET = program
# Source files
SOURCES = $(wildcard *.c)
# Object files
OBJECTS = $(SOURCES:.c=.o)

# Default target
all: $(TARGET)

# Compile target
$(TARGET): $(OBJECTS)
	$(CC) $(OBJECTS) -o $(TARGET)

# Rule to compile .c files to .o files
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# Clean target - removes compiled files
clean:
	rm -f $(OBJECTS) $(TARGET)

# Clean all - removes all generated files
clean-all: clean
	rm -f *.o *.exe core

# Help target
help:
	@echo "Available targets:"
	@echo "  all      - builds the program"
	@echo "  clean    - removes object files and executable"
	@echo "  clean-all - removes all generated files"
	@echo "  help     - shows this help message"