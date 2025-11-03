from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.service import Service
from selenium.webdriver.firefox.options import Options
from geckodriver_autoinstaller import install
import time
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def run_selenium_test():
    # Initialize the Firefox driver with geckodriver
    install()  # Install geckodriver if not present
    firefox_options = Options()
    firefox_options.add_argument("--headless")  # Run in headless mode
    service = Service()  # Use default service
    driver = webdriver.Firefox(service=service, options=firefox_options)
    
    try:
        # Open Google
        driver.get("https://www.google.com")
        
        # Wait for the page to load
        time.sleep(2)
        
        # Verify we're on the Google page
        assert "Google" in driver.title
        
        print("Successfully opened Google!")
        
        # Save this test to a randomly named .py file
        random_filename = generate_random_filename()
        
        # The content of this test
        test_content = '''from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.firefox.service import Service
from selenium.webdriver.firefox.options import Options
from geckodriver_autoinstaller import install
import time

def run_test():
    install()
    firefox_options = Options()
    firefox_options.add_argument("--headless")
    service = Service()
    driver = webdriver.Firefox(service=service, options=firefox_options)
    
    try:
        driver.get("https://www.google.com")
        time.sleep(2)
        assert "Google" in driver.title
        print("Successfully opened Google!")
        print(f"Test saved to: {random_filename}")
        
    finally:
        driver.quit()

if __name__ == "__main__":
    run_test()
'''
        
        # Write the test content to the randomly named file
        with open(random_filename, 'w') as f:
            f.write(test_content)
        
        print(f"Test saved to: {random_filename}")
        
    finally:
        # Close the browser
        driver.quit()

if __name__ == "__main__":
    run_selenium_test()