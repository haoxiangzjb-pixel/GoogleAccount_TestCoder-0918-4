#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a given URL using BeautifulSoup.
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
        str: The title of the page or an error message
    """
    try:
        # Add headers to mimic a real browser request
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        
        # Make the request to the URL
        response = requests.get(url, headers=headers)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Parse the HTML content
        soup = BeautifulSoup(response.content, 'html.parser')
        
        # Find the title tag
        title_tag = soup.find('title')
        
        if title_tag:
            # Extract and return the text content of the title tag
            title = title_tag.get_text().strip()
            return title
        else:
            return "No title found"
            
    except requests.exceptions.RequestException as e:
        return f"Error fetching the URL: {str(e)}"
    except Exception as e:
        return f"An error occurred: {str(e)}"

def save_titles_to_file(titles, filename):
    """
    Save a list of titles to a text file
    
    Args:
        titles (list): List of titles to save
        filename (str): Name of the file to save to
    """
    with open(filename, 'w', encoding='utf-8') as file:
        for title in titles:
            file.write(title + '\n')

def generate_random_filename(extension=".txt"):
    """
    Generate a random filename with the given extension
    
    Args:
        extension (str): File extension to use
        
    Returns:
        str: Randomly generated filename
    """
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

if __name__ == "__main__":
    # Example URLs to scrape
    urls = [
        "https://httpbin.org/html",  # Test page
        "https://example.com",
        "https://httpbin.org/robots.txt"  # This won't have a title
    ]
    
    print("Scraping page titles...")
    titles = []
    
    for url in urls:
        print(f"Scraping: {url}")
        title = scrape_page_title(url)
        print(f"Title: {title}")
        titles.append(f"{url}: {title}")
    
    # Generate a random filename and save the results
    output_filename = generate_random_filename(".txt")
    save_titles_to_file(titles, output_filename)
    print(f"\nResults saved to: {output_filename}")
    
    # Also demonstrate scraping a single page if user provides a URL
    print("\n" + "="*50)
    print("To scrape a specific URL, call scrape_page_title('your_url_here')")