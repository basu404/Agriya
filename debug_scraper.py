#!/usr/bin/env python3
"""
Debug scraper to examine HTML structure
"""

import urllib.request
import re

def fetch_and_examine_html(url):
    """Fetch HTML and examine its structure"""
    try:
        opener = urllib.request.build_opener()
        opener.addheaders = [
            ('User-Agent', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36')
        ]
        
        print(f"Fetching: {url}")
        response = opener.open(url, timeout=30)
        html_content = response.read().decode('utf-8', errors='ignore')
        
        print(f"HTML length: {len(html_content)} characters")
        
        # Look for title tags
        title_match = re.search(r'<title[^>]*>(.*?)</title>', html_content, re.IGNORECASE | re.DOTALL)
        if title_match:
            print(f"Title found: {title_match.group(1).strip()}")
        
        # Look for h1 tags
        h1_matches = re.findall(r'<h1[^>]*>(.*?)</h1>', html_content, re.IGNORECASE | re.DOTALL)
        print(f"Found {len(h1_matches)} h1 tags:")
        for i, h1 in enumerate(h1_matches[:5]):  # Show first 5
            print(f"  {i+1}. {h1.strip()}")
        
        # Look for article content areas
        content_patterns = [
            r'<article[^>]*>(.*?)</article>',
            r'<div[^>]*class="[^"]*content[^"]*"[^>]*>(.*?)</div>',
            r'<div[^>]*class="[^"]*post[^"]*"[^>]*>(.*?)</div>',
            r'<div[^>]*class="[^"]*entry[^"]*"[^>]*>(.*?)</div>'
        ]
        
        for pattern in content_patterns:
            matches = re.findall(pattern, html_content, re.IGNORECASE | re.DOTALL)
            if matches:
                print(f"Found content with pattern {pattern}: {len(matches)} matches")
                for i, match in enumerate(matches[:2]):  # Show first 2
                    clean_text = re.sub(r'<[^>]+>', '', match).strip()
                    if len(clean_text) > 50:
                        print(f"  Content {i+1}: {clean_text[:200]}...")
        
        # Look for paragraphs with substantial content
        p_matches = re.findall(r'<p[^>]*>(.*?)</p>', html_content, re.IGNORECASE | re.DOTALL)
        substantial_paragraphs = [p for p in p_matches if len(re.sub(r'<[^>]+>', '', p).strip()) > 100]
        print(f"Found {len(substantial_paragraphs)} substantial paragraphs")
        
        # Show first few substantial paragraphs
        for i, p in enumerate(substantial_paragraphs[:3]):
            clean_text = re.sub(r'<[^>]+>', '', p).strip()
            print(f"  Paragraph {i+1}: {clean_text[:300]}...")
        
        return html_content
        
    except Exception as e:
        print(f"Error: {str(e)}")
        return None

if __name__ == "__main__":
    url = "https://insights.blackcoffer.com/ai-and-ml-based-youtube-analytics-and-content-creation-tool-for-optimizing-subscriber-engagement-and-content-strategy/"
    fetch_and_examine_html(url)