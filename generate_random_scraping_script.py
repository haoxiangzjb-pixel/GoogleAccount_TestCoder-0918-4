#!/usr/bin/env python3
"""
Script to generate a randomly named Python script for web scraping
"""

import random
import string
import os

def generate_random_filename(extension=".py"):
    """
    Generates a random filename with the given extension
    
    Args:
        extension (str): The file extension to use (default: ".py")
    
    Returns:
        str: A random filename
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def create_scraping_script(filename):
    """
    Creates a BeautifulSoup web scraping script with the given filename
    
    Args:
        filename (str): The name of the file to create
    """
    script_content = '''#!/usr/bin/env python3
"""
Web Scraper for Extracting Page Titles
This script uses BeautifulSoup to scrape page titles from a given URL.
"""

import requests
from bs4 import BeautifulSoup

def scrape_page_title(url):
    """
    Scrapes the title from a given URL
    
    Args:
        url (str): The URL to scrape
    
    Returns:
        str: The title of the page or an error message
    """
    try:
        # Add headers to avoid being blocked by some websites
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Send GET request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Get the text content of the title tag
            title = title_tag.get_text().strip()
            return title
        else:
            return "No title found"
            
    except requests.RequestException as e:
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"An error occurred: {str(e)}"

def main():
    """
    Main function to demonstrate the scraping functionality
    """
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test URL that returns HTML with a title
        "https://example.com"
    ]
    
    print("Web Page Title Scraper")
    print("=" * 30)
    
    for url in urls:
        title = scrape_page_title(url)
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 30)

if __name__ == "__main__":
    main()
'''
    
    with open(filename, 'w', encoding='utf-8') as file:
        file.write(script_content)
    
    print(f"Created scraping script: {filename}")

def main():
    """
    Main function to generate the random filename and create the script
    """
    random_filename = generate_random_filename(".py")
    create_scraping_script(random_filename)
    print(f"Successfully created randomly named scraping script: {random_filename}")

if __name__ == "__main__":
    main()