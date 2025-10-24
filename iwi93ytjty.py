#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from URLs provided by the user.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL
    
    Args:
        url (str): The URL to scrape
        
    Returns:
        str: The page title or an error message
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()
        
        soup = BeautifulSoup(response.content, 'html.parser')
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
    except requests.RequestException as e:
        return f"Error fetching URL: {str(e)}"
    except Exception as e:
        return f"Error parsing page: {str(e)}"

def generate_random_filename():
    """
    Generate a random Python filename
    
    Returns:
        str: A random filename with .py extension
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def main():
    """
    Main function to run the scraper
    """
    print("Page Title Scraper")
    print("-" * 20)
    
    # Example URLs to demonstrate the functionality
    urls = [
        "https://httpbin.org/html",
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This will likely not have a title
    ]
    
    print("Scraping titles from example URLs:")
    for url in urls:
        title = scrape_page_title(url)
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 40)
    
    # Allow user to input their own URLs
    print("\nEnter URLs to scrape (press Enter with empty input to finish):")
    while True:
        user_url = input("URL: ").strip()
        if not user_url:
            break
        
        title = scrape_page_title(user_url)
        print(f"Title: {title}\n")

if __name__ == "__main__":
    main()