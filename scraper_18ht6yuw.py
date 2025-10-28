#!/usr/bin/env python3
"""
Web Scraper for Page Titles
This script scrapes page titles from a list of URLs and saves them to a file.
"""

import requests
from bs4 import BeautifulSoup
import csv
import time
from urllib.parse import urljoin, urlparse
import random


def scrape_page_title(url):
    """
    Scrape the title from a single webpage
    """
    try:
        headers = {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        }
        response = requests.get(url, headers=headers, timeout=10)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        soup = BeautifulSoup(response.text, 'html.parser')
        
        # Try to find the title tag
        title_tag = soup.find('title')
        if title_tag:
            title = title_tag.get_text().strip()
        else:
            title = "No title found"
        
        return title
    except requests.RequestException as e:
        print(f"Error fetching {url}: {e}")
        return f"Error: {e}"
    except Exception as e:
        print(f"Error parsing {url}: {e}")
        return f"Error: {e}"


def scrape_multiple_pages(urls):
    """
    Scrape titles from multiple URLs
    """
    results = []
    for i, url in enumerate(urls):
        print(f"Scraping {i+1}/{len(urls)}: {url}")
        title = scrape_page_title(url)
        results.append({'url': url, 'title': title})
        
        # Be respectful and don't overload the server
        time.sleep(random.uniform(0.5, 1.5))
    
    return results


def save_results_to_csv(results, filename='scraped_titles.csv'):
    """
    Save scraped results to a CSV file
    """
    with open(filename, 'w', newline='', encoding='utf-8') as csvfile:
        fieldnames = ['url', 'title']
        writer = csv.DictWriter(csvfile, fieldnames=fieldnames)
        
        writer.writeheader()
        for result in results:
            writer.writerow(result)
    
    print(f"Results saved to {filename}")


def main():
    # Example URLs - replace with the URLs you want to scrape
    urls = [
        'https://httpbin.org/html',  # Test page
        'https://example.com',
        'https://www.python.org',
        'https://realpython.com'
    ]
    
    print("Starting to scrape page titles...")
    results = scrape_multiple_pages(urls)
    
    # Print results
    print("\nScraped Results:")
    print("-" * 50)
    for result in results:
        print(f"URL: {result['url']}")
        print(f"Title: {result['title']}")
        print("-" * 50)
    
    # Save results to CSV
    save_results_to_csv(results)
    
    print("\nScraping completed!")


if __name__ == "__main__":
    main()