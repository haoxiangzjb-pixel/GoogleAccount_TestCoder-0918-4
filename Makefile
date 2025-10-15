# Makefile for a C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17

# Source files
SOURCES = main.cpp

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Executable name
EXECUTABLE = my_program

# Build the executable
build: $(EXECUTABLE)

$(EXECUTABLE): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $@ $^

# Compile source files into object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Run tests (example target, customize as needed)
test:
	@echo "Running tests..."
	# Add your test commands here, e.g., ./run_tests
	# Example: ./$(EXECUTABLE) --test

# Clean build artifacts
clean:
	rm -f $(OBJECTS) $(EXECUTABLE)

# Declare phony targets
.PHONY: build test clean