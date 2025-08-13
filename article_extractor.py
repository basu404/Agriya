#!/usr/bin/env python3
"""
Article Text Extractor

This script reads URLs from an Excel file, extracts article titles and content,
and saves them as text files with URL_ID as filename.

Requirements:
- pandas
- requests
- beautifulsoup4
- newspaper3k
- readability-lxml
- openpyxl
"""

import pandas as pd
import requests
from bs4 import BeautifulSoup
import os
import re
import time
from urllib.parse import urlparse
import logging
from newspaper import Article
from readability import Document

# Set up logging
logging.basicConfig(level=logging.INFO, format='%(asctime)s - %(levelname)s - %(message)s')
logger = logging.getLogger(__name__)

class ArticleExtractor:
    def __init__(self, input_file='input.xlsx', output_dir='extracted_articles'):
        self.input_file = input_file
        self.output_dir = output_dir
        self.session = requests.Session()
        self.session.headers.update({
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'
        })
        
        # Create output directory if it doesn't exist
        os.makedirs(self.output_dir, exist_ok=True)
    
    def read_urls_from_excel(self):
        """Read URLs and URL_IDs from Excel file"""
        try:
            df = pd.read_excel(self.input_file)
            logger.info(f"Excel file columns: {df.columns.tolist()}")
            
            # Try to identify URL and URL_ID columns
            url_col = None
            url_id_col = None
            
            for col in df.columns:
                col_lower = col.lower()
                if 'url' in col_lower and 'id' not in col_lower:
                    url_col = col
                elif 'url_id' in col_lower or ('url' in col_lower and 'id' in col_lower):
                    url_id_col = col
            
            if url_col is None:
                # If no clear URL column, look for columns containing URLs
                for col in df.columns:
                    if df[col].astype(str).str.contains('http', na=False).any():
                        url_col = col
                        break
            
            if url_id_col is None:
                # If no URL_ID column found, use index or first column
                if 'id' in df.columns[0].lower():
                    url_id_col = df.columns[0]
                else:
                    logger.warning("No URL_ID column found, using row index as ID")
                    df['URL_ID'] = df.index + 1
                    url_id_col = 'URL_ID'
            
            if url_col is None:
                raise ValueError("No URL column found in Excel file")
            
            logger.info(f"Using URL column: {url_col}, URL_ID column: {url_id_col}")
            return df[[url_id_col, url_col]].rename(columns={url_id_col: 'URL_ID', url_col: 'URL'})
            
        except Exception as e:
            logger.error(f"Error reading Excel file: {e}")
            raise
    
    def clean_text(self, text):
        """Clean extracted text"""
        if not text:
            return ""
        
        # Remove extra whitespace and newlines
        text = re.sub(r'\s+', ' ', text)
        text = re.sub(r'\n+', '\n', text)
        
        # Remove common website elements
        patterns_to_remove = [
            r'Skip to (?:main )?content',
            r'Cookie (?:policy|notice|settings)',
            r'Privacy (?:policy|notice)',
            r'Terms (?:of service|and conditions)',
            r'Subscribe to (?:our )?newsletter',
            r'Follow us on',
            r'Share this (?:article|post)',
            r'Related (?:articles|posts)',
            r'You may also like',
            r'Advertisement',
            r'Sponsored content',
            r'Sign up for',
            r'Log in',
            r'Register',
            r'Menu',
            r'Search',
            r'Home\s*>',  # Breadcrumb navigation
        ]
        
        for pattern in patterns_to_remove:
            text = re.sub(pattern, '', text, flags=re.IGNORECASE)
        
        return text.strip()
    
    def extract_with_newspaper(self, url):
        """Extract article using newspaper3k library"""
        try:
            article = Article(url)
            article.download()
            article.parse()
            
            title = article.title
            content = article.text
            
            if title and content and len(content) > 100:
                return title, self.clean_text(content)
        except Exception as e:
            logger.debug(f"Newspaper extraction failed for {url}: {e}")
        
        return None, None
    
    def extract_with_readability(self, url):
        """Extract article using readability-lxml"""
        try:
            response = self.session.get(url, timeout=30)
            response.raise_for_status()
            
            doc = Document(response.content)
            title = doc.title()
            content = doc.summary()
            
            if content:
                # Parse HTML content
                soup = BeautifulSoup(content, 'html.parser')
                
                # Remove unwanted elements
                for element in soup.find_all(['script', 'style', 'nav', 'header', 'footer', 'aside', 'form', 'button']):
                    element.decompose()
                
                # Extract text
                text_content = soup.get_text(separator=' ', strip=True)
                text_content = self.clean_text(text_content)
                
                if title and text_content and len(text_content) > 100:
                    return title, text_content
                    
        except Exception as e:
            logger.debug(f"Readability extraction failed for {url}: {e}")
        
        return None, None
    
    def extract_with_beautifulsoup(self, url):
        """Extract article using BeautifulSoup with content heuristics"""
        try:
            response = self.session.get(url, timeout=30)
            response.raise_for_status()
            
            soup = BeautifulSoup(response.content, 'html.parser')
            
            # Extract title
            title = None
            title_selectors = [
                'h1.entry-title',
                'h1.post-title',
                'h1.article-title',
                'h1[class*="title"]',
                '.entry-header h1',
                '.post-header h1',
                'article h1',
                'h1'
            ]
            
            for selector in title_selectors:
                title_elem = soup.select_one(selector)
                if title_elem:
                    title = title_elem.get_text(strip=True)
                    if title and len(title) > 5:
                        break
            
            if not title:
                title_elem = soup.find('title')
                if title_elem:
                    title = title_elem.get_text(strip=True)
            
            # Remove unwanted elements
            for element in soup.find_all(['script', 'style', 'nav', 'header', 'footer', 'aside', 'form', 'button', 'iframe']):
                element.decompose()
            
            # Find main content
            content = None
            content_selectors = [
                'article',
                '.entry-content',
                '.post-content',
                '.article-content',
                '.content',
                'main',
                '[role="main"]',
                '.single-post-content',
                '.post-body'
            ]
            
            for selector in content_selectors:
                content_elem = soup.select_one(selector)
                if content_elem:
                    # Remove navigation, sidebar, and other non-content elements
                    for unwanted in content_elem.find_all(['nav', 'aside', '.sidebar', '.navigation', '.breadcrumb', '.social-share', '.related-posts']):
                        unwanted.decompose()
                    
                    content = content_elem.get_text(separator=' ', strip=True)
                    content = self.clean_text(content)
                    
                    if content and len(content) > 200:
                        break
            
            # Fallback: use body content
            if not content or len(content) < 200:
                body = soup.find('body')
                if body:
                    content = body.get_text(separator=' ', strip=True)
                    content = self.clean_text(content)
            
            if title and content and len(content) > 100:
                return title, content
                
        except Exception as e:
            logger.debug(f"BeautifulSoup extraction failed for {url}: {e}")
        
        return None, None
    
    def extract_article_content(self, url):
        """Extract article content using multiple methods"""
        logger.info(f"Extracting content from: {url}")
        
        # Try different extraction methods in order of preference
        methods = [
            self.extract_with_newspaper,
            self.extract_with_readability,
            self.extract_with_beautifulsoup
        ]
        
        for method in methods:
            try:
                title, content = method(url)
                if title and content:
                    logger.info(f"Successfully extracted content using {method.__name__}")
                    return title, content
            except Exception as e:
                logger.debug(f"Method {method.__name__} failed: {e}")
                continue
        
        logger.warning(f"Failed to extract content from {url}")
        return None, None
    
    def save_article(self, url_id, title, content):
        """Save article to text file"""
        filename = f"{url_id}.txt"
        filepath = os.path.join(self.output_dir, filename)
        
        try:
            with open(filepath, 'w', encoding='utf-8') as f:
                f.write(f"Title: {title}\n\n")
                f.write(content)
            
            logger.info(f"Saved article to {filepath}")
            return True
        except Exception as e:
            logger.error(f"Error saving article {url_id}: {e}")
            return False
    
    def process_all_articles(self):
        """Process all URLs from Excel file"""
        try:
            # Read URLs from Excel
            df = self.read_urls_from_excel()
            logger.info(f"Found {len(df)} URLs to process")
            
            success_count = 0
            failed_urls = []
            
            for index, row in df.iterrows():
                url_id = row['URL_ID']
                url = row['URL']
                
                logger.info(f"Processing {index + 1}/{len(df)}: URL_ID {url_id}")
                
                # Extract article content
                title, content = self.extract_article_content(url)
                
                if title and content:
                    # Save to file
                    if self.save_article(url_id, title, content):
                        success_count += 1
                    else:
                        failed_urls.append((url_id, url, "Save failed"))
                else:
                    failed_urls.append((url_id, url, "Extraction failed"))
                
                # Add delay to be respectful to websites
                time.sleep(1)
            
            # Print summary
            logger.info(f"Processing complete!")
            logger.info(f"Successfully processed: {success_count}/{len(df)} articles")
            
            if failed_urls:
                logger.warning(f"Failed to process {len(failed_urls)} URLs:")
                for url_id, url, reason in failed_urls:
                    logger.warning(f"  URL_ID {url_id}: {url} - {reason}")
                
                # Save failed URLs to file
                failed_df = pd.DataFrame(failed_urls, columns=['URL_ID', 'URL', 'Reason'])
                failed_df.to_csv(os.path.join(self.output_dir, 'failed_urls.csv'), index=False)
                logger.info(f"Failed URLs saved to {os.path.join(self.output_dir, 'failed_urls.csv')}")
            
        except Exception as e:
            logger.error(f"Error processing articles: {e}")
            raise

def main():
    """Main function"""
    extractor = ArticleExtractor()
    extractor.process_all_articles()

if __name__ == "__main__":
    main()