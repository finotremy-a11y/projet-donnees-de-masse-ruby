Project: Mass Data Scraper (Projet Données de Masse)

Description
-----------
This small Ruby project scrapes town hall pages for email addresses (Val-d'Oise department) and provides options to save the collected data to JSON, CSV, and a Google Spreadsheet.

Features
--------
- Scrapes town names and associated email addresses from annuaire-des-mairies.com.
- Save results to `db/emails.json`, `db/emails.csv`, or a Google Spreadsheet (via `config.json`).
- Interactive menu to choose the desired output format.

Requirements
------------
- Ruby (recommend 2.6+ or a modern stable Ruby)
- Bundler
- Internet access to fetch target pages and (optionally) access Google Drive API

Gems used
---------
- `nokogiri` (HTML parsing)
- `google_drive` (optional, to write to Google Sheets)
- `json`, `csv`

Setup
-----
1. Install dependencies:

	bundle install

2. (Optional) Configure Google Drive API:
- If you want the Google Spreadsheet export, fill `config.json` with your Google API client credentials and a valid `refresh_token`. The project already expects `config.json` at the repo root.

Usage
-----
Run the app and follow the menu:

	ruby app.rb

When the scraper finishes it will present a menu:
1. Save as JSON
2. Save as CSV
3. Save to Google Spreadsheet
4. Save to all formats
5. Quit

Outputs
-------
- JSON: `db/emails.json`
- CSV: `db/emails.csv`
- Google Spreadsheet: the spreadsheet ID is stored in `db/emails_spreadsheet_id.txt` once created.

Project layout
--------------
- `app.rb` — CLI entrypoint and interactive menu
- `lib/app/scrapper.rb` — scraping logic
- `lib/services/save_json.rb` — write JSON output
- `lib/services/save_csv.rb` — write CSV output
- `lib/services/save_spreadsheet.rb` — Google Sheets export
- `db/` — output files and stored spreadsheet id
- `config.json` — Google API credentials (optional)

Tests
-----
Run the test suite with:

	bundle exec rspec

Notes and safety
----------------
- Use this project responsibly and comply with target site terms of service.
- The scraper is simple and not hardened for large-scale crawling; add rate-limiting and error handling for production use.

Contact / Contributing
----------------------
Open issues or submit pull requests if you want improvements or new features.

