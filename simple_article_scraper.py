#!/usr/bin/env python3
"""
Simple Article Scraper - Extracts article text from URLs using only built-in Python libraries
"""

import urllib.request
import urllib.parse
import html.parser
import re
import os
import time
from urllib.parse import urlparse

class SimpleHTMLParser(html.parser.HTMLParser):
    """Simple HTML parser to extract text content"""
    
    def __init__(self):
        super().__init__()
        self.text_content = []
        self.current_tag = None
        self.in_title = False
        self.in_content = False
        self.title = ""
        self.content = []
        
    def handle_starttag(self, tag, attrs):
        self.current_tag = tag
        
        # Check if we're entering a title
        if tag == 'title':
            self.in_title = True
        elif tag in ['h1', 'h2', 'h3']:
            # Look for article titles
            for attr, value in attrs:
                if attr == 'class' and any(keyword in value.lower() for keyword in ['title', 'post', 'entry', 'article']):
                    self.in_content = True
                    break
        elif tag in ['p', 'div', 'article', 'section']:
            # Look for content areas
            for attr, value in attrs:
                if attr == 'class' and any(keyword in value.lower() for keyword in ['content', 'post', 'entry', 'article', 'body']):
                    self.in_content = True
                    break
    
    def handle_endtag(self, tag):
        if tag == 'title':
            self.in_title = False
        elif tag in ['p', 'div', 'article', 'section']:
            self.in_content = False
        self.current_tag = None
    
    def handle_data(self, data):
        data = data.strip()
        if not data:
            return
            
        if self.in_title:
            self.title += data
        elif self.in_content and self.current_tag in ['p', 'div', 'article', 'section']:
            if len(data) > 20:  # Only meaningful content
                self.content.append(data)

class SimpleArticleScraper:
    def __init__(self, delay_between_requests: float = 1.0):
        """
        Initialize the SimpleArticleScraper
        
        Args:
            delay_between_requests: Delay between requests to be respectful to servers
        """
        self.delay = delay_between_requests
        self.opener = urllib.request.build_opener()
        self.opener.addheaders = [
            ('User-Agent', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36')
        ]
    
    def extract_article_content(self, url: str):
        """
        Extract article title and text content from a URL
        
        Args:
            url: The URL to scrape
            
        Returns:
            Tuple of (title, content) or None if extraction fails
        """
        try:
            print(f"Scraping: {url}")
            
            # Add delay to be respectful
            time.sleep(self.delay)
            
            # Fetch the webpage
            response = self.opener.open(url, timeout=30)
            html_content = response.read().decode('utf-8', errors='ignore')
            
            # Parse HTML
            parser = SimpleHTMLParser()
            parser.feed(html_content)
            
            # Extract title and content
            title = parser.title.strip()
            content = '\n\n'.join(parser.content)
            
            if title and content:
                return title, content
            else:
                print(f"Could not extract title or content from {url}")
                return None
                
        except Exception as e:
            print(f"Error scraping {url}: {str(e)}")
            return None
    
    def generate_filename(self, url: str) -> str:
        """Generate a filename from URL"""
        parsed = urlparse(url)
        path = parsed.path.strip('/')
        
        if path:
            # Clean the path to create a valid filename
            filename = re.sub(r'[^\w\-_.]', '_', path)
            if filename.endswith('_'):
                filename = filename[:-1]
        else:
            # Fallback to domain-based filename
            filename = parsed.netloc.replace('.', '_')
        
        return f"{filename}.txt"
    
    def save_article(self, title: str, content: str, filename: str, output_dir: str = "extracted_articles"):
        """Save the extracted article to a text file"""
        os.makedirs(output_dir, exist_ok=True)
        
        filepath = os.path.join(output_dir, filename)
        
        with open(filepath, 'w', encoding='utf-8') as f:
            f.write(f"Title: {title}\n")
            f.write("=" * 50 + "\n\n")
            f.write(content)
        
        print(f"Saved article to: {filepath}")
    
    def process_single_url(self, url: str, output_dir: str = "extracted_articles"):
        """Process a single URL"""
        result = self.extract_article_content(url)
        
        if result:
            title, content = result
            filename = self.generate_filename(url)
            self.save_article(title, content, filename, output_dir)
            return True
        else:
            return False

def main():
    """Main function to run the scraper"""
    scraper = SimpleArticleScraper(delay_between_requests=1.0)
    
    # Example URL from the user's request
    example_url = "https://insights.blackcoffer.com/ai-and-ml-based-youtube-analytics-and-content-creation-tool-for-optimizing-subscriber-engagement-and-content-strategy/"
    
    print("Starting article extraction...")
    success = scraper.process_single_url(example_url)
    
    if success:
        print("Successfully processed example URL")
        print("Check the 'extracted_articles' directory for the extracted content")
    else:
        print("Failed to process example URL")

if __name__ == "__main__":
    main()