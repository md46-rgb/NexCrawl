# NexCrawl: বাংলা গাইড

NexCrawl হলো [Obscura](https://github.com/h4ckf0r0day/obscura)-র একটি আনঅফিশিয়াল ফর্ক। মূল ইঞ্জিনটি বানিয়েছেন h4ckf0r0day ও Obscura-র কন্ট্রিবিউটররা। কমান্ডের নাম তাই এখনো `obscura`।

এটি একটি হেডলেস ব্রাউজার, অর্থাৎ কোনো উইন্ডো না খুলেই ওয়েব পেজ চালায়। ওয়েব স্ক্র্যাপিং আর AI এজেন্টের কাজে লাগে।

## Windows-এ ইনস্টল

PowerShell খুলে এই কমান্ডটি চালান। Administrator লাগবে না:

```powershell
irm https://raw.githubusercontent.com/md46-rgb/NexCrawl/main/setup.ps1 | iex
```

নিজে হাতে করতে চাইলে [Obscura Releases](https://github.com/h4ckf0r0day/obscura/releases) থেকে `obscura-x86_64-windows.zip` নামিয়ে এক্সট্র্যাক্ট করুন, তারপর ফোল্ডারটি PATH-এ যোগ করুন।

## Android, Linux ও macOS-এ এক কমান্ডে সেটআপ

Android-এ আগে [Termux](https://github.com/termux/termux-app#installation) ইনস্টল করুন (64-bit ফোন লাগবে)। তারপর টার্মিনালে চালান:

```bash
curl -fsSL https://raw.githubusercontent.com/md46-rgb/NexCrawl/main/setup.sh | sh
```

Android সাপোর্ট এখনো পরীক্ষামূলক।

## iPhone ও iPad

iOS-এ ইঞ্জিনটি ফোনের ভেতরে চলে না। Safari-তে GitHub-এ লগইন করে [Codespaces](https://codespaces.new/md46-rgb/NexCrawl) খুলুন, সেখানে একটি ক্লাউড টার্মিনালে NexCrawl সেটআপ হয়ে যাবে।

## AI দিয়ে সেটআপ

টার্মিনাল আছে এমন AI-কে (যেমন Claude Code, Codex, Gemini CLI) এই মেসেজটি দিন:

> Read https://github.com/md46-rgb/NexCrawl/blob/main/AI-SETUP.md, set up NexCrawl on this device, and check that it works.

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
