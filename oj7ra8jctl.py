import time
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.firefox.service import Service as FirefoxService
from webdriver_manager.chrome import ChromeDriverManager
from webdriver_manager.firefox import GeckoDriverManager
from selenium.webdriver.chrome.service import Service

# Try to initialize Chrome first, then fall back to Firefox
driver = None
browser_used = ""

try:
    # Set up Chrome options (headless for running without GUI)
    chrome_options = Options()
    chrome_options.add_argument('--headless')  # Remove this if you want to see the browser
    chrome_options.add_argument('--no-sandbox')
    chrome_options.add_argument('--disable-dev-shm-usage')
    chrome_options.add_argument('--disable-gpu')
    chrome_options.add_argument('--remote-debugging-port=9222')
    
    # Initialize the driver with ChromeDriverManager
    service = Service(ChromeDriverManager().install())
    driver = webdriver.Chrome(service=service, options=chrome_options)
    browser_used = "Chrome"
    print("Using Chrome browser")
except Exception as e:
    print(f"Chrome initialization failed: {e}")
    try:
        # Import FirefoxOptions here since it might not be available
        from selenium.webdriver.firefox.options import Options as FirefoxOptions
        
        # Set up Firefox options (headless for running without GUI)
        firefox_options = FirefoxOptions()
        firefox_options.add_argument('--headless')  # Remove this if you want to see the browser
        
        # Initialize the driver with GeckoDriverManager
        firefox_service = FirefoxService(GeckoDriverManager().install())
        driver = webdriver.Firefox(service=firefox_service, options=firefox_options)
        browser_used = "Firefox"
        print("Using Firefox browser")
    except Exception as e:
        print(f"Firefox initialization failed: {e}")
        raise Exception("Neither Chrome nor Firefox could be initialized")

if driver is None:
    raise Exception("No browser could be initialized")

try:
    # Open Google
    driver.get('https://www.google.com')
    
    # Wait for the page to load
    time.sleep(3)
    
    # Print the title of the page to verify it loaded
    print(f'Page title: {driver.title}')
    
    print(f'Successfully opened Google using {browser_used}!')
    
finally:
    # Close the browser
    driver.quit()
