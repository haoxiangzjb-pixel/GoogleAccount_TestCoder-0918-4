# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -O2

# Source directory
SRCDIR = src

# Build directory
BUILDDIR = build

# Test directory
TESTDIR = test

# Source files (adjust these based on your actual source files)
SOURCES = $(wildcard $(SRCDIR)/*.cpp)

# Object files
OBJECTS = $(SOURCES:$(SRCDIR)/%.cpp=$(BUILDDIR)/%.o)

# Executable name
TARGET = myapp

# Test executable name
TEST_TARGET = test_$(TARGET)

.PHONY: all build test clean run run-tests

# Default target
all: build

# Build target
build: $(TARGET)

# Link the executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)
	@echo "Build completed: $(TARGET)"

# Compile source files into object files
$(BUILDDIR)/%.o: $(SRCDIR)/%.cpp
	@mkdir -p $(BUILDDIR)
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
test: $(TEST_TARGET)
	@echo "Running tests..."
	./$(TEST_TARGET)

# Build test executable (this is a simplified example)
$(TEST_TARGET): $(OBJECTS)
	@echo "Building tests..."
	# This would need to be adjusted based on your test framework and files
	# For now, we'll just link the object files with a test runner
	$(CXX) $(CXXFLAGS) $(OBJECTS) -o $(TEST_TARGET)
	@echo "Tests built: $(TEST_TARGET)"

# Clean target
clean:
	@echo "Cleaning build files..."
	@rm -rf $(BUILDDIR)
	@rm -f $(TARGET)
	@rm -f $(TEST_TARGET)
	@echo "Clean completed"

# Run the built executable
run: build
	@echo "Running $(TARGET)..."
	./$(TARGET)

# Run tests
run-tests: test
	@echo "Running tests..."
	./$(TEST_TARGET)