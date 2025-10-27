# Makefile for C++ project
# Randomly named Makefile for build, test, and clean targets

CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17
TARGET = main
SOURCES = $(wildcard *.cpp)
OBJECTS = $(SOURCES:.cpp=.o)

# Default target
.PHONY: all
all: build

# Build target
.PHONY: build
build: $(TARGET)
	@echo "Build completed successfully!"

$(TARGET): $(OBJECTS)
	$(CXX) $(CXXFLAGS) -o $@ $^

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Test target
.PHONY: test
test:
	@echo "Running tests..."
	# Add your test commands here
	# For example: ./test_runner
	@echo "Tests completed!"

# Clean target
.PHONY: clean
clean:
	rm -f *.o $(TARGET)
	@echo "Clean completed!"

# Help target
.PHONY: help
help:
	@echo "Available targets:"
	@echo "  build - Compile the project"
	@echo "  test  - Run tests"
	@echo "  clean - Remove generated files"
	@echo "  all   - Build the project (default)"
	@echo "  help  - Show this help message"