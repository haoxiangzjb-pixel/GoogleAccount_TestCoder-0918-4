.section .text
.global add_numbers

# Function to add two numbers
# Parameters: 
#   %rdi - first number
#   %rsi - second number
# Returns: sum in %rax
add_numbers:
    movq    %rdi, %rax    # Move first parameter to %rax
    addq    %rsi, %rax    # Add second parameter to %rax
    ret                   # Return with sum in %rax