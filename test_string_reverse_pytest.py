import pytest

def reverse_string(s):
    """
    Function to reverse a string.
    
    Args:
        s (str): Input string to reverse
        
    Returns:
        str: Reversed string
    """
    return s[::-1]

def test_reverse_string_basic():
    """Test basic string reversal functionality."""
    assert reverse_string("hello") == "olleh"
    assert reverse_string("world") == "dlrow"

def test_reverse_string_edge_cases():
    """Test edge cases for string reversal."""
    assert reverse_string("") == ""
    assert reverse_string("a") == "a"
    assert reverse_string("ab") == "ba"

def test_reverse_string_special_chars():
    """Test string reversal with special characters."""
    assert reverse_string("!@#$") == "$#@!"
    assert reverse_string("12345") == "54321"
    assert reverse_string("Hello, World!") == "!dlroW ,olleH"

def test_reverse_string_palindromes():
    """Test string reversal with palindromes."""
    assert reverse_string("racecar") == "racecar"
    assert reverse_string("level") == "level"
    assert reverse_string("noon") == "noon"

if __name__ == "__main__":
    pytest.main()