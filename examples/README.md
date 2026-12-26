# Examples

Small Python scripts that run the `obscura` command for you. They need Python 3.8 or newer and no extra packages. [Install Obscura](../README.md#install) first and make sure `obscura` is on your PATH.

## Scrape pages into a spreadsheet

Put one URL per line in `urls.txt`, then run:

```bash
python scrape_to_csv.py urls.txt -o pages.csv
```

The CSV has the title, description, first heading and link count of each page. Pages that fail are listed with their error.

## Watch a page for changes

```bash
# The whole page
python watch_page.py https://example.com

# Only one part of it, such as a price
python watch_page.py https://example.com --selector ".price"
```

The first run saves the page. Later runs show what changed.

Check a site's terms and robots.txt before you scrape it, and keep `--concurrency` low.
