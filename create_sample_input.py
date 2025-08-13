#!/usr/bin/env python3
"""
Create a sample input.xlsx file with multiple URLs for testing
"""

import pandas as pd

def create_sample_input():
    """Create sample input.xlsx file with various article URLs"""
    
    # Sample URLs from different websites
    sample_data = {
        'URL_ID': [1, 2, 3, 4, 5],
        'URL': [
            'https://insights.blackcoffer.com/ai-and-ml-based-youtube-analytics-and-content-creation-tool-for-optimizing-subscriber-engagement-and-content-strategy/',
            'https://insights.blackcoffer.com/how-machine-learning-can-be-used-to-improve-the-efficiency-of-supply-chain-management/',
            'https://insights.blackcoffer.com/the-role-of-artificial-intelligence-in-personalized-marketing/',
            'https://insights.blackcoffer.com/blockchain-technology-and-its-applications-in-various-industries/',
            'https://insights.blackcoffer.com/the-future-of-cybersecurity-emerging-threats-and-solutions/'
        ]
    }
    
    df = pd.DataFrame(sample_data)
    df.to_excel('input.xlsx', index=False)
    print("Sample input.xlsx file created with 5 URLs")
    print(f"Columns: {df.columns.tolist()}")
    print(f"Sample data:")
    print(df.head())

if __name__ == "__main__":
    create_sample_input()