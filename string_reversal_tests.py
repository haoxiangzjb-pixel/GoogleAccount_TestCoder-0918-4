def reverse_string(s):
    """
    Function to reverse a string.
    
    Args:
        s (str): The input string to be reversed
        
    Returns:
        str: The reversed string
    """
    return s[::-1]


def test_reverse_string():
    """
    Test function for the reverse_string function.
    Tests various cases to ensure the function works correctly.
    """
    # Test case 1: Regular string
    assert reverse_string("hello") == "olleh"
    
    # Test case 2: Empty string
    assert reverse_string("") == ""
    
    # Test case 3: Single character
    assert reverse_string("a") == "a"
    
    # Test case 4: String with spaces
    assert reverse_string("hello world") == "dlrow olleh"
    
    # Test case 5: Palindrome
    assert reverse_string("racecar") == "racecar"
    
    # Test case 6: String with numbers
    assert reverse_string("abc123") == "321cba"
    
    # Test case 7: String with special characters
    assert reverse_string("!@#$%") == "%$#@!"
    
    # Test case 8: String with mixed case
    assert reverse_string("AbC") == "CbA"
    
    print("All tests passed!")


# Run the tests
if __name__ == "__main__":
    test_reverse_string()