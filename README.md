# Article Scraper

A Python tool to extract article text from URLs and save them as text files. The scraper is designed to extract only the article title and main content, excluding website headers, footers, navigation, and other non-article elements.

## Features

- **Smart Content Extraction**: Automatically identifies and extracts article content while filtering out navigation, headers, footers, and advertisements
- **Multiple Content Selectors**: Uses various CSS selectors to find article content across different website structures
- **Fallback Methods**: Includes intelligent fallback methods when standard selectors fail
- **Excel/CSV Integration**: Can process multiple URLs from Excel or CSV files
- **Respectful Scraping**: Includes delays between requests to be respectful to servers
- **Clean Output**: Generates clean, formatted text files with article titles and content
- **No External Dependencies**: Works with only built-in Python libraries

## Installation

1. **Python 3.7 or higher** is required
2. **No external packages needed** - uses only built-in Python libraries
3. **Optional**: Install pandas for Excel file support:
   ```bash
   pip install pandas openpyxl
   ```

## Quick Start

### Option 1: Process URLs from Excel file

1. Place your Excel file named `input.xlsx` in the current directory
2. Make sure it has a column named "URL" containing the URLs to scrape
3. Run the converter (if you have pandas installed):
   ```bash
   python3 excel_to_csv_converter.py
   ```
4. Or manually convert Excel to CSV and rename to `input.csv`
5. Run the scraper:
   ```bash
   python3 final_article_scraper.py
   ```

### Option 2: Process URLs from CSV file

1. Create a CSV file named `input.csv` with a column named "URL" containing the URLs to scrape
2. Run the scraper:
   ```bash
   python3 final_article_scraper.py
   ```

### Option 3: Process a single URL

```python
from final_article_scraper import FinalArticleScraper

scraper = FinalArticleScraper()
success = scraper.process_single_url("https://example.com/article")
```

## File Structure

Your input files should have this structure:

### Excel/CSV Format
```
URL,Description
https://example.com/article1,First article
https://example.com/article2,Second article
https://example.com/article3,Third article
```

## Output

- Articles are saved in the `extracted_articles/` directory
- Each article is saved as a separate text file
- Filenames are generated from the URL path
- Files contain the article title and main content

## Example Output

```
Title: AI and ML-Based YouTube Analytics and Content Creation Tool for Optimizing Subscriber Engagement and Content Strategy
==================================================

Client Background
Client: A leading IT & tech firm in the USA
Industry Type: IT
Products & Services: IT Consulting, IT Support, SaaS, Marketing Strategy
Organization Size: 10+

The Problem
Building AI and ML based YouTube analytics and content creation tool that will help youtuber to understand their subscriber's watching behaviour, help them in content research, creation and publication.

Our Solution
Created a MERN stack web application and integrated AI models to helps youtuber to generated titles, descriptions, tags, hashtags, captions etc. Help them to check thumbnail quality, analysis on the videos using video auditor tool, analysis on comments using sentiments analysis, help to under their subscribers using churn predication AI model.

[Additional article content...]
```

## How It Works

1. **Title Extraction**: Looks for article titles using common HTML selectors (h1, .entry-title, .post-title, etc.)
2. **Content Extraction**: Identifies main content areas using selectors like `article`, `.post-content`, `.entry-content`, etc.
3. **Content Cleaning**: Removes unwanted elements like scripts, styles, navigation, and advertisements
4. **Fallback Methods**: If standard selectors fail, uses intelligent text analysis to find meaningful content
5. **Output Generation**: Creates clean text files with proper formatting

## Available Scripts

- **`final_article_scraper.py`** - Main scraper script (recommended)
- **`improved_article_scraper.py`** - Enhanced version with better content targeting
- **`simple_article_scraper.py`** - Basic version for simple cases
- **`excel_to_csv_converter.py`** - Converts Excel files to CSV format
- **`debug_scraper.py`** - Debug script to examine HTML structure

## Notes

- The scraper includes a 1-second delay between requests to be respectful to servers
- It automatically handles different website structures and content layouts
- Failed extractions are logged for debugging
- The tool is designed to work with most article-based websites
- **No external dependencies required** - works with built-in Python libraries only

## Troubleshooting

### If content extraction fails:
1. Check the console output for error messages
2. Verify the URL is accessible
3. Some websites may have anti-scraping measures
4. Try the debug script to examine the HTML structure

### If Excel file conversion fails:
1. Install pandas: `pip install pandas openpyxl`
2. Or manually convert Excel to CSV:
   - Open in Excel/LibreOffice/Google Sheets
   - Save as CSV format
   - Rename to `input.csv`

### Common Issues:
- **Permission errors**: Make sure you have write access to the current directory
- **Network timeouts**: Some websites may be slow to respond
- **Content not found**: The website structure may be different than expected

## Example Usage

```bash
# Convert Excel to CSV (if you have pandas)
python3 excel_to_csv_converter.py

# Run the scraper
python3 final_article_scraper.py

# Check extracted articles
ls extracted_articles/
cat extracted_articles/your_article_name.txt
```

## Success Story

The scraper successfully extracted the article content from the example URL:
`https://insights.blackcoffer.com/ai-and-ml-based-youtube-analytics-and-content-creation-tool-for-optimizing-subscriber-engagement-and-content-strategy/`

Instead of getting project summaries or case study information, it extracted the actual article content including:
- Client Background
- The Problem
- Our Solution
- Solution Architecture
- Tech Stack details
- And more...

This demonstrates that the scraper correctly identifies and extracts article content while filtering out navigation, headers, and other website elements.
