#!/usr/bin/env python3
"""
Test script to validate article extraction on a single URL
"""

from article_extractor import ArticleExtractor
import pandas as pd
import os

def test_single_url():
    """Test extraction on the provided URL"""
    
    # Create test data
    test_url = "https://insights.blackcoffer.com/ai-and-ml-based-youtube-analytics-and-content-creation-tool-for-optimizing-subscriber-engagement-and-content-strategy/"
    test_data = {
        'URL_ID': [1],
        'URL': [test_url]
    }
    
    # Create test Excel file
    df = pd.DataFrame(test_data)
    df.to_excel('test_input.xlsx', index=False)
    
    # Initialize extractor
    extractor = ArticleExtractor(input_file='test_input.xlsx', output_dir='test_output')
    
    # Extract content
    title, content = extractor.extract_article_content(test_url)
    
    if title and content:
        print("=== EXTRACTION SUCCESSFUL ===")
        print(f"Title: {title}")
        print(f"Content length: {len(content)} characters")
        print(f"Content preview (first 500 chars):")
        print("-" * 50)
        print(content[:500])
        print("-" * 50)
        
        # Save to file for inspection
        extractor.save_article(1, title, content)
        print(f"\nFull content saved to: test_output/1.txt")
        
    else:
        print("=== EXTRACTION FAILED ===")
        print("Could not extract title and content from the URL")
    
    # Clean up test file
    if os.path.exists('test_input.xlsx'):
        os.remove('test_input.xlsx')

if __name__ == "__main__":
    test_single_url()