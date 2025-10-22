import random
import string
from selenium import webdriver
from selenium.webdriver.chrome.options import Options

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}.py"

def create_selenium_test():
    """Create the Selenium test code"""
    test_code = '''from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait a bit to see the page
    time.sleep(3)
    
    print("Successfully opened Google!")
    
finally:
    # Close the browser
    driver.quit()
'''
    return test_code

def main():
    # Generate random filename
    filename = generate_random_filename()
    
    # Get the test code
    test_code = create_selenium_test()
    
    # Write the test code to the randomly named file
    with open(filename, 'w') as f:
        f.write(test_code)
    
    print(f"Selenium test saved to {filename}")

if __name__ == "__main__":
    main()