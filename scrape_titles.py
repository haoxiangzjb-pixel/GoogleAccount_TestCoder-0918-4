#!/usr/bin/env python3
"""
A Python script to scrape page titles from URLs using BeautifulSoup.
This script can take a list of URLs and extract their titles.
"""

import requests
from bs4 import BeautifulSoup
import random
import string

def scrape_page_title(url):
    """
    Scrape the title from a given URL.
    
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
        
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            return title_tag.get_text().strip()
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching URL: {e}"
    except Exception as e:
        return f"Error parsing page: {e}"

def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs.
    
    Args:
        urls (list): List of URLs to scrape
        
    Returns:
        dict: Dictionary mapping URLs to their titles
    """
    results = {}
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        results[url] = title
    return results

def generate_random_filename(extension=".py"):
    """
    Generate a random filename.
    
    Args:
        extension (str): The file extension to use
        
    Returns:
        str: A random filename
    """
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

if __name__ == "__main__":
    # Example usage
    sample_urls = [
        "https://httpbin.org/html",  # A test page
        "https://example.com",
        "https://httpbin.org/json"   # This might not have a traditional title
    ]
    
    print("Scraping page titles...")
    results = scrape_multiple_pages(sample_urls)
    
    for url, title in results.items():
        print(f"URL: {url}")
        print(f"Title: {title}")
        print("-" * 50)
    
    # Generate a random filename
    random_filename = generate_random_filename(".py")
    print(f"Random filename generated: {random_filename}")