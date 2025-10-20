# Makefile for C++ project

# Compiler
CXX = g++

# Compiler flags
CXXFLAGS = -Wall -Wextra -std=c++17 -g

# Target executable name
TARGET = main

# Source files
SOURCES = main.cpp

# Object files
OBJECTS = $(SOURCES:.cpp=.o)

# Test executable name
TEST_TARGET = test

# Build target
build: $(TARGET)

# Link object files to create executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile source files to object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target - compiles and runs test executable
# Note: This assumes you have a test.cpp file with your tests
test: $(TEST_TARGET)
	./$(TEST_TARGET)

# Create test executable (this would compile and link test files)
$(TEST_TARGET): test.cpp $(filter-out main.o, $(OBJECTS))
	$(CXX) $(CXXFLAGS) $^ -o $(TEST_TARGET)

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET) $(TEST_TARGET)

# Phony targets
.PHONY: build test clean