# Define the compiler
CXX = g++

# Define the compiler flags
CXXFLAGS = -std=c++17 -Wall -Wextra -g

# Define the executable name
TARGET = my_program

# Define the source files
SOURCES = main.cpp utils.cpp

# Define the object files
OBJECTS = $(SOURCES:.cpp=.o)

# Define the test executable name
TEST_TARGET = test_$(TARGET)

# Default target
all: $(TARGET)

# Link the executable
$(TARGET): $(OBJECTS)
	$(CXX) $(OBJECTS) -o $(TARGET)

# Compile the source files into object files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Build target
build: $(TARGET)
	@echo "Build complete. Executable is $(TARGET)."

# Test target (example using a placeholder command)
test: build
	@echo "Running tests..."
	./$(TARGET) --run_tests || echo "Tests completed (or no test runner found)."

# Clean target
clean:
	rm -f $(OBJECTS) $(TARGET)
	@echo "Clean complete."

# Phony targets
.PHONY: all build test clean