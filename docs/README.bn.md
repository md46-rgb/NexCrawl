# NexCrawl: বাংলা গাইড

NexCrawl হলো [Obscura](https://github.com/h4ckf0r0day/obscura)-র একটি আনঅফিশিয়াল ফর্ক। মূল ইঞ্জিনটি বানিয়েছেন h4ckf0r0day ও Obscura-র কন্ট্রিবিউটররা। কমান্ডের নাম তাই এখনো `obscura`।

এটি একটি হেডলেস ব্রাউজার, অর্থাৎ কোনো উইন্ডো না খুলেই ওয়েব পেজ চালায়। ওয়েব স্ক্র্যাপিং আর AI এজেন্টের কাজে লাগে।

## Windows-এ ইনস্টল

1. [Obscura Releases](https://github.com/h4ckf0r0day/obscura/releases) থেকে `obscura-x86_64-windows.zip` নামান (শুধু 64-bit)।
2. ফাইলটি এক্সট্র্যাক্ট করুন। ভেতরের DLL ফাইলগুলো একই ফোল্ডারে রাখুন।
3. ফোল্ডারটি PATH-এ যোগ করুন।

## প্রথম ব্যবহার

```bash
# পেজের টাইটেল দেখুন
obscura fetch https://example.com --eval "document.title"

# সব লিংক বের করুন
obscura fetch https://example.com --dump links

# পেজের লেখা ফাইলে সেভ করুন
obscura fetch https://example.com --dump text --output page.txt

# স্ক্রিনশট নিন
obscura fetch https://example.com --screenshot page.png
```

## Puppeteer বা Playwright-এর সাথে

```bash
obscura serve --port 9222
```

## Claude Desktop-এর সাথে (MCP)

```json
{
  "mcpServers": {
    "obscura": {
      "command": "obscura",
      "args": ["mcp"]
    }
  }
}
```

## রেডিমেড স্ক্রিপ্ট

[`examples`](../examples/README.md) ফোল্ডারে দুটি Python স্ক্রিপ্ট আছে:

```bash
# অনেকগুলো পেজের তথ্য একটি CSV ফাইলে সেভ করুন (Excel-এ খোলা যায়)
python examples/scrape_to_csv.py urls.txt -o pages.csv

# কোনো পেজ বা দাম বদলালে জানুন
python examples/watch_page.py https://example.com --selector ".price"
```

বিস্তারিত ইংরেজিতে: [README](../README.md)

লাইসেন্স: [Apache 2.0](../LICENSE)
