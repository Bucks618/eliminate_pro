#!/usr/bin/env python3
"""Extract Eliminate Pro Wiki data from Fandom"""
import requests
import re
from bs4 import BeautifulSoup
import json

HEADERS = {
    "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36",
    "Accept": "text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,*/*;q=0.8",
    "Accept-Language": "en-US,en;q=0.5",
    "Accept-Encoding": "gzip, deflate, br",
    "DNT": "1",
    "Connection": "keep-alive",
    "Upgrade-Insecure-Requests": "1",
    "Sec-Fetch-Dest": "document",
    "Sec-Fetch-Mode": "navigate",
    "Sec-Fetch-Site": "none",
    "Cache-Control": "max-age=0"
}

def fetch_page(url):
    """Fetch a page from the wiki"""
    resp = requests.get(url, headers=HEADERS, timeout=10)
    print(f"Status code for {url}: {resp.status_code}")
    if resp.status_code == 200:
        return resp.text
    return None

def extract_text_from_html(html):
    """Extract text content from HTML"""
    soup = BeautifulSoup(html, 'html.parser')
    # Remove script and style elements
    for script in soup(["script", "style"]):
        script.decompose()
    return soup.get_text()

def find_main_content(soup):
    """Find the main content div"""
    # Try different possible class names
    selectors = [
        'div.mw-parser-output',
        'div.main-content',
        'div.main-wrapper',
        'div.page__main-container',
        'div.main-container',
        'div.fandom-community__content',
        'div[class*="content"]',
        'div[class*="main"]'
    ]
    
    for selector in selectors:
        content = soup.select_one(selector)
        if content:
            return content
    
    return None

# Wiki pages to scrape
wiki_pages = [
    "https://eliminatepro.fandom.com/wiki/Armors",
    "https://eliminatepro.fandom.com/wiki/Arsenal_Megacorp",
    "https://eliminatepro.fandom.com/wiki/Maps",
    "https://eliminatepro.fandom.com/wiki/Co-op",
    "https://eliminatepro.fandom.com/wiki/Eliminate_Amplifier"
]

print("="*60)
print("ELIMINATE PRO WIKI EXTRACTION")
print("="*60)

import os
script_dir = os.path.dirname(os.path.abspath(__file__))
output_dir = os.path.join(script_dir, "wiki_data")
os.makedirs(output_dir, exist_ok=True)

for page_url in wiki_pages:
    print(f"\nFetching: {page_url}")
    html = fetch_page(page_url)
    
    if html:
        text = extract_text_from_html(html)
        print(f"Page length: {len(text)} characters")
        
        # Extract key information
        # Look for tables, lists, and structured data
        soup = BeautifulSoup(html, 'html.parser')
        
        # Extract tables
        tables = soup.find_all('table')
        print(f"Found {len(tables)} tables")
        
        # Extract main content using the helper function
        main_content = find_main_content(soup)
        print(f"Found main content: {main_content is not None}")
        if main_content:
            content_text = main_content.get_text()
            print(f"Main content length: {len(content_text)} characters")
            
            # Save content for analysis
            filename = page_url.split('/')[-1]
            output_path = os.path.join(output_dir, f"wiki_{filename}.txt")
            print(f"Attempting to save to: {output_path}")
            with open(output_path, "w", encoding="utf-8") as f:
                f.write(content_text)
            print(f"Saved to {output_path}")
            print(f"File exists: {os.path.exists(output_path)}")
            print(f"File size: {os.path.getsize(output_path)} bytes")
    else:
        print("Failed to fetch page")

print("\n" + "="*60)
print("Wiki extraction complete")
print("="*60)