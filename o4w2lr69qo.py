from selenium import webdriver
from selenium.webdriver.common.by import By
import time

# Initialize the Chrome driver
driver = webdriver.Chrome()

try:
    # Open Google
    driver.get("https://www.google.com")
    
    # Wait for the page to load
    time.sleep(3)
    
    print("Google page opened successfully!")
    
    # You can add more interactions here if needed
    # For example, finding the search box:
    # search_box = driver.find_element(By.NAME, "q")
    
finally:
    # Close the browser
    driver.quit()
