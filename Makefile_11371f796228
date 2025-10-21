# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Target name
TARGET = hello

# Source files
SOURCES = $(wildcard *.cpp)

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Test target name
TEST_TARGET = test

# Build target
build: $(TARGET)

# Link object files to create executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target (placeholder - you would add actual tests here)
test: build
	@echo "Running tests..."
	# Add your test commands here, for example:
	# ./$(TARGET) --test
	# Or run a separate test executable
	@echo "Tests completed."

# Clean build artifacts
clean:
	rm -f $(OBJECTS) $(TARGET)

# Additional clean to remove any test executables
distclean: clean
	rm -f $(TEST_TARGET)

# Phony targets
.PHONY: build test clean distclean