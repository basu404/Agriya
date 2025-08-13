# Article Text Extractor

A comprehensive Python tool for extracting clean article titles and content from URLs listed in an Excel file. The extracted content is saved as individual text files with URL_ID as filenames.

## Features

- **Multi-method Extraction**: Uses three different extraction methods for maximum success rate:
  1. **newspaper3k**: Advanced article extraction library
  2. **readability-lxml**: Content extraction based on readability algorithms
  3. **BeautifulSoup**: Custom heuristics for content identification

- **Clean Text Output**: Automatically removes:
  - Website headers and footers
  - Navigation menus
  - Advertisements
  - Cookie notices
  - Social media widgets
  - Related articles sections

- **Flexible Input Format**: Automatically detects URL and URL_ID columns in Excel files
- **Error Handling**: Comprehensive logging and failed URL tracking
- **Respectful Scraping**: Includes delays between requests and proper user agents

## Installation

1. Install the required dependencies:

```bash
pip install -r requirements.txt
```

## Usage

### Basic Usage

1. **Prepare your input Excel file** (`input.xlsx`) with the following structure:
   ```
   | URL_ID | URL                                    |
   |--------|----------------------------------------|
   | 1      | https://example.com/article1           |
   | 2      | https://example.com/article2           |
   | ...    | ...                                    |
   ```

2. **Run the extraction**:
   ```bash
   python3 article_extractor.py
   ```

3. **Check the results**:
   - Extracted articles will be saved in the `extracted_articles/` directory
   - Each article is saved as `{URL_ID}.txt`
   - Failed extractions are logged in `extracted_articles/failed_urls.csv`

### Advanced Usage

```python
from article_extractor import ArticleExtractor

# Initialize with custom parameters
extractor = ArticleExtractor(
    input_file='my_urls.xlsx',
    output_dir='my_output'
)

# Process all articles
extractor.process_all_articles()

# Or extract a single URL
title, content = extractor.extract_article_content('https://example.com/article')
```

## Input File Format

The system automatically detects column names. Supported formats:

- **Standard format**: `URL_ID`, `URL`
- **Alternative formats**: Any column containing "url" (for URLs) and "id" (for IDs)
- **Fallback**: If no URL_ID column is found, row indices are used as IDs

## Output Format

Each extracted article is saved as a text file with the following format:

```
Title: [Article Title]

[Article Content]
```

## Quality Assessment

### Comparison with Basic Scraping

Your original scraping result had several issues:
- ❌ Missing actual article title
- ❌ Contains project metadata instead of article content
- ❌ Includes website navigation elements
- ❌ No coherent article structure

### Our Improved Extraction

- ✅ **Proper Title Extraction**: "AI and ML-Based YouTube Analytics and Content Creation Tool for Optimizing Subscriber Engagement and Content Strategy"
- ✅ **Clean Content**: Removes headers, footers, navigation
- ✅ **Multiple Fallback Methods**: Tries different extraction approaches
- ✅ **Content Validation**: Ensures minimum content length and quality

## Testing

Test the extraction on a single URL:

```bash
python3 test_single_url.py
```

Create sample input data:

```bash
python3 create_sample_input.py
```

## Configuration

### Extraction Methods Priority

1. **newspaper3k** (Primary) - Best for news articles and blogs
2. **readability-lxml** (Secondary) - Good for complex layouts
3. **BeautifulSoup** (Fallback) - Custom heuristics for difficult sites

### Content Cleaning

The system automatically removes common website elements:
- Navigation menus
- Cookie notices
- Social sharing buttons
- Advertisement sections
- Related articles
- Website footers

## Troubleshooting

### Common Issues

1. **No content extracted**: Some websites may block automated scraping
2. **Poor quality content**: Website may have unusual structure
3. **Connection timeouts**: Network issues or slow websites

### Solutions

- Check `failed_urls.csv` for detailed error information
- Verify URLs are accessible in a browser
- Some websites require additional headers or authentication

## File Structure

```
├── article_extractor.py      # Main extraction script
├── requirements.txt          # Python dependencies
├── test_single_url.py       # Single URL testing script
├── create_sample_input.py   # Sample data generator
├── input.xlsx              # Your input file (place here)
├── extracted_articles/     # Output directory
│   ├── 1.txt              # Extracted articles
│   ├── 2.txt
│   └── failed_urls.csv    # Failed extractions log
└── README.md              # This documentation
```

## Dependencies

- `pandas`: Excel file handling
- `requests`: HTTP requests
- `beautifulsoup4`: HTML parsing
- `newspaper3k`: Article extraction
- `readability-lxml`: Content extraction
- `openpyxl`: Excel file support
- `lxml`: XML/HTML processing

## License

This project is provided as-is for educational and research purposes.

## Support

For issues or questions, please check the logs in the output directory and verify your input file format matches the expected structure.
