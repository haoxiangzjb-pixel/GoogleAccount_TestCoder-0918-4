# Selenium test to open Google
# NOTE: This test requires Chrome to be installed in the system.
# In an environment without Chrome, this test will raise an exception.
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service
from webdriver_manager.chrome import ChromeDriverManager
import time

# Initialize the Chrome driver (requires Chrome and ChromeDriver to be installed)
try:
    # Set up Chrome options
    options = Options()
    options.add_argument('--headless')  # Run in headless mode to avoid display issues
    options.add_argument('--no-sandbox')
    options.add_argument('--disable-dev-shm-usage')
    
    # Automatically download and set up the Chrome driver
    service = Service(ChromeDriverManager().install())
    
    # Initialize the Chrome driver
    driver = webdriver.Chrome(service=service, options=options)
    
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    print("Successfully opened Google")
    
    # You can add more interactions here as needed
    
except Exception as e:
    print(f"An error occurred: {e}")
    print("This test requires Chrome to be installed in the system")
    
finally:
    try:
        driver.quit()
    except:
        pass  # Driver might not have been initialized
