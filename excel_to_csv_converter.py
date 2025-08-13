#!/usr/bin/env python3
"""
Excel to CSV Converter - Converts Excel files to CSV format for use with the article scraper
"""

import csv
import os

def convert_excel_to_csv(excel_file: str, csv_file: str = None):
    """
    Convert Excel file to CSV format
    
    Args:
        excel_file: Path to the Excel file
        csv_file: Output CSV file path (optional, will auto-generate if not provided)
    """
    try:
        # Try to use pandas if available
        try:
            import pandas as pd
            df = pd.read_excel(excel_file)
            
            if csv_file is None:
                csv_file = excel_file.replace('.xlsx', '.csv').replace('.xls', '.csv')
            
            df.to_csv(csv_file, index=False)
            print(f"Successfully converted {excel_file} to {csv_file}")
            print(f"Columns found: {list(df.columns)}")
            return True
            
        except ImportError:
            print("Pandas not available. Please install it with: pip install pandas openpyxl")
            print("Or manually convert your Excel file to CSV format.")
            return False
            
    except Exception as e:
        print(f"Error converting Excel file: {str(e)}")
        return False

def main():
    """Main function"""
    excel_file = "input.xlsx"
    
    if os.path.exists(excel_file):
        print(f"Found {excel_file}, converting to CSV...")
        success = convert_excel_to_csv(excel_file)
        if success:
            print(f"\nYou can now use the article scraper with the generated CSV file!")
            print("Run: python3 final_article_scraper.py")
        else:
            print("\nManual conversion required:")
            print("1. Open your Excel file in Excel/LibreOffice/Google Sheets")
            print("2. Save as CSV format")
            print("3. Rename to 'input.csv'")
            print("4. Run: python3 final_article_scraper.py")
    else:
        print(f"{excel_file} not found.")
        print("Please place your Excel file in the current directory or convert it manually to CSV format.")

if __name__ == "__main__":
    main()