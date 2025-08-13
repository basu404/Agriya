#!/usr/bin/env python3
"""
Improved Article Scraper - Extracts article text from URLs with better content targeting
"""

import urllib.request
import re
import os
import time
from urllib.parse import urlparse

class ImprovedArticleScraper:
    def __init__(self, delay_between_requests: float = 1.0):
        """
        Initialize the ImprovedArticleScraper
        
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
            
            # Extract title
            title = self._extract_title(html_content)
            
            # Extract main content
            content = self._extract_main_content(html_content)
            
            if title and content:
                return title, content
            else:
                print(f"Could not extract title or content from {url}")
                return None
                
        except Exception as e:
            print(f"Error scraping {url}: {str(e)}")
            return None
    
    def _extract_title(self, html_content: str) -> str:
        """Extract the article title"""
        # Look for the main h1 title (usually the article title)
        h1_matches = re.findall(r'<h1[^>]*>(.*?)</h1>', html_content, re.IGNORECASE | re.DOTALL)
        
        if h1_matches:
            # Get the first h1 that's not navigation-related
            for h1 in h1_matches:
                clean_title = re.sub(r'<[^>]+>', '', h1).strip()
                if len(clean_title) > 20 and not self._is_navigation_title(clean_title):
                    return clean_title
        
        # Fallback to page title
        title_match = re.search(r'<title[^>]*>(.*?)</title>', html_content, re.IGNORECASE | re.DOTALL)
        if title_match:
            title = title_match.group(1).strip()
            # Clean up the title (remove site name if present)
            if '|' in title:
                title = title.split('|')[0].strip()
            return title
        
        return ""
    
    def _extract_main_content(self, html_content: str) -> str:
        """Extract the main article content"""
        
        # Try to find the main article content
        content = self._extract_from_article_tag(html_content)
        if content:
            return content
        
        # Try to find content in specific div classes
        content = self._extract_from_content_divs(html_content)
        if content:
            return content
        
        # Fallback: extract meaningful paragraphs
        content = self._extract_meaningful_paragraphs(html_content)
        if content:
            return content
        
        return ""
    
    def _extract_from_article_tag(self, html_content: str) -> str:
        """Extract content from article tags"""
        article_match = re.search(r'<article[^>]*>(.*?)</article>', html_content, re.IGNORECASE | re.DOTALL)
        if article_match:
            article_content = article_match.group(1)
            # Clean and extract text
            clean_text = self._clean_html_content(article_content)
            if len(clean_text) > 200:
                return clean_text
        return ""
    
    def _extract_from_content_divs(self, html_content: str) -> str:
        """Extract content from content-related div classes"""
        # Look for divs with content-related classes
        content_patterns = [
            r'<div[^>]*class="[^"]*post-content[^"]*"[^>]*>(.*?)</div>',
            r'<div[^>]*class="[^"]*entry-content[^"]*"[^>]*>(.*?)</div>',
            r'<div[^>]*class="[^"]*article-content[^"]*"[^>]*>(.*?)</div>',
            r'<div[^>]*class="[^"]*content-area[^"]*"[^>]*>(.*?)</div>'
        ]
        
        for pattern in content_patterns:
            matches = re.findall(pattern, html_content, re.IGNORECASE | re.DOTALL)
            if matches:
                # Use the largest content block
                largest_content = max(matches, key=len)
                clean_text = self._clean_html_content(largest_content)
                if len(clean_text) > 200:
                    return clean_text
        
        return ""
    
    def _extract_meaningful_paragraphs(self, html_content: str) -> str:
        """Extract meaningful paragraphs as fallback"""
        # Find all paragraphs
        p_matches = re.findall(r'<p[^>]*>(.*?)</p>', html_content, re.IGNORECASE | re.DOTALL)
        
        if not p_matches:
            return ""
        
        # Filter meaningful paragraphs
        meaningful_paragraphs = []
        for p in p_matches:
            clean_text = re.sub(r'<[^>]+>', '', p).strip()
            if len(clean_text) > 50 and not self._is_navigation_text(clean_text):
                meaningful_paragraphs.append(clean_text)
        
        if meaningful_paragraphs:
            return '\n\n'.join(meaningful_paragraphs)
        
        return ""
    
    def _clean_html_content(self, html_content: str) -> str:
        """Clean HTML content and extract readable text"""
        # Remove HTML tags
        clean_text = re.sub(r'<[^>]+>', '', html_content)
        
        # Remove extra whitespace
        clean_text = re.sub(r'\s+', ' ', clean_text)
        
        # Remove common unwanted text patterns
        unwanted_patterns = [
            r'Sign in.*?password',
            r'Welcome!.*?account',
            r'your username.*?password',
            r'AI Receptionist.*?AI Coach',
            r'Rising IT cities.*?2040',
            r'Our Success Stories',
            r'Banking Securities.*?Lifestyle',
            r'\.tdm_block.*?clear:bot',
            r'Home.*?Success Stories'
        ]
        
        for pattern in unwanted_patterns:
            clean_text = re.sub(pattern, '', clean_text, flags=re.IGNORECASE | re.DOTALL)
        
        # Clean up extra whitespace again
        clean_text = re.sub(r'\s+', ' ', clean_text).strip()
        
        return clean_text
    
    def _is_navigation_title(self, title: str) -> bool:
        """Check if title looks like navigation"""
        nav_keywords = ['client background', 'the problem', 'our solution', 'solution architecture']
        title_lower = title.lower()
        return any(keyword in title_lower for keyword in nav_keywords)
    
    def _is_navigation_text(self, text: str) -> bool:
        """Check if text looks like navigation content"""
        nav_keywords = [
            'sign in', 'welcome', 'username', 'password', 'account',
            'home', 'success stories', 'banking', 'securities', 'insurance',
            'energy', 'entertainment', 'healthcare', 'infrastructure'
        ]
        
        text_lower = text.lower()
        return any(keyword in text_lower for keyword in nav_keywords)
    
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
    scraper = ImprovedArticleScraper(delay_between_requests=1.0)
    
    # Example URL from the user's request
    example_url = "https://insights.blackcoffer.com/ai-and-ml-based-youtube-analytics-and-content-creation-tool-for-optimizing-subscriber-engagement-and-content-strategy/"
    
    print("Starting improved article extraction...")
    success = scraper.process_single_url(example_url)
    
    if success:
        print("Successfully processed example URL")
        print("Check the 'extracted_articles' directory for the extracted content")
    else:
        print("Failed to process example URL")

if __name__ == "__main__":
    main()